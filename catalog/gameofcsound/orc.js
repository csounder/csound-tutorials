/* The Game of Csound: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 16384, 10, 1
giV1   ftgen 0, 0, 8, -2, 320, 460, 720, 480, 300, 300, 300, 300
giV2   ftgen 0, 0, 8, -2, 800, 900, 1200, 1800, 2200, 2200, 2200, 2200`;
const T=`kt     line p4, p3, p4+p3\n`,O=`aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
export const I={
1:`instr 1                              ; a small singing machine. p9 which vowel, 0 to 4. p10 half-tones that it slides at the beginning
${T}ke     = min(1, kt*22)*min(1, max(0, (p8-kt)*14))
kvi    oscili .006*min(1, kt*3), 5.4+p9*.3, giSine
kf     = p7*2^(p10*exp(-kt*22)/12)*(1+kvi)
a0     vco2 .7, kf, 0
an     rand .05, 2
a0     = a0+an
i1     table p9, giV1
i2     table p9, giV2
ab     butterbp a0, i1, 90
ac     butterbp a0, i2, 130
ad     butterbp a0, 2900, 260
a1     = (ab*1.7+ac*1.1+ad*.7+a0*.05)*interp(ke)*1.25
${O}`,
2:`instr 2                              ; one granule: a short pure tone
${T}ke     = sin(3.14159*min(1, max(0, kt/p8)))
a1     oscili .5, p7, giSine
a1     = a1*interp(ke*ke)
${O}`,
3:`instr 3                              ; a string of the piano, struck. p9 how hard, 0 to 1
${T}ii     = .00035*(p7/260)
ih     = .8+1.9*(p7/500)^.6
krl    = min(1, max(0, (p8-kt)*9))
k1     = exp(-kt*ih)
a1     oscili .5*k1, p7, giSine
a2     oscili .34*exp(-kt*ih*1.4), p7*2*(1+ii*2), giSine
a3     oscili (.12+.22*p9)*exp(-kt*ih*1.9), p7*3*(1+ii*5), giSine
a4     oscili (.05+.2*p9)*exp(-kt*ih*2.4), min(15000, p7*4*(1+ii*8)), giSine
a5     oscili .2*p9*exp(-kt*ih*3), min(15000, p7*5*(1+ii*12)), giSine
a6     oscili .16*p9*p9*exp(-kt*ih*4), min(15000, p7*7*(1+ii*24)), giSine
an     rand .5*(.3+p9), 2
an     butterbp an, min(4000, 300+p7*2), 500
a1     = (a1+a2+a3+a4+a5+a6+an*exp(-kt*90))*interp(min(1, kt*700+.15)*krl)*.6
${O}`,
4:`instr 4                              ; you: a warm reed
${T}ke     = min(1, kt*40)*min(1, max(0, (p8-kt)*12))*(.55+.45*exp(-kt*2))
kvi    oscili .004*min(1, kt*2), 5, giSine
a1     vco2 .7, p7*(1+kvi), 10
a1     butterlp a1, 500+p7*1.6*(1+ke)
a1     = a1*interp(ke)
${O}`,
5:`instr 5                              ; the one who listens. p9 half-tones that he slides, p10 how rough, 0 to 1
${T}ke     = min(1, kt*30)*min(1, max(0, (p8-kt)*10))*(.5+.5*exp(-kt*2.5))
kf     = p7*2^(p9*kt/p8/12)
am     oscili kf*(.6+2.4*p10)*ke, kf*(p10 > .6 ? 1.41 : 1), giSine
a1     oscili .5, a(kf)+am, giSine
a2     oscili .25, kf*2, giSine
a1     = (a1+a2)*interp(ke)
${O}`,
6:`instr 6                              ; a small tongue of wood
${T}ke     = exp(-kt*(3.2+p7/300))*min(1, kt*900+.1)*min(1, max(0, (p8-kt)*20))
a1     oscili .6, p7, giSine
a2     oscili .3*exp(-kt*22), min(14000, p7*3.93), giSine
a3     oscili .12*exp(-kt*50), min(14000, p7*9.2), giSine
a1     = (a1+a2+a3)*interp(ke)
${O}`};
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)));
