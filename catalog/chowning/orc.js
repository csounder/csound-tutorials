/* Csound Modulations: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 16384, 10, 1
giBell ftgen 0, 0, 12, -2, .56, .92, 1.19, 1.71, 2, 2.74, 3, 3.76, 4.07, 5.18, 6.33, 7.6
; five points, at 0, 4, 20, 60 and 100 percent of the time
opcode Five, k, kiiiii
 kx, i1, i2, i3, i4, i5 xin
 ky    = (kx < .04 ? i1+(i2-i1)*kx/.04 : (kx < .2 ? i2+(i3-i2)*(kx-.04)/.16 : (kx < .6 ? i3+(i4-i3)*(kx-.2)/.4 : i4+(i5-i4)*(min(1, kx)-.6)/.4)))
       xout ky
endop
; twelve sines. ku 0: a bell. ku .5: the same partials in order, but each one alone. ku 1: they tremble together, and somebody sings
opcode Partial, a, ikkkkk
 in1, kf, ku, kvow, kvib, kbr xin
 ibell table in1, giBell
 iran  rnd 1
 kin   = limit(1-ku*2.2, 0, 1)
 krat  = in1+1+(ibell-in1-1)*kin
 ktre  = limit(ku*2-1, 0, 1)
 khz   = kf*krat*(1+kvib*ktre)
 kf1   = (kvow < 1 ? 310+140*kvow : (kvow < 2 ? 450+300*(kvow-1) : (kvow < 3 ? 750-300*(kvow-2) : 450-150*(kvow-3))))
 kf2   = (kvow < 1 ? 700+100*kvow : (kvow < 2 ? 800+380*(kvow-1) : (kvow < 3 ? 1180+620*(kvow-2) : 1800+500*(kvow-3))))
 kd1   = (khz-kf1)/(110+kf1*.12)
 kd2   = (khz-kf2)/170
 kd3   = (khz-2850)/330
 kv    = 1/(1+kd1*kd1)+.55/(1+kd2*kd2)+.3/(1+kd3*kd3)+(in1 == 0 ? .5 : .015)
 kb    = 1/(1+in1*.35)
 kam   = kb*kin+kv*(1-kin)
 kdec  = 1-kin*(1-kbr^(.3+in1*.16))
 asi   oscili kam*kdec*.3, min(khz, 15000), giSine, iran
 aou   = asi
 if in1 < 11 then
  anx  Partial in1+1, kf, ku, kvow, kvib, kbr
  aou  = asi+anx
 endif
       xout aou
endop`;
const OUT=`gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin`,T=`kt     line p4, p3, p4+p3\n`;
export const I={
1:`instr 1                              ; one sine modulates another. p9 carrier, p10 modulator, both as multiples of p7
; p11 to p15 the loudness, p16 to p20 the modulation index
${T}kx     = kt/p8
ka     Five kx, p11, p12, p13, p14, p15
ki     Five kx, p16, p17, p18, p19, p20
kfm    = p7*p10
kpv    = ki*min(kfm, 9000)
am     oscili kpv, kfm, giSine
a1     oscili 1, p7*p9+am, giSine
am2    oscili kpv, kfm*1.0007, giSine
a2     oscili 1, p7*p9*1.0011+am2, giSine
ke     = ka*min(1, max(0, (p8-kt)*60))
aL     = (a1*.7+a2*.3)*interp(ke)*.4
aR     = (a1*.3+a2*.7)*interp(ke)*.4
${OUT}`,
2:`instr 2                              ; from a bell to a voice. p9 and p10: where it begins and ends, from 0 (bell) to 1 (voice). p11, p12 the vowel
${T}kx     = min(1, kt/p8)
ku     = p9+(p10-p9)*kx*kx*(3-2*kx)
kvi    oscili .011, 5.1+rnd(.7), giSine
kra    randi .004, 7, 2
a1     Partial 0, p7, ku, p11+(p12-p11)*kx, kvi+kra, exp(-kt*2.2)
ke     = min(1, kt/(.02+.25*p9))*min(1, max(0, (p8-kt)/min(.8, p8*.3)))
asig   = a1*interp(ke)*.48
aL     = asig
aR     = asig
${OUT}`,
3:`instr 3                              ; a sound that flies. p9 the table with its path, p10 and p11 carrier and modulator, p12 the index, p13 strokes in a second (0: one long tone), p14 1: with the room, 0: only softer
${T}kx     = min(.9999, kt/p8)
kpx    tablei kx*64, p9
kpy    tablei kx*64+65, p9
ipx    tablei 0, p9
ipy    tablei 65, p9
kpx    portk kpx, .02, ipx
kpy    portk kpy, .02, ipy
kdi    = sqrt(kpx*kpx+kpy*kpy)+.12
kol    init -1
kvr    = (kol < 0 ? 0 : (kdi-kol)*kr*14)          ; meters in a second, away from you
kvr    portk limit(kvr, -140, 140), .03, 0
kol    = kdi
kdo    = 340/(340+kvr)                            ; the Doppler effect
kst    init 1
if p13 > 0 then
 kph   phasor p13
 kst   = exp(-kph*5)*min(1, kph*60)
endif
am     oscili p12*kst*p7*p11, p7*p11*kdo, giSine
a1     oscili kst, p7*p10*kdo+am, giSine
a1     = a1*interp(min(1, kt*12)*min(1, max(0, (p8-kt)*5)))*.42
kdi2   = max(.5, kdi)
adir   = a1/kdi2*.5
adir   tone adir, 14000/(1+kdi2*(p14 > 0 ? .9 : 0))
kan    = .5+.5*limit(kpx/kdi, -1, 1)*limit(kdi*2.5, 0, 1)
awL, awR reverbsc a1, a1, .9, 6500
kwe    = p14*.2/sqrt(kdi2)
aL     = adir*sqrt(1-kan)*1.35+awL*kwe
aR     = adir*sqrt(kan)*1.35+awR*kwe
${OUT}`,
4:`instr 4                              ; a tone out of one number. p9 this number, p10 the index, p11 how much of the time it needs to come
${T}kx     = kt/p8
ke     = (kx < p11 ? kx/p11 : max(0, 1-(kx-p11)/(1-p11)))
ke     = ke*ke*(3-2*ke)
kfm    = p7*p9
am     oscili p10*ke*kfm, kfm, giSine
am2    oscili p10*.5*ke*kfm*p9, kfm*p9, giSine
aL     oscili .18, p7+am+am2, giSine
aR     oscili .18, p7*1.0008+am+am2, giSine, .25
aL     = aL*interp(ke)
aR     = aR*interp(ke)
${OUT}`};
export const HANDS=`instr 20                                       ; two oscillators under your hand
kmf    port chnget:k("mf"), .04, chnget:i("mf")
kdv    port chnget:k("dv"), .04
kcf    port chnget:k("cf"), .03, chnget:i("cf")
ka     port chnget:k("oam"), .06, 0
am     oscili kdv, kmf, giSine
a1     oscili .34, kcf+am, giSine
a1     = a1*interp(ka)*linsegr:k(1, .15, 0)
gaL    = gaL+a1
gaR    = gaR+a1
endin
instr 21                                       ; a sound in your hand
kpx    port chnget:k("fx"), .035, chnget:i("fx")
kpy    port chnget:k("fy"), .035, chnget:i("fy")
kro    chnget "fro"
kdi    = sqrt(kpx*kpx+kpy*kpy)+.12
kol    init -1
kvr    = (kol < 0 ? 0 : (kdi-kol)*kr*14)
kvr    portk limit(kvr, -140, 140), .04, 0
kol    = kdi
kdo    = 340/(340+kvr)
kst    init 1
if p7 > 0 then
 kph   phasor p7
 kst   = exp(-kph*5)*min(1, kph*60)
endif
am     oscili p6*kst*p4*p5, p4*p5*kdo, giSine
a1     oscili kst, p4*kdo+am, giSine
a1     = a1*port:k(chnget:k("fam"), .05, 0)*.42*linsegr:k(1, .2, 0)
kdi2   = max(.5, kdi)
adir   = a1/kdi2*.5
adir   tone adir, 14000/(1+kdi2*.9*kro)
kan    = .5+.5*limit(kpx/kdi, -1, 1)*limit(kdi*2.5, 0, 1)
awL, awR reverbsc a1, a1, .9, 6500
kwe    = kro*.2/sqrt(kdi2)
gaL    = gaL+adir*sqrt(1-kan)*1.35+awL*kwe
gaR    = gaR+adir*sqrt(kan)*1.35+awR*kwe
endin
instr 22                                       ; from a bell to a voice, under your hand
ku     port chnget:k("vu"), .1, chnget:i("vu")
kvo    port chnget:k("vv"), .15, chnget:i("vv")
kvi    oscili .011, 5.1+rnd(.7), giSine
kra    randi .004, 7, 2
kph    phasor 1/(4.6+rnd(1.5)), rnd(.5)
kbe    = exp(-kph*5)
a1     Partial 0, p4, ku, kvo, kvi+kra, kbe
a1     = a1*linsegr:k(0, .03, 1, .5, 0)*p5
gaL    = gaL+a1*sqrt(1-p6)*.85
gaR    = gaR+a1*sqrt(p6)*.85
endin`;
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)))+'\n'+HANDS;
