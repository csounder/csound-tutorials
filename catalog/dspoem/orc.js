/* Csound DSPoem: a poem is spoken, and nature speaks with it. Dr.B & Dr.C, December 31, 2026 */
export const GL=S=>`${['make','sing','bloom','voi','hyb','nat','mus'].map(k=>`gk${k[0].toUpperCase()+k.slice(1)} init ${S[k]}`).join('\n')}\ngkSpk  init 0                          ; is somebody speaking now?\ngaVox  init 0\ngaAcc  init 0\ngaBl   init 0\n`;
/* a room made of a sound of nature: three seconds of it, and they die away. Two of them, for the left and the right. Number 30 and 40 more than the sound */
export const ROOMS=l=>`opcode NatureRoom, 0, ii
inat, iroom xin
ilen   = int(min(132300, ftlen(inat)*.8))
ienv   ftgentmp 0, 0, -ilen, 5, .02, 400, 1, ilen-400, .004
iside  = 0
while iside < 2 do
 it    ftgen iroom+iside*10, 0, -ilen, -2, 0
 ioff  = int((ftlen(inat)-ilen)*(iside == 0 ? .2 : .9))
       vcopy_i it, inat, ilen, 0, ioff
       vmultv_i it, ienv, ilen
 isum  = .000001
 indx  = 0
 while indx < ilen do                  ; how strong is it? Every seventh sample is enough
  ival tab_i indx, it
  isum = isum+ival*ival*7
  indx = indx+7
 od
       vmult_i it, .5/sqrt(isum), ilen
 iside = iside+1
od
endop
${l.map(n=>`NatureRoom ${n}, ${n+30}`).join('\n')}`;
export const ORC=`opcode Voice, a, ii                    ; the line that is spoken
ia, idur xin
andx   line ia*ftsr(giV), idur, (ia+idur)*ftsr(giV)
ax     tablei andx, giV
aenv   linseg 0, .01, 1, max(.01, idur-.03), 1, .02, 0, 1, 0
       xout ax*aenv
endop

opcode Nature, a, ii                   ; a sound of nature, round and round. Two readers, so that one hears no seam
inat, ioff xin
ilen   = ftlen(inat)/ftsr(inat)
a1     phasor 1/ilen, frac(ioff)
a2     phasor 1/ilen, frac(ioff+.5)
ax1    tablei a1, inat, 1
ax2    tablei a2, inat, 1
aw     = .5-.5*cos(a1*6.283185)
       xout ax1*aw+ax2*(1-aw)
endop

opcode Sing, a, aiiii                  ; nature blows over four strings, and they are tuned to the chord
ain, i1, i2, i3, i4 xin
aex    butterhp ain, 180
a1     streson aex, cpsmidinn(i1), .965
a2     streson aex, cpsmidinn(i2), .965
a3     streson aex, cpsmidinn(i3), .96
a4     streson aex, cpsmidinn(i4), .955
a1     dcblock2 a1+a2+a3*.8+a4*.7
a1     balance2 a1, ain, 4
       xout a1*(.4+.6*gkSing)*gkSing+ain*(1-.8*gkSing)
endop

opcode Mouth, aa, aaaii                ; a vocoder with 22 bands. Every band of nature is made equally strong first, so that a brook can speak as clearly as the wind
avox, acl, acr, indx, iall xin
ifr    = 130*(66^(indx/21))
ibw    = ifr*.19
am     butterbp avox, ifr, ibw
am     butterbp am, ifr, ibw
aen    follow2 am, .006, .05
a1     butterbp acl, ifr, ibw
a1     butterbp a1, ifr, ibw
a2     butterbp acr, ifr, ibw
a2     butterbp a2, ifr, ibw
k1     rms a1, 7
k2     rms a2, 7
a1     = a1*aen/(k1+.0035)
a2     = a2*aen/(k2+.0035)
if indx < iall-1 then
 ar1, ar2 Mouth avox, acl, acr, indx+1, iall
 a1    = a1+ar1
 a2    = a2+ar2
endif
       xout a1, a2
endop

opcode Behind, 0, aikk                 ; the accompaniment. It makes room as soon as the voice speaks. kbl: how much of it blooms
asig, ipan, klev, kbl xin
kd     = gkSpk*gkMake
asig   butterhp asig, 130
amid   butterbp asig, 2300, 3000       ; here one understands the consonants
asig   = (asig-amid*.8*kd)*(1-.55*kd)*klev*1.25
gaAcc  = gaAcc+asig
gaBl   = gaBl+asig*kbl
aL, aR pan2 asig, ipan
gaL    = gaL+aL
gaR    = gaR+aR
endop

; p4 loudness, p5 left and right

instr 1                                ; the voice, always in front. p6: where the line begins in the recording
asig   Voice p6, p3
asig   butterhp asig, 85
krms   rms asig, 9                     ; soft words come nearer, loud ones step back a little
kg     = limit((.1/(krms+.012))^.38, .6, 2)
asig   = asig*a(portk(kg, .03))
apres  butterbp asig, 3800, 2800
alow   butterbp asig, 210, 160
asig   = (asig+apres*.45+alow*.25)*p4*1.05*gkVoi
gaVox  = gaVox+asig
gaBl   = gaBl+asig*.05
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                                ; somebody who only listens: is the voice there?
kv     rms gaVox, 12
kon    = (kv > .012 ? 1 : 0)
gkSpk  lagud kon, .04, .7
endin

; the hybrids. p6, p7: the line, p8: the sound of nature, p9: where in it one begins, p10 to p13: the chord

instr 11                               ; nature speaks, and it sings the harmony while it speaks
ain    Voice p6, p7
ain    = ain+butterhp:a(ain, 2200)*1.6
al     Nature p8, p9
ar     Nature p8, p9+.37
al     Sing al, p10, p11, p12, p13
ar     Sing ar, p10+12, p11, p12+12, p13
al     = al+rand:a(.02, 2)             ; a little air, for the S and the T
ar     = ar+rand:a(.02, 2)
al, ar Mouth ain, al, ar, 0, 22
aenv   linsegr 1, .4, 0
       Behind tanh(al*p4*1.5)*aenv, .5-p5, gkHyb, .5
       Behind tanh(ar*p4*1.5)*aenv, .5+p5, gkHyb, .5
endin

instr 12                               ; the voice in nature: convolution, in stereo
ain    Voice p6, p7
ain    butterhp ain, 200
al     Sing ain, p10, p11, p12, p13
al     = al*.5+ain*.5
a1     ftconv al, p8+30, 2048
a2     ftconv al, p8+40, 2048
aenv   linsegr 1, .5, 0
       Behind a1*p4*.75*aenv, .08, gkHyb, .15
       Behind a2*p4*.75*aenv, .92, gkHyb, .15
endin

instr 13                               ; nature breathes with the voice: as loud, and as bright
ain    Voice p6, p7
al     Nature p8, p9
ar     Nature p8, p9+.37
krms   rms ain, 8
krms   lagud krms, .03, .35
kb     rms al+ar, 2
kc     = 350+min(1, krms*9)*9000
al     butterlp al, kc
ar     butterlp ar, kc
kg     = krms/(kb+.04)
aenv   linsegr 1, .3, 0
       Behind tanh(al*kg*p4*.95)*aenv, .1, gkHyb, .2
       Behind tanh(ar*kg*p4*.95)*aenv, .9, gkHyb, .2
endin

instr 14                               ; the voice makes strings ring: eight of them
ain    Voice p6, p7
aex    = butterhp:a(ain, 250)*.03
a1     streson aex, cpsmidinn(p10), .9935
a2     streson aex, cpsmidinn(p11)*1.001, .9935
a3     streson aex, cpsmidinn(p12), .992
a4     streson aex, cpsmidinn(p13)*1.001, .991
a5     streson aex, cpsmidinn(p10+12)*.999, .989
a6     streson aex, cpsmidinn(p11+12), .988
a7     streson aex, cpsmidinn(p12+12)*1.0015, .985
a8     streson aex, cpsmidinn(p13+12), .983
al     dcblock2 a1+a4*.9+a5*.8+a8*.6
ar     dcblock2 a2+a3*.9+a6*.8+a7*.6
aenv   linsegr 1, 1, 0
       Behind tanh(al*2)*aenv*p4*.55, .12, gkHyb, .35
       Behind tanh(ar*2)*aenv*p4*.55, .88, gkHyb, .35
endin

instr 15                               ; the last word comes again, but not as speech. It is moved (p8), melted, and sent far away. p10: how dark
ain    Voice p6, p7
fa     pvsanal ain, 1024, 256, 1024, 1
fb     pvscale fa, p8, 1
fc     pvsblur fb, .16+.1*p4, .5
aout   pvsynth fc
aout   butterlp aout, p10
aout   butterhp aout, 180
       Behind aout*p4*.9*linsegr:a(1, .05, 0), p5, gkHyb, 1.1
endin

instr 16                               ; the line, backwards and very slowly: a cloud
apos   line p6+p7, p3, p6
a1     mincer apos, 1, .5, giV, 1, 4096, 8
a2     mincer apos+.03, 1, .7491, giV, 1, 4096, 8
a3     mincer apos+.06, 1, 2, giV, 1, 4096, 8
aenv   linsegr 0, .8, 1, .8, 0
a1     butterlp a1, 1500
a2     butterlp a2, 2400
a3     butterhp a3, 900
       Behind a1*aenv*p4*.55, .25, gkHyb, .4
       Behind a2*aenv*p4*.42, .85, gkHyb, .4
       Behind a3*aenv*p4*.1, .5, gkHyb, 1.4
endin

instr 17                               ; the words blow away: one small piece of a word. p6: where, p7: how high
andx   line p6*ftsr(giV), p3, (p6+p3*p7)*ftsr(giV)
asig   tablei andx, giV
asig   butterhp asig, 250
aenv   linseg 0, p3*.35, 1, p3*.65, 0
       Behind asig*aenv*p4, p5, gkHyb, 1.1
endin

instr 18                               ; the voice turns into nature. In the middle of the line it begins to let go
ispk   = p7
apos   linseg p6, ispk, p6+ispk*.8, max(.1, p3-ispk), p6+ispk-.04
avo    mincer apos, 1, 1, giV, 1, 2048, 8
al     Nature p8, p9
al     Sing al, p10, p11, p12, p13
al     balance2 al, avo+rand:a(.05), 3
kturn  linseg 0, ispk*.7, .25, max(.1, p3*.35), 1, 1, 1
fv     pvsanal avo, 2048, 512, 2048, 1
fn     pvsanal al, 2048, 512, 2048, 1
fm     pvsmorph fv, fn, kturn, kturn*kturn
am     pvsynth fm
aenv   linsegr 0, .15, 1, max(.1, p3-1.6), 1, 1.4, 0, .3, 0
       Behind am*aenv*p4*1.1, .5, gkHyb, .7
endin

instr 19                               ; the same as 11, but with the phase vocoder: pvsvoc
ain    Voice p6, p7
ain    = ain+butterhp:a(ain, 2200)*1.6
al     Nature p8, p9
ar     Nature p8, p9+.37
al     Sing al, p10, p11, p12, p13
ar     Sing ar, p10+12, p11, p12+12, p13
fv     pvsanal ain, 1024, 256, 1024, 1
fl     pvsanal al+butterhp:a(al, 1500)*2+rand:a(.02, 2), 1024, 256, 1024, 1
fr     pvsanal ar+butterhp:a(ar, 1500)*2+rand:a(.02, 2), 1024, 256, 1024, 1
f1     pvsvoc fv, fl, 1, 1, 60
f2     pvsvoc fv, fr, 1, 1, 60
al     pvsynth f1
ar     pvsynth f2
al     balance2 al, ain, 20
ar     balance2 ar, ain, 20
aenv   linsegr 1, .4, 0
       Behind tanh(al*p4*.75)*aenv, .5-p5, gkHyb, .5
       Behind tanh(ar*p4*.75)*aenv, .5+p5, gkHyb, .5
endin

instr 21                               ; nature itself
al     Nature p8, p9
ar     Nature p8, p9+.37
aenv   linsegr 0, 1.6, 1, 1.8, 0
       Behind al*aenv*p4*.42, .06, gkNat, .04
       Behind ar*aenv*p4*.42, .94, gkNat, .04
endin

instr 22                               ; a pad. p6: the key
icps   = cpsmidinn(p6)
kv     lfo .003, .17+rnd(.2)
a1     vco2 .2, icps*(1+kv), 4, .5
a2     vco2 .2, icps*(1.004-kv), 4, .5
a3     oscili .12, icps*2.001
aenv   linsegr 0, 1.4, 1, 1.8, 0
asig   butterlp a1+a2+a3, 600+500*(1+lfo:k(1, .07))
       Behind asig*aenv*p4*.2, p5, gkMus, .12
endin

instr 23                               ; a soft drum, like a step in the snow
a1     oscili expon:a(.7, .3, .001), expseg:k(95, .08, 52, 1, 50)
a2     butterbp rand:a(.3)*expon:a(1, .05, .001), 900, 700
aL, aR pan2 (a1+a2*.5)*p4*.55*gkMus*(1-.4*gkSpk*gkMake)*linsegr:a(1, .02, 0), .5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 24                               ; nature sings the harmony alone, before anybody has spoken. p10 to p13: the chord
al     Nature p8, p9
ar     Nature p8, p9+.37
k1     = .965
a1     streson butterhp:a(al, 180), cpsmidinn(p10), k1
a2     streson butterhp:a(ar, 180), cpsmidinn(p11), k1
a3     streson butterhp:a(al, 180), cpsmidinn(p12), k1
a4     streson butterhp:a(ar, 180), cpsmidinn(p13), k1
al     balance2 dcblock2(a1+a3), al, 3
ar     balance2 dcblock2(a2+a4), ar, 3
aenv   linsegr 0, p3*.45, 1, p3*.5, .15, .5, 0
       Behind al*aenv*p4*.34, .15, gkNat, .8
       Behind ar*aenv*p4*.34, .85, gkNat, .8
endin

instr 25                               ; the underscore. p6: the key, p7: 0 felt piano, 1 strings, 2 music box, 3 glass
icps   = cpsmidinn(p6)
if p7 == 0 then
 ih    = .0007
 a1    = oscili:a(1, icps)*expon:a(1, 2.2*(220/icps)^.4, .05)
 a2    = oscili:a(.45, icps*2*(1+ih))*expon:a(1, 1.4*(220/icps)^.4, .04)
 a3    = oscili:a(.22, icps*3*(1+ih*3))*expon:a(1, .9*(220/icps)^.4, .03)
 a4    = oscili:a(.1, icps*4*(1+ih*6))*expon:a(1, .6, .02)
 an    = butterbp:a(rand:a(.5)*expon:a(1, .03, .001), 420, 300)
 asig  = (a1+a2*p4+a3*p4+a4*p4+an*.5)*linseg:a(0, .006, 1, 1, 1)*linsegr:a(1, .35, 0)
 asig  butterlp asig, 900+2600*p4
elseif p7 == 1 then
 kv    = lfo:k(.0035, 4.7+rnd(.5))*linseg:k(0, .5, 1, 1, 1)
 a1    vco2 .3, icps*(1+kv)
 a2    vco2 .3, icps*(1.003+kv)
 asig  butterlp a1+a2, 700+1500*p4
 asig  = asig*linsegr:a(0, .22, 1, .6, 0)*1.1
elseif p7 == 2 then
 icps  = (icps < 200 ? icps*2 : icps)
 asig  = oscili:a(.7, icps*2)*expon:a(1, 1.3, .03)+oscili:a(.25, icps*5.42)*expon:a(1, .4, .02)+oscili:a(.09, icps*10.8)*expon:a(1, .12, .01)
 asig  = asig*linsegr:a(1, .8, 0)
else
 kv    lfo .002, .3+rnd(.3)
 asig  = oscili:a(.6, icps*(1+kv))+oscili:a(.25, icps*2.003)+oscili:a(.1, icps*3.01)
 asig  = asig*linsegr:a(0, .35, 1, .9, 0)*.8
endif
       Behind asig*p4*.2, p5, gkMus, .22
endin

instr 26                               ; your own music. p6: where in it one begins
andx   line p6*ftsr(51), p3, (p6+p3)*ftsr(51)
asig   tablei andx, 51
aenv   linsegr 0, 1, 1, 1.5, 0
       Behind asig*aenv*p4*.55, .36, gkMus, .05
       Behind delay:a(asig, .013)*aenv*p4*.55, .64, gkMus, .05
endin

instr 86                               ; the bloom: a long hall, and what fades in it climbs by an octave, again and again
afb    init 0
ain    delay gaBl, .04
al, ar reverbsc ain+afb*.3, ain*.9+afb*.3, .9, 6500
fa     pvsanal (al+ar)*.5, 2048, 512, 2048, 1
fs     pvscale fa, 2
afb    pvsynth fs
afb    butterhp afb, 500
afb    butterlp afb, 5200
kd     = (1-.6*gkSpk*gkMake)*gkBloom
asig   = butterhp:a(al, 260)*kd*.8
gaAcc  = gaAcc+asig
aL, aR pan2 asig, .02
gaL    = gaL+aL
gaR    = gaR+aR
asig   = butterhp:a(ar, 260)*kd*.8
aL, aR pan2 asig, .98
gaL    = gaL+aL
gaR    = gaR+aR
       clear gaBl
endin

instr 87                               ; how clear is the voice? 1: nothing disturbs it, 0: it is buried
av     butterbp gaVox, 2000, 2400
aa     butterbp gaAcc, 2000, 2400
kv     rms av, 3
ka     rms aa, 3
kc     = (gkSpk > .3 ? kv/(kv+ka+.0002) : -1)
       chnset kc, "clear"
       clear gaVox, gaAcc
endin`;
