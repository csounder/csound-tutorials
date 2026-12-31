/* Csound sans maître: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 16384, 10, 1
; nine resonators: four ratios, how long they ring (at C4), and how hard the hammer is
giRes  ftgen 0, 0, 64, -2, 1, 2.003, 3.01, 4.03, 4.5, .5,  1, 3.99, 9.6, 2.01, 5, .15,  1, 2, 3, 4, 2.2, .25,  1, 2.76, 5.4, 8.93, 3.2, .4,  1, 1.19, 2, 2.74, 6, .3,  1, 2.005, 3.02, 5.05, 1.1, .7,  1, 2.01, 3.03, 4.08, 2.8, .8,  1, 2, 3.01, 4.02, 1.7, .4,  1, 4, 10.1, 6.2, 2.6, .1`;
const OUT=`gaL    = gaL+aL*p5
gaR    = gaR+aR*p5
endin`,T=`kt     line p4, p3, p4+p3\n`;
export const I={
1:`instr 1                              ; something struck. p9 which one, 0 to 8. p10 how fast it flies around you when it is loud
${T}ib     = p9*6
i1     table ib, giRes
i2     table ib+1, giRes
i3     table ib+2, giRes
i4     table ib+3, giRes
iri    table ib+4, giRes
iha    table ib+5, giRes
iri    = iri*(261.6/p7)^.5
kd     = exp(-kt*4/iri)
ibr    = .25+.75*p5
a1     oscili kd, p7*i1, giSine
a2     oscili kd*kd*.6*ibr, p7*i2, giSine
a3     oscili kd^3*.4*ibr, min(p7*i3, 15000), giSine
a4     oscili kd^4*.3*ibr*ibr, min(p7*i4, 15000), giSine
an     rand iha*.35*exp(-kt*110), 2
an     butterlp an, 5000
asig   = (a1+a2+a3+a4+an)*interp(min(1, kt*500)*min(1, max(0, (p8-kt)*12)))*.3
kpa    = p6
if p10 > 0 then
 ; the loudness turns the wheel. When the tone dies away, the wheel slows down
 kph   phasor p10*kd+.05, p6
 kpa   = .5+.48*sin(6.2832*kph)
endif
aL     = asig*sqrt(1-kpa)*1.41
aR     = asig*sqrt(kpa)*1.41
${OUT}`,
2:`instr 2                              ; somebody who blows. p9 0: a flute, 1: a reed. p10 how strongly it flutters
${T}ke     = min(1, kt*18)*min(1, max(0, (p8-kt)*9))
kfl    oscili .5*p10, 19, giSine
ke     = ke*(1-.5*p10+kfl)
kvi    oscili .006*min(1, kt*1.5), 5.3, giSine
kf     = p7*(1+kvi)
as     oscili 1, kf, giSine
a2     oscili .22, kf*2, giSine
an     rand .25, 2
an     butterbp an, kf, kf*.12+20
ar     vco2 .8, kf, 10
ar     butterlp ar, kf*2+900
asig   = (p9 > .5 ? ar*.8 : as+a2+an)*interp(ke)*.27
aL     = asig*sqrt(1-p6)*1.41
aR     = asig*sqrt(p6)*1.41
${OUT}`};
export const HANDS='';
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)));
