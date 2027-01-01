/* Csound DSPoem: a poem is spoken, and nature speaks with it. Dr.B & Dr.C, December 31, 2026 */
export const GL=S=>`${['make','voi','hyb','nat','mus'].map(k=>`gk${k[0].toUpperCase()+k.slice(1)} init ${S[k]}`).join('\n')}\ngkSpk  init 0                          ; is somebody speaking now?\ngaVox  init 0\ngaAcc  init 0\n`;
/* a room made of a sound of nature: one and a half seconds of it, and they die away. Number 30 more than the sound */
export const ROOMS=l=>`opcode NatureRoom, 0, ii
inat, iroom xin
ilen   = 66150
it     ftgen iroom, 0, -ilen, -2, 0
ioff   = int(ftlen(inat)*.2)
isum   = 0
indx   = 0
while indx < ilen do
 ival  tab_i (ioff+indx)%ftlen(inat), inat
 ival  = ival*exp(-4.5*indx/ilen)*min(1, indx/200)
 isum  = isum+ival*ival
       tabw_i ival, indx, iroom
 indx  = indx+1
od
indx   = 0
inorm  = .7/sqrt(isum+.000001)
while indx < ilen do
 ival  tab_i indx, iroom
       tabw_i ival*inorm, indx, iroom
 indx  = indx+1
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

opcode Behind, 0, aik                  ; the accompaniment. It makes room as soon as the voice speaks
asig, ipan, klev xin
kd     = gkSpk*gkMake
amid   butterbp asig, 2100, 2400       ; here one understands the consonants
asig   = (asig-amid*.8*kd)*(1-.62*kd)*klev*1.25
gaAcc  = gaAcc+asig
aL, aR pan2 asig, ipan
gaL    = gaL+aL
gaR    = gaR+aR
endop

; p4 loudness, p5 left and right

instr 1                                ; the voice, always in front. p6: where the line begins in the recording
asig   Voice p6, p3
asig   butterhp asig, 80
apres  butterbp asig, 3600, 2600
asig   = (asig+apres*.35)*p4*1.3*gkVoi
gaVox  = gaVox+asig
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                                ; somebody who only listens: is the voice there?
kv     rms gaVox, 12
kon    = (kv > .012 ? 1 : 0)
gkSpk  lagud kon, .05, .45
endin

; the hybrids. p6, p7: the line, p8: the sound of nature, p9: where in it one begins

instr 11                               ; nature speaks: a vocoder
ain    Voice p6, p7
ain    = ain+butterhp:a(ain, 2500)*1.5
an     Nature p8, p9
fv     pvsanal ain, 1024, 256, 1024, 1
fn     pvsanal an+butterhp:a(an, 2000), 1024, 256, 1024, 1
fo     pvsvoc fv, fn, 1, 1
aout   pvsynth fo
aout   balance aout, ain
       Behind tanh(aout*p4*.62)*linsegr:a(1, .1, 0), p5, gkHyb
endin

instr 12                               ; the voice in nature: convolution
ain    Voice p6, p7
aout   ftconv ain, p8+30, 1024
       Behind aout*p4*.45*linsegr:a(1, .1, 0), p5, gkHyb
adel   delay aout, .019
       Behind adel*p4*.4*linsegr:a(1, .1, 0), 1-p5, gkHyb
endin

instr 13                               ; nature breathes with the voice
ain    Voice p6, p7
an     Nature p8, p9
krms   rms ain, 7
krms   lagud krms, .03, .22
kb     rms an, 3
aout   = an*a(krms/(kb+.05))
       Behind tanh(aout*p4*.6)*linsegr:a(1, .1, 0), p5, gkHyb
endin

instr 14                               ; the voice makes strings ring. p10 to p13: the chord
ain    Voice p6, p7
aex    = butterhp:a(ain, 200)*.03
a1     streson aex, cpsmidinn(p10), .985
a2     streson aex, cpsmidinn(p11), .985
a3     streson aex, cpsmidinn(p12), .982
a4     streson aex, cpsmidinn(p13), .978
aL1    dcblock2 a1+a3
aR1    dcblock2 a2+a4
aenv   linsegr 1, .2, 0
       Behind tanh(aL1*3)*aenv*p4*.95, .22, gkHyb
       Behind tanh(aR1*3)*aenv*p4*.95, .78, gkHyb
endin

instr 15                               ; the last word comes again. p14: how dark
ain    Voice p6, p7
aout   butterlp ain, p10
aout   butterhp aout, 260
       Behind aout*p4*1.35*linsegr:a(1, .05, 0), p5, gkHyb
endin

instr 16                               ; the line, backwards and very slowly: a cloud
apos   line p6+p7, p3, p6
a1     mincer apos, 1, .5, giV, 1, 4096, 8
a2     mincer apos+.03, 1, .752, giV, 1, 4096, 8
aenv   linsegr 0, .8, 1, .8, 0
a1     butterlp a1, 1500
a2     butterlp a2, 2200
       Behind a1*aenv*p4*.62, .2, gkHyb
       Behind a2*aenv*p4*.42, .8, gkHyb
endin

instr 21                               ; nature itself
an     Nature p8, p9
ad     Nature p8, p9+.37
aenv   linsegr 0, 1.6, 1, 1.8, 0
       Behind an*aenv*p4*.46, .25, gkNat
       Behind ad*aenv*p4*.46, .75, gkNat
endin

instr 22                               ; a pad. p6: the key
icps   = cpsmidinn(p6)
kv     lfo .003, .17+rnd(.2)
a1     vco2 .2, icps*(1+kv), 4, .5
a2     vco2 .2, icps*(1.004-kv), 4, .5
a3     oscili .12, icps*2.001
aenv   linsegr 0, 1.4, 1, 1.8, 0
asig   butterlp a1+a2+a3, 700+600*(1+lfo:k(1, .07))
       Behind asig*aenv*p4*.24, p5, gkMus
endin

instr 23                               ; a soft drum, like a step in the snow
a1     oscili expon:a(.7, .3, .001), expseg:k(95, .08, 52, 1, 50)
a2     butterbp rand:a(.3)*expon:a(1, .05, .001), 900, 700
       Behind (a1+a2*.5)*p4*.6*linsegr:a(1, .02, 0), .5, gkMus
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
