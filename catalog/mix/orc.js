/* The Csound Mix Room: three songs, eight tracks each, one desk. Dr.B & Dr.C, January 1, 2027 */
export const GL=(P,S)=>P.map(k=>`gk${k[0].toUpperCase()+k.slice(1)} init ${S[k]}`).join('\n')+`\ngaRv   init 0\ngaDl   init 0\n`;
export const UDO=`opcode Step, a, aak                    ; a step is on or off. In between it fades, so that nothing clicks
aold, anew, kon xin
kon    portk kon, .03, i(kon)
       xout aold+(anew-aold)*kon
endop

opcode dB, k, k
kx xin
       xout ampdbfs(kx)
endop

opcode Press, ak, akkkkk               ; a compressor. threshold in dB, ratio, attack, release, and how much louder afterwards
ain, kthr, krat, katt, krel, kup xin
kin    rms ain, 60
kin    = dbfsamp(kin+.000001)
kred   = max(0, kin-kthr)*(1-1/krat)   ; how many dB too much?
kred   lagud kred, katt, krel
       xout ain*a(dB(kup-kred)), kred
endop

opcode Shut, ak, akk                   ; a door that is open only while somebody plays. So the hall stays outside
ain, kdry, kon xin
kin    rms ain, 70
kmx    init 0
kmx    = max(kin, kmx*(1-.12/kr))      ; how loud is this track, when it is loud?
kop    = (kin > kmx*kdry*.42 ? 1 : 0)
kop    lagud kop, .0015, .03
aout   Step ain, ain*a(kop), kon
       xout aout, kop
endop

opcode Edge, ak, akk                   ; each stroke gets its edge back: what rises quickly is lifted
ain, ksnap, kon xin
kin    rms ain, 180
kfa    lagud kin, .001, .04
ksl    lagud kin, .03, .09
kup    = limit((kfa+.0004)/(ksl+.0004), .7, 4)
aout   Step ain, ain*a(portk(kup^(ksnap*1.5), .0008)), kon
       xout aout, kup
endop

opcode Tape, a, aakk                   ; one track of an old tape: wobble, dull, and softly pressed
ain, awob, kage, kon xin
ax     vdelay3 ain, awob, 40
kcl    = 16000*exp(-2.1*portk(kage, .05))
ax     butterlp ax, kcl
ax     butterlp ax, kcl*1.3
kdv    = 1+5*kage
ax     = tanh(ax*kdv)/(1+1.9*kage)
aout   Step ain, ax, kon
       xout aout
endop

opcode Track, a, Siikk                 ; one track from its file, with its fader
Sf, ioff, ilen, kon, kmute xin
ax     diskin2 Sf, 1, ioff, 1
       xout ax*a(portk(1-kmute, .02))
endop

`;
/* what is different from song to song: the numbers, and one step that only this song needs */
const V=N=>[`
; only in this song: the pitch. The voice is read a little ahead, because the analysis needs a moment
asng   diskin2 "voice.wav", 1, idrop+1024/sr, 1
ktim   = (idrop+timeinsts()) % p5
ktun   tablei ktim*100, 99             ; how many octaves too high or too low? One number for each hundredth of a second
fsng   pvsanal asng*a(portk(1-gkM8, .02)), 1024, 256, 1024, 1
ftun   pvscale fsng, semitone(ktun*12), 1    ; the 1 keeps the formants: the tone moves, and the mouth stays as it is
atun   pvsynth ftun
aVo    Step aVo, atun, gkS9
`,'','abs(ktun)*12'];
const CFG={
v:N=>({cut:[28,120,450,34,170,210,190,95],box:330,ring:740,body:180,pres:3300,es:'aVo',esf:5200,essT:'the S',echo:'.5488',nine:V(N)}),
a:()=>({cut:[32,110,600,30,80,80,60,170],box:200,ring:622,body:420,pres:4300,es:'aVo',esf:5200,essT:'the scratch of the bow',echo:'.4327',nine:['',`; only in this song: two microphones in front of one guitar
ax     vdelay3 aKe, a(portk(gkShift, .05)+.03), 25      ; the near one waits, until the far one has arrived
aKe    Step aKe, ax, gkS9
aPa    Step aPa, aPa*a(1-2*portk(gkFlip, .02)), gkS9    ; what was up is down
ktog   rms butterlp:a(aKe+aPa, 900), 3
kone   = sqrt(rms:k(butterlp:a(aKe, 900), 3)^2+rms:k(butterlp:a(aPa, 900), 3)^2)
kdif   = dbfsamp(ktog+.00001)-dbfsamp(kone+.00001)
`,'kdif']}),
t:()=>({cut:[26,220,700,30,170,190,170,150],box:280,ring:1245,body:210,pres:3000,es:'aHa',esf:7200,essT:'the hats',echo:'.3409',nine:['',`; only in this song: the low end. The kick and the bass share one place, and they share it in time
ktap   rms butterhp:a(aKi, 900), 90
kago   init 1
kago   = (ktap > .006 && kago > .12 ? 0 : kago+1/kr)    ; how long ago was the last stroke?
kcut   = (kago < .07 ? 1 : exp(-(kago-.07)*gkTail*45))
kcut   portk kcut, .004
aKi    Step aKi, aKi*a(kcut), gkS9
aBa    Step aBa, aBa*a(1-2*portk(gkFlip, .02)), gkS9
klow   rms butterlp:a(butterlp:a(aKi+aBa, 110), 110), 2
`,'dbfsamp(klow+.00001)']}),
r:()=>({cut:[24,240,800,32,210,190,260,200],box:250,ring:1396.9,body:230,pres:2800,es:'aHa',esf:7800,essT:'the hats',echo:'.3261',nine:['',`; only in this song: everything breathes with the kick. This is no repair, it is the dance
ktap   rms butterhp:a(aKi, 900), 90
kago   init 9
kago   = (ktap > .01 && kago > .2 ? 0 : kago+1/kr)      ; how long ago was the last stroke?
kpu    = min(1, kago/gkPump)^1.6
kpu    = 1-gkDeep*(1-kpu)
apu    interp portk(kpu, .004, 1)
aBa    Step aBa, aBa*apu, gkS9
aKe    Step aKe, aKe*apu, gkS9
aPa    Step aPa, aPa*apu, gkS9
aLe    Step aLe, aLe*apu, gkS9
aVo    Step aVo, aVo*(.45+.55*apu), gkS9
`,'(1-kpu)']}),
k:()=>({cut:[30,170,1200,34,180,320,400,130],box:400,ring:830.6,body:210,pres:3100,es:'aHa',esf:6400,essT:'the clicks',echo:'.3879',nine:['',`; only in this song: the hall goes out. Each track opens only while it has something to say
aKi, kq1 Shut aKi, gkDry, gkS9
aSn, kq2 Shut aSn, gkDry, gkS9
aHa, kq3 Shut aHa, gkDry, gkS9
aKe, kq4 Shut aKe, gkDry*.55, gkS9
kth    rms butterhp:a(aVo, 2400), 60                     ; the machine has lost its consonants. We make new ones out of noise
ano    rand 1, 2
aVo    Step aVo, aVo+butterhp:a(ano, 3600)*a(kth)*gkTalk*9, gkS9
`,'(1-kq2)']}),
x:()=>({cut:[30,190,700,26,240,130,220,190],box:520,ring:659.3,body:200,pres:2600,es:'aHa',esf:7200,essT:'the hats',echo:'.5488',nine:['',`; only in this song: the fast and the slow. The strokes get their edges back, and the pad draws a curtain
aKi, kq1 Edge aKi, gkSnap, gkS9
aSn, kq2 Edge aSn, gkSnap, gkS9
aHa, kq3 Edge aHa, gkSnap, gkS9
kcu    rms aKi+aSn, 40
kcu    lagud min(1, kcu*9), .004, .22
aclo   butterlp aPa, 420
aPa    Step aPa, aPa+(aclo*.75-aPa)*a(kcu*gkCurt), gkS9
`,'kcu']}),
f:()=>({cut:[30,200,800,34,260,180,240,190],box:350,ring:988,body:200,pres:3200,es:'aHa',esf:7600,essT:'the hats',echo:'.4327',nine:[`
; only in this song: the pocket. To bring somebody in earlier, one reads the file ahead, and then lets it wait a little less
abx    diskin2 "bass.wav", 1, idrop+.1, 1
abx    vdelay3 abx*a(portk(1-gkM4, .02)), a(100-portk(gkEarly, .05)), 200
aBa    Step aBa, abx, gkS9
akx    vdelay3 aKe, a(portk(gkLate, .05)+.03), 200
aKe    Step aKe, akx, gkS9
`,'','gkEarly']}),
p:()=>({cut:[24,170,700,26,190,230,250,130],box:300,ring:932,body:190,pres:3400,es:'aVo',esf:5200,essT:'the S',echo:'.5',nine:[`
; only in this song: the words go to their places. For each hundredth of a second, a table says how many seconds too late or too early they are
koff   table int((idrop+timeinsts())*100), 97
kone   changed2 koff
kfad   lagud (kone == 1 ? 0 : 1), .008, .0005
apos   line idrop, p5, idrop+p5
apos   = apos-a(koff)
; the goodies. At the end of every second bar the needle hangs, and at the end of every fourth, somebody holds the record
ibt    = 60/90                                    ; one beat
kbar   = (idrop+timeinsts()) % (16*ibt)
khol   = (kbar % (8*ibt))-7*ibt                    ; how far are we in the last beat?
khol   = (gkTrick > .01 && khol > 0 ? khol : 0)
kjmp   = (kbar < 8*ibt ? khol-(khol % (ibt/4)) : khol*khol/(2*ibt))
apos   = apos-interp(kjmp)
avx    tablei limit(apos, 0, p5)*sr, 98
avx    = avx*a(kfad)*a(portk(1-gkM8, .02))
fvx    pvsanal avx, 2048, 256, 2048, 1       ; and somebody very large speaks below
fdn    pvscale fvx, .5
adn    pvsynth fdn
avx    = avx+adn*a(portk(gkUnder, .05))*.8
aVo    Step aVo, avx, gkS9
`,'','abs(koff)']}),
h:()=>({cut:[26,220,800,32,200,190,300,180],box:310,ring:1108.7,body:220,pres:3000,es:'aVo',esf:5200,essT:'the S',echo:'.3629',nine:[`
; only in this song: a voice that jumps from tone to tone. It is read a little ahead, because the analysis needs a moment
asng   diskin2 "voice.wav", 1, idrop+1024/sr, 1
ktim   = (idrop+timeinsts()) % p5
ktun   tablei ktim*100, 99             ; how many octaves too high or too low? One number for each hundredth of a second
fsng   pvsanal asng*a(portk(1-gkM8, .02)), 1024, 256, 1024, 1
ftun   pvscale fsng, semitone(ktun*12), 1    ; the 1 keeps the mouth as it is
fmou   pvswarp ftun, semitone(portk(gkMouth, .05)), 0    ; and here, only the mouth gets larger or smaller
atun   pvsynth fmou
fup    pvscale fsng, semitone(ktun*12+7), 1  ; the same voice, a fifth higher and an octave lower
flo    pvscale fsng, semitone(ktun*12-12), 1
fup    pvsbandp fup, 60, 90, 6500, 8000      ; above that, only noise of the analysis is left
flo    pvsbandp flo, 40, 60, 5000, 6500
aup    pvsynth fup
alo    pvsynth flo
atun   = atun+(aup*.6+alo*.7)*a(portk(gkChoir, .05))
aVo    Step aVo, atun, gkS9
`,'','abs(ktun)*12']}),
d:()=>({cut:[26,150,600,28,150,160,200,140],box:290,ring:1244.5,body:180,pres:2600,es:'aHa',esf:7000,essT:'the hats',echo:'.625',nine:['',`; only in this song: an old tape. It runs a little unevenly, it forgets the high tones, and it presses what is loud
kwo    = (sin(6.2832*.62*timeinsts:k())*.9+.35*jspline:k(1, 1.5, 5)+sin(6.2832*3.1*timeinsts:k())*.12)*gkWow
awo    interp 7+kwo*5.5
aSn    Tape aSn, awo, gkAge, gkS9
aHa    Tape aHa, awo, gkAge, gkS9
aKe    Tape aKe, awo, gkAge, gkS9
aPa    Tape aPa, awo, gkAge, gkS9
aLe    Tape aLe, awo, gkAge, gkS9
aVo    Tape aVo, awo, gkAge*.55, gkS9
ahs    butterbp pinker(), 4200, 5200
acr    dust2 .5, 9
acr    = mode(acr, 2300, 4)*.22+mode(dust:a(.5, .7), 900, 5)*.25
aPa    = aPa+(ahs*.012+acr)*a(portk(gkDust*gkS9, .05))
`,'abs(kwo)']})};
export const DESK=(k,N)=>{const c=CFG[k](N);return `instr 1                                ; the desk. p4: where the song begins, p5: how long it is
idrop  = p4
aKi    Track "kick.wav", idrop, p5, 1, gkM1
aSn    Track "snare.wav", idrop, p5, 1, gkM2
aHa    Track "hats.wav", idrop, p5, 1, gkM3
aBa    Track "bass.wav", idrop, p5, 1, gkM4
aKe    Track "keys.wav", idrop, p5, 1, gkM5
aPa    Track "pad.wav", idrop, p5, 1, gkM6
aLe    Track "lead.wav", idrop, p5, 1, gkM7
aVo    Track "voice.wav", idrop, p5, 1, gkM8
aRough = (aKi+aSn+aHa+aBa+aKe+aPa+aLe+aVo)*.42
${c.nine[0]}
; 1. clean: what nobody needs goes out
aKi    Step aKi, butterhp:a(aKi, ${c.cut[0]}*gkCut), gkS1
aSn    Step aSn, butterhp:a(aSn, ${c.cut[1]}*gkCut), gkS1
aHa    Step aHa, butterhp:a(aHa, ${c.cut[2]}*gkCut), gkS1
aBa    Step aBa, butterhp:a(aBa, ${c.cut[3]}*gkCut), gkS1
aKe    Step aKe, butterhp:a(aKe, ${c.cut[4]}*gkCut), gkS1
aPa    Step aPa, butterhp:a(aPa, ${c.cut[5]}*gkCut), gkS1
aLe    Step aLe, butterhp:a(aLe, ${c.cut[6]}*gkCut), gkS1
ax     butterhp aVo, ${c.cut[7]}*gkCut
ax     butterhp ax, ${c.cut[7]}*gkCut
ah     butterbr ax, 120, 9
ah     butterbr ah, 180, 9
ah     butterbr ah, 300, 9
ax     = ax+(ah-ax)*a(portk(gkHum, .05))
kopen  = (rms:k(ax, 20) > .012 ? 1 : 0)   ; and when nobody sings, the microphone is closed
ax     = ax*a(lagud:k(kopen, .01, .25)*.97+.03)
aVo    Step aVo, ax, gkS1

${c.nine[1]}
; 3. the equalizer: take away first, then add
ax     pareq aKe, ${c.box}, dB(-gkBox), 1.1
aKe    Step aKe, ax, gkS3
ax     pareq aSn, ${c.ring}, dB(-gkRing), 9
ax     pareq ax, ${c.body}, dB(gkBody), 1
aSn    Step aSn, ax, gkS3
ax     pareq aVo, 300, dB(-gkBox*.4), 1
ax     pareq ax, ${c.pres}, dB(gkPres), .8
aVo    Step aVo, ax, gkS3
ax     pareq aBa, 800, dB(gkBody*1.2), .8
aBa    Step aBa, ax, gkS3

; 4. ${c.essT}: only the band in which it hisses is pressed down, and only while it hisses
ahi    butterhp ${c.es}, ${c.esf}
ahi    butterhp ahi, ${c.esf}
kes    = dbfsamp(rms:k(ahi, 90)+.000001)
kde    = min(18, max(0, kes-gkEss)*.85)
kde    lagud kde, .001, .05
ax     pareq ${c.es}, ${c.esf}+400, dB(-kde), .7, 2  ; the whole top goes down like a shelf, and comes back at once
${c.es}    Step ${c.es}, ax, gkS4

; 5. dynamics
ax, kr1 Press aVo, gkThr, gkRat, .006, .14, gkMake
ax, kr2 Press ax, gkThr+6, 6, .002, .06, 0
aVo    Step aVo, ax, gkS5
aDr    = aKi+aSn+aHa                     ; all drums again, flattened from above and lifted from below, and a little of it beside the original
aD2, kr3 Press aDr, -34, 8, .003, .09, 15
aD2    = tanh(aD2)*.5*a(portk(gkTop*gkS5, .03))

; 2. the faders, and left and right. They stand here, because one balances what has been cleaned
kb     portk gkS2, .03, i(gkS2)
k1     = 1+(dB(gkV1)-1)*kb
k2     = 1+(dB(gkV2)-1)*kb
k3     = 1+(dB(gkV3)-1)*kb
k4     = 1+(dB(gkV4)-1)*kb
k5     = 1+(dB(gkV5)-1)*kb
k6     = 1+(dB(gkV6)-1)*kb
k7     = 1+(dB(gkV7)-1)*kb
k8     = 1+(dB(gkV8)-1)*kb

; 6. make room: who steps back for whom?
akf    follow2 aKi, .002, .11
kki    downsamp akf
kdu    = 1-min(.9, kki*2.6*gkDuck)*portk:k(gkS6, .03)
aBa    = aBa*a(kdu)
kvo    rms aVo, 14
kvo    lagud kvo, .02, .3
kon    = min(1, kvo*12)*gkMroom*portk:k(gkS6, .03)
ax     butterbp aKe, 2400, 2900
aKe    = (aKe-ax*a(kon*.8))*a(1-kon*.28)
ax     butterbp aPa, 2400, 2900
aPa    = (aPa-ax*a(kon*.85))*a(1-kon*.4)
ax     butterbp aLe, 2400, 2900
aLe    = (aLe-ax*a(kon*.7))*a(1-kon*.35)

; left and right
aL     = 0
aR     = 0
a1, a2 pan2 aKi*k1, .5+(gkP1-.5)*kb
aL     = aL+a1
aR     = aR+a2
a1, a2 pan2 aSn*k2, .5+(gkP2-.5)*kb
aL     = aL+a1
aR     = aR+a2
a1, a2 pan2 aHa*k3, .5+(gkP3-.5)*kb
aL     = aL+a1
aR     = aR+a2
a1, a2 pan2 aBa*k4, .5+(gkP4-.5)*kb
aL     = aL+a1
aR     = aR+a2
a1, a2 pan2 aKe*k5, .5+(gkP5-.5)*kb
aL     = aL+a1
aR     = aR+a2
a1, a2 pan2 aLe*k7, .5+(gkP7-.5)*kb
aL     = aL+a1
aR     = aR+a2
a1, a2 pan2 aVo*k8, .5+(gkP8-.5)*kb
aL     = aL+a1
aR     = aR+a2
aL     = aL+aD2*a(k2)
aR     = aR+aD2*a(k2)

; 7. space, width, sparkle
ks     portk gkS7, .03, i(gkS7)
aw     = aPa*k6                          ; the pad gets wide: two copies that wander a little in time
kw     = gkWide*ks
ad1    vdelay3 aw, a(11+3*lfo:k(1, .31)), 40
ad2    vdelay3 aw, a(17+4*lfo:k(1, .23)), 40
a1, a2 pan2 aw, .5+(gkP6-.5)*kb
aL     = aL+a1*(1-kw*.45)+ad1*kw*.6
aR     = aR+a2*(1-kw*.45)+ad2*kw*.6
asnd   = (aVo*k8*.5+aSn*k2*.35+aKe*k5*.35+aLe*k7*.5)*ks
apre   delay butterhp:a(asnd, 320), .028
arL, arR reverbsc apre, apre, .8, 6500
aL     = aL+arL*gkHall*.55
aR     = aR+arR*gkHall*.55
aecho  = (aVo*k8*.45+aLe*k7*.5)*ks*gkEcho
aeL    init 0
aeR    init 0
aeL    delay aecho+aeR*.38, ${c.echo}
aeR    delay butterlp:a(aeL, 3200), ${c.echo}
aL     = aL+butterhp:a(aeL, 300)*.6
aR     = aR+butterhp:a(aeR, 300)*.6
aside  = aL-aR
ahL    butterhp aL, 5500                 ; a little distortion of the highest octaves only
ahR    butterhp aR, 5500
aL     = aL+butterhp:a(tanh(ahL*6), 7000)*.16*gkSpark*ks
aR     = aR+butterhp:a(tanh(ahR*6), 7000)*.16*gkSpark*ks
aL     = aL*.42
aR     = aR*.42

; 8. the master
aoL    = aL
aoR    = aR
amL    butterhp aL, 24
amR    butterhp aR, 24
amL    pareq amL, 90, dB(gkTilt*-.7), .7, 1
amR    pareq amR, 90, dB(gkTilt*-.7), .7, 1
amL    pareq amL, 6500, dB(gkTilt), .7, 2
amR    pareq amR, 6500, dB(gkTilt), .7, 2
kgl    rms amL+amR, 12                    ; the glue: slow, soft, and the same for both sides
kgl    = max(0, dbfsamp(kgl*.5+.000001)+24)*(1-1/gkGlue)
kgl    lagud kgl, .03, .25
kgl    = dB(-kgl+(gkGlue-1)*1.6+gkLoud)
amL    = amL*a(kgl)
amR    = amR*a(kgl)
kpk    max_k max(abs(amL), abs(amR)), 1, 1 ; the limiter looks four milliseconds ahead
kgn    = min(1, .84/(kpk+.000001))
kgn    lagud kgn, .12, .0012
amL    delay amL, .004
amR    delay amR, .004
amL    = limit(amL*a(kgn), -.89, .89)
amR    = limit(amR*a(kgn), -.89, .89)
aL     Step aoL, amL, gkS8
aR     Step aoR, amR, gkS8

; how loud are the two, for an ear?
ak     pareq butterhp:a(aRough, 60), 1500, 1.58, .7, 2
kA     rms ak, .35
ak     pareq butterhp:a(aL+aR, 60), 1500, 1.58, .7, 2
kB     rms ak*.5, .35
kA     = dbfsamp(kA+.00001)
kB     = dbfsamp(kB+.00001)
       chnset kA, "lA"
       chnset kB, "lB"
       chnset kr1*gkS5, "rC"
       chnset kde*gkS4, "rE"
       chnset ${c.nine[2]}, "rX"
       chnset (1-kdu), "rD"
       chnset kon, "rM"
kse    portk gkAb, .012, i(gkAb)
kq     = gkEq*limit(kA-kB, -20, 12)      ; equally loud: the louder one is turned down, or up, until both are the same
kq     portk kq, .3
aoutL  = aRough+(aL*a(dB(kq))-aRough)*kse
aoutR  = aRough+(aR*a(dB(kq))-aRough)*kse
aenv   linsegr 0, .01, 1, .04, 0
gaL    = gaL+aoutL*aenv
gaR    = gaR+aoutR*aenv
endin`};
export const ROOMC=`instr 90
       outs limit(gaL*gkVol, -1, 1), limit(gaR*gkVol, -1, 1)
gaL    = 0
gaR    = 0
endin`;
