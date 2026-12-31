/* Csound Rising: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 16384, 10, 1
; twenty-four sines, each one kint half-tones above the next. krise carries all of them. At the bottom and at the top, nobody hears them
opcode Climb, a, ikk
 ivo, kint, krise xin
 kwh   = 24*kint
 kpos  = ivo*kint+krise
 kpos  = kpos-kwh*int(kpos/kwh)
 kpos  = (kpos < 0 ? kpos+kwh : kpos)
 kg    = limit(min(kpos/26, (100-kpos)/26), 0, 1)
 kg    = kg*kg*(3-2*kg)
 khz   = 27.5*2^(min(kpos, 108)/12)
 kear  = 1/(1+khz/2600)
 a1    oscili kg*kear*(khz > 14000 ? 0 : 1), min(khz, 14000), giSine
 if ivo < 23 then
  a2   Climb ivo+1, kint, krise
  a1   = a1+a2
 endif
       xout a1
endop
giTam  ftgen 0, 0, 32, -2, 1, 1.52, 1.93, 2.41, 2.77, 3.36, 3.81, 4.47, 5.13, 5.58, 6.32, 7.21, 7.93, 8.84, 9.61, 10.9, 12.3, 13.4, 15.2, 17.1, 19.3, 21.8, 24.9, 28.3
; a large tam-tam. The stronger one rolls, the more partials wake up, the highest ones last
opcode Metal, a, ikk
 ivo, kf, kp xin
 ira   table ivo, giTam
 ira2  rnd 1
 kwake = limit((kp*1.35-ivo*.036)*4, 0, 1)
 kwake portk kwake*kwake, .25+.9/(1+ivo*.3)
 kfl   randi .35, 2+ivo*.7, ira2
 a1    oscili kwake*(.65+kfl)/(1+ivo*.09), kf*ira*(1+(ivo%2)*.0013), giSine, ira2
 if ivo < 23 then
  a2   Metal ivo+1, kf, kp
  a1   = a1+a2
 endif
       xout a1
endop`;
const OUT=`gaL    = gaL+aL*p5
gaR    = gaR+aR*p5
endin`,T=`kt     line p4, p3, p4+p3\n`;
const TAM=`atam   Metal 0, KF, KP
kno    portk KP*KP*KP, .12
ahi    rand .5, 2
ahi    butterbp ahi, 2600+4200*KP, 3200
ahi    = ahi*kno*.55
kro    phasor 11+7*KP
alow   oscili (.4+.6*exp(-kro*4))*KP, KF*.5, giSine`;
export const I={
1:`instr 1                              ; it rises and rises. p9 half-tones from one voice to the next, p10 half-tones in a second at the beginning, p11 at the end
${T}ke     = min(1, kt*.5)*min(1, max(0, (p8-kt)*.4))
krise  = p10*kt+(p11-p10)*kt*kt/(2*p8)
a1     Climb 0, p9, krise
a1     = a1*interp(ke)*.12
aL     = a1*sqrt(1-p6)*1.41
aR     = a1*sqrt(p6)*1.41
${OUT}`,
2:`instr 2                              ; one single swell on a tam-tam. p9 the table with the line that somebody has drawn
${T}kpw    tablei min(.999, kt/p8)*32, p9
kpw    portk kpw, .08, 0
${TAM.replace(/KF/g,'p7').replace(/KP/g,'kpw')}
ke     = min(1, max(0, (p8-kt)*3))
aL     = (atam*.12+alow*.2+ahi)*interp(ke*(.12+.88*kpw))*.8
aR     delay aL, .013
${OUT}`,
3:`instr 3                              ; a tone like an organ, with soft overtones. p9 seconds to come, p10 the pitch at the end, as a multiple of p7
${T}ke     = min(1, kt/p9)*min(1, max(0, (p8-kt)/min(p9, 2)))
kf     = p7*(1+(p10-1)*min(1, kt/p8))
a1     oscili .5, kf, giSine
a2     oscili .24, kf*2, giSine
a3     oscili .13, kf*3, giSine
a4     oscili .07, kf*4, giSine
a5     oscili .05, kf*5, giSine
a1     = (a1+a2+a3+a4+a5)*interp(ke*ke*(3-2*ke))*.4
aL     = a1*sqrt(1-p6)*1.41
aR     = a1*sqrt(p6)*1.41
${OUT}`,
4:`instr 4                              ; a string of the piano that plays itself
${T}kd     = exp(-kt*(1.1+p7/900))
a1     oscili kd, p7, giSine
a2     oscili kd*kd*.5, p7*2.001, giSine
a3     oscili kd^3*.3, p7*3.004, giSine
a4     oscili kd^4*.18, p7*4.01, giSine
an     rand exp(-kt*140)*.22, 2
an     butterlp an, 3500
a1     = (a1+a2+a3+a4+an)*interp(min(1, kt*700)*min(1, max(0, (p8-kt)*20)))*.36
aL     = a1*sqrt(1-p6)*1.41
aR     = a1*sqrt(p6)*1.41
${OUT}`};
export const HANDS=`instr 31                                       ; rising, under your hand
kin    portk chnget:k("rin"), 1.2, chnget:i("rin")
ksp    portk chnget:k("rsp"), .4, chnget:i("rsp")
krise  init 0
krise  = krise+ksp/kr
a1     Climb 0, kin, krise
a1     = a1*linsegr:k(0, 1.5, 1, 1.5, 0)*.12
gaL    = gaL+a1
gaR    = gaR+a1
endin
instr 32                                       ; the tam-tam, under your hand
kpw    portk chnget:k("tpw"), .15, 0
kfu    chnget "tfu"
${TAM.replace(/KF/g,'kfu').replace(/KP/g,'kpw')}
a1     = (atam*.12+alow*.2+ahi)*interp(.12+.88*kpw)*.7*linsegr:k(1, .6, 0)
gaL    = gaL+a1
gaR    = gaR+delay:a(a1, .013)
endin
instr 33                                       ; a tone that stays. p4 Hz, p5 loudness, p6 pan, p7 its cents away from the pure pitch when the knob is at the end
kte    portk chnget:k("hte"), .1, chnget:i("hte")
kf     = p4*2^(p7*kte/1200)
a1     oscili .5, kf, giSine
a2     oscili .24, kf*2, giSine
a3     oscili .13, kf*3, giSine
a4     oscili .07, kf*4, giSine
a5     oscili .05, kf*5, giSine
a1     = (a1+a2+a3+a4+a5)*linsegr:k(0, .4, 1, 1.2, 0)*p5*.4
gaL    = gaL+a1*sqrt(1-p6)*1.41
gaR    = gaR+a1*sqrt(p6)*1.41
endin
instr 34                                       ; one tone opens. p4 which voice, from -1 to 1, p5 loudness
kwi    portk chnget:k("bwi"), .12, chnget:i("bwi")
kfu    portk chnget:k("bfu"), .1, chnget:i("bfu")
kf     = kfu+p4*kwi*.5
a1     oscili .55, kf, giSine
a2     oscili .16, kf*2, giSine
a3     oscili .06, kf*3, giSine
a1     = (a1+a2+a3)*linsegr:k(0, .6, 1, 1, 0)*p5*.4
gaL    = gaL+a1*sqrt(.5-.3*p4)*1.41
gaR    = gaR+a1*sqrt(.5+.3*p4)*1.41
endin`;
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)))+'\n'+HANDS;
