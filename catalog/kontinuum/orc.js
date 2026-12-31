/* Csound Moments and Csound Kontinuum: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 16384, 10, 1
giPat  ftgen 870, 0, 17, -2, 1, 0, 0, .6, 0, 0, .8, 0, 0, 0, 1, 0, .5, .5, 0, 0
; a rhythm of sixteen places runs in a circle. Each stroke makes a resonator ring
opcode Pulses, a, kkki
 kcyc, kring, khz, itab xin
 aph   phasor kcyc
 aste  = aph*16
 afr   = aste-int(aste)
 ahit  table aste, itab
 krat  = kcyc*16
 apu   = ahit*exp(-1*afr*(900/max(.1, krat)))
 kf    = limit(khz, 40, 6000)
 kq    = limit(3.14159*kf*kring, 1, 90000)
 ar    mode apu, kf, kq
 ar2   mode apu, min(kf*2.76, 9000), limit(kq*.8, 1, 60000)
 kno   = .055*sqrt(kf/300)
 ; the faster and the longer it rings, the more strokes pile up
 kpil  = 1/sqrt(1+krat*kring*.5)
 apd   dcblock2 apu
 kto   = limit((krat-60)/600, 0, 1)
       xout (ar+ar2*.35)*kno*kpil+apd*(.35-.12*kto)
endop
; the disc turns, and four microphones listen. Two of them are your ears
opcode Disc, aa, akk
 asi, krps, kdep xin
 aph   phasor krps
 adl   = .006+.0042*kdep*(oscili:a(1, krps, giSine)+1)
 adr   = .006+.0042*kdep*(oscili:a(1, krps, giSine, .25)+1)
 al    vdelay3 asi, adl*1000, 40
 ar    vdelay3 asi, adr*1000, 40
 aal   oscili .5, krps, giSine, .5
 aar   oscili .5, krps, giSine, .0
 al    = al*(.5+aal*kdep+.5*(1-kdep))
 ar    = ar*(.5+aar*kdep+.5*(1-kdep))
       xout al, ar
endop
opcode Source, a, ik
 iso, khz xin
 if iso == 0 then
  a1   vco2 .4, khz, 12
  a2   vco2 .25, khz*1.498, 12
  a1   = a1+a2
  a1   tone a1, 2600
 elseif iso == 1 then
  a1   rand .7, 2
  a1   butterbp a1, khz*4, khz*2.2
 else
  km   oscili .5, 3.1, giSine
  a1   oscili .5, khz*2*(1+.012*km), giSine
  a2   oscili .3, khz*5.43, giSine
  a3   oscili .2, khz*8.11, giSine
  a1   = a1+a2+a3
 endif
       xout a1
endop`;
const OUT=`gaL    = gaL+aL*p5
gaR    = gaR+aR*p5
endin`,T=`kt     line p4, p3, p4+p3\n`,PAN=`aL     = a1*sqrt(1-p6)*1.41
aR     = a1*sqrt(p6)*1.41\n`;
export const I={
1:`instr 1                              ; from a beat to a tone. p9 the table with the rhythm, p10 and p11 rounds in a second, p12 and p13 how long each stroke rings
${T}ku     = min(1, kt/p8)
ke     = min(1, kt*15)*min(1, max(0, (p8-kt)*5))
a1     Pulses p10*(p11/p10)^ku, p12*(p13/p12)^ku, p7, p9
a1     = tanh(a1*interp(ke)*1.6)*.6
aL     = a1
aR     delay a1, .009
${OUT}`,
2:`instr 2                              ; one of the threads of a tone. p9 how far it goes, in half-tones. p10 when it leaves, p11 what becomes of it: 0 a glide, 1 pulses, 2 noise
${T}ku     = min(1, kt/p8)
kgo    = limit((ku-p10)/max(.05, .97-p10), 0, 1)
kgs    = kgo*kgo
kf     = p7*2^(p9*kgs/12)*(1+.0015*sin(kt*(1.7+p10*3)))
a1     oscili .5, kf, giSine
a2     oscili .2*(1-kgo*.7), kf*2, giSine
a1     = a1+a2
if p11 == 1 then
 kpr   = 26*(1-kgo)+2.5
 kph   phasor kpr
 a1    = a1*interp(1-kgo+kgo*exp(-kph*6)*1.6)
elseif p11 == 2 then
 an    rand 1.2, 2
 an    butterbp an, kf, 12+kf*.5*kgo
 a1    = a1*interp(1-kgo)+an*interp(kgo)
endif
ke     = min(1, kt*3)*min(1, max(0, (p8-kt)*.8))
kpa    = limit(.5+(p6-.5)*kgo*1.9, .03, .97)
a1     = a1*interp(ke)*.55
aL     = a1*interp(sqrt(1-kpa))*1.41
aR     = a1*interp(sqrt(kpa))*1.41
${OUT}`,
3:`instr 3                              ; a tone of a melody. p9 its color: 0 clear, 1 dark, 2 shiny. p10 half-tones that it glides at the end
${T}ke     = min(1, kt*30)*min(1, max(0, (p8-kt)*12))
kgl    = max(0, kt/p8-.6)/.4
kf     = p7*2^(p10*kgl*kgl/12)*(1+.004*sin(kt*33)*min(1, kt*1.2))
if p9 == 0 then
 a1    oscili .6, kf, giSine
 a2    oscili .25*exp(-kt*3), kf*3, giSine
 a1    = a1+a2
elseif p9 == 1 then
 a1    vco2 .55, kf, 10
 a1    butterlp a1, kf*2.2+300
else
 am    oscili 1, 311, giSine
 a1    vco2 .6, kf, 12
 a1    = a1*(.35+.65*am)
endif
a1     = a1*interp(ke*(.35+.65*exp(-kt*1.6)))*.62
${PAN}${OUT}`,
4:`instr 4                              ; something struck. p9 what: 0 skin, 1 wood, 2 metal
${T}irt    = (p9 == 0 ? 1.59 : (p9 == 1 ? 2.57 : 1.483))
irt2   = (p9 == 0 ? 2.14 : (p9 == 1 ? 4.97 : 2.932))
idc    = (p9 == 0 ? 7 : (p9 == 1 ? 22 : 1.5))
kd     = exp(-kt*idc)
a1     oscili kd, p7*(1+(p9 == 0 ? .5*exp(-kt*40) : 0)), giSine
a2     oscili kd*kd*.6, p7*irt, giSine
a3     oscili kd^3*.5, p7*irt2, giSine
an     rand exp(-kt*160)*.6, 2
a1     = (a1+a2+a3+an)*interp(min(1, kt*900)*min(1, max(0, (p8-kt)*30)))*.36
${PAN}${OUT}`,
5:`instr 5                              ; a band of noise that wanders. p9 the frequency at the end, as a multiple, p10 how wide it is
${T}ku     = min(1, kt/p8)
kf     = min(p7*p9^ku, 15000)
an     rand 1, 2
a1     butterbp an, kf, 10+min(kf*p10, 9000)
a1     butterbp a1, kf, 10+min(kf*p10*1.5, 12000)
a1     = a1*interp(sin(3.14159*ku)^.7)*.5/sqrt(p10+.03)
aL     = a1*interp(sqrt(limit(p6+(1-2*p6)*ku, 0, 1)))*1.41
aR     = a1*interp(sqrt(limit(1-p6-(1-2*p6)*ku, 0, 1)))*1.41
${OUT}`,
6:`instr 6                              ; a sound on the rotating table. p9 which one, p10 and p11 turns in a second at the beginning and at the end
${T}ke     = min(1, kt*4)*min(1, max(0, (p8-kt)*2))
a1     Source p9, k(p7)
a1     = a1*interp(ke)
krs    = p10*(p11/p10)^min(1, kt/p8)
aL, aR Disc a1, krs, 1
aL     = aL*.7
aR     = aR*.7
${OUT}`};
export const HANDS=`instr 41                                       ; from a beat to a tone, under your hand
kcy    portk chnget:k("kcy"), .06, chnget:i("kcy")
kri    portk chnget:k("kri"), .06, chnget:i("kri")
khz    portk chnget:k("khz"), .05, chnget:i("khz")
a1     Pulses kcy, kri, khz, 870
a1     = tanh(a1*1.6)*.5*linsegr:k(0, .03, 1, .2, 0)
gaL    = gaL+a1
gaR    = gaR+delay:a(a1, .009)
endin
instr 42                                       ; one place of the rhythm. p4 which, p5 how loud
       tablew p5, p4, 870
endin
instr 43                                       ; one thread, under your hand. p4 which one, p5 what becomes of it, p6 side
Sch    sprintf "d%d", p4
kd     portk chnget:k(Sch), .12, 0
kfu    portk chnget:k("sfu"), .08, chnget:i("sfu")
kgo    = limit(abs(kd)/24, 0, 1)
kf     = kfu*2^(kd/12)*(1+.0015*sin(times:k()*(1.7+p4*.6)))
a1     oscili .5, min(kf, 9000), giSine
a2     oscili .2*(1-kgo*.7), min(kf*2, 12000), giSine
a1     = a1+a2
if p5 == 1 then
 kph   phasor 26*(1-kgo)+2.5
 a1    = a1*interp(1-kgo+kgo*exp(-kph*6)*1.6)
elseif p5 == 2 then
 an    rand 1.2, 2
 an    butterbp an, min(kf, 9000), 12+min(kf, 9000)*.5*kgo
 a1    = a1*interp(1-kgo)+an*interp(kgo)
endif
kpa    = limit(.5+(p6-.5)*kgo*1.9, .03, .97)
a1     = a1*linsegr:k(0, .4, 1, .6, 0)*.09
gaL    = gaL+a1*interp(sqrt(1-kpa))*1.41
gaR    = gaR+a1*interp(sqrt(kpa))*1.41
endin
instr 46                                       ; the table, under your hand. p4 which sound
krp    portk chnget:k("rrp"), .1, 0
khz    portk chnget:k("rhz"), .1, chnget:i("rhz")
a1     Source p4, khz
a1     = a1*linsegr:k(0, .2, 1, .3, 0)
aL, aR Disc a1, krp, limit(abs(krp)*4, 0, 1)
gaL    = gaL+aL*.42
gaR    = gaR+aR*.42
endin`;
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)))+'\n'+HANDS;
