/* Csound Cycles: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length, p9 extra. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 16384, 10, 1
giKey  ftgen 0, 0, 16384, 10, 1, .35, .12, .2, .05, .08, .02, .04`;
const T=`kt     line p4, p3, p4+p3\n`,O=`gaL    = gaL+a1*sqrt(1-p6)*1.41*p5
gaR    = gaR+a1*sqrt(p6)*1.41*p5
endin`;
export const I={
1:`instr 1                              ; a big drum. p9 is the speed: 2 is an octave higher
${T}kf     = (48+170*exp(-kt*48*p9))*p9
a1     oscili exp(-kt*9*p9)*min(1, kt*900+.2)*min(1, max(0, (p8-kt)*90)), kf, giSine
a1     = tanh(a1*1.7)*.8
${O}`,
2:`instr 2                              ; a snare drum
${T}kg     = min(1, max(0, (p8-kt)*90))
an     rand .6, 2
an     butterhp an, min(9000, 1400*p9)
an     butterlp an, min(15000, 9500*p9)
a2     oscili .42*exp(-kt*26), 188*p9, giSine
a3     oscili .2*exp(-kt*34), 331*p9, giSine
a1     = (an*exp(-kt*17)+a2+a3)*interp(kg)
${O}`,
3:`instr 3                              ; a hi-hat. p7 is how long it rings: 1 closed, 6 open
${T}kg     = min(1, max(0, (p8-kt)*120))
an     rand .5, 2
a2     vco2 .16, 411*p9, 10
a3     vco2 .16, 557*p9, 10
a4     vco2 .16, 823*p9, 10
a1     butterhp an*.7+a2+a3+a4, min(12000, 7200*p9)
a1     = a1*exp(-kt*62/p7)*interp(kg)*.9
${O}`,
4:`instr 4                              ; a rim, or a tom, or a small block of wood, by the pitch p7
${T}kg     = min(1, max(0, (p8-kt)*90))
kf     = p7*p9*(1+.35*exp(-kt*50))
a1     oscili .7*exp(-kt*(6+p7*.03)), kf, giSine
a2     oscili .25*exp(-kt*(16+p7*.05)), kf*2.42, giSine
a1     = (a1+a2)*interp(kg)*min(1, kt*2000+.1)
${O}`,
5:`instr 5                              ; a plucked tone
${T}ke     = min(1, kt*400)*min(1, max(0, (p8-kt)*12))
a1     vco2 .5, p7, 0
a2     vco2 .35, p7*1.004, 10
a1     butterlp a1+a2, min(12000, p7*1.2+(500+4200*p9)*exp(-kt*9))
a1     = a1*interp(ke)*exp(-kt*2.6)
${O}`,
6:`instr 6                              ; a bass
${T}ke     = min(1, kt*250)*min(1, max(0, (p8-kt)*20))
a1     vco2 .6, p7, 0
a2     oscili .5, p7, giSine
a1     butterlp a1, min(8000, 160+p7*2+900*p9*exp(-kt*7))
a1     = tanh((a1+a2)*1.2)*interp(ke)*.75
${O}`,
7:`instr 7                              ; a soft key
${T}ke     = min(1, kt*90)*min(1, max(0, (p8-kt)*5))*(.35+.65*exp(-kt*1.8))
km     = 1.6*exp(-kt*3)*p9
a2     oscili km*p7, p7*2, giSine
a1     oscili .5, p7+a2, giKey
a1     = a1*interp(ke)
${O}`,
8:`instr 8                              ; one tone of the ring, as it walks past a loudspeaker
${T}ku     = min(1, kt/p8)
ke     = sin(3.14159*ku)
ke     = ke*ke
kd     randi .0012, .7, rnd(1)
a1     vco2 .4, p7*(1+kd), 0
a2     vco2 .4, p7*(1-kd)*1.0006, 0
a1     butterlp a1+a2, min(9000, p7*1.5+p7*5*ke*p9+80)
a1     = a1*interp(ke)
${O}`};
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)));
