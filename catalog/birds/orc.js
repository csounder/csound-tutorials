/* Birdsong and Csound: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 8192, 10, 1`;
const OUT=`gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin`,T=`kt     line p4, p3, p4+p3\n`,CV=`kx     = min(1, kt/p8)*4
kc     = (kx < 1 ? p9+(p10-p9)*kx : (kx < 2 ? p10+(p11-p10)*(kx-1) : (kx < 3 ? p11+(p12-p11)*(kx-2) : p12+(p13-p12)*(kx-3))))\n`;
export const I={
1:`instr 1                              ; one syllable. p9 to p13: the pitch in half-tones away from p7, at five places
; p14 trills in a second, p15 how wide (half-tones), p16 the second voice of the syrinx, so many half-tones away (0: silent), p17 roughness, p18 harmonics
${T}${CV}ktr    oscili p15, p14, giSine
kf     = min(15000, p7*2^((kc+ktr)/12))
a1     oscili .5, kf, giSine
a2     oscili .5*p18, min(16000, kf*2), giSine
a3     oscili .25*p18, min(17000, kf*3), giSine
arg    rand p17
arg    butterlp arg, 900
a1     = (a1+a2+a3)*(1+arg*3)
if p16 != 0 then
 ab    oscili .42, min(15000, kf*2^(p16/12)), giSine
 a1    = a1*.8+ab
endif
ke     = min(1, kt/min(.02, p8*.25))*min(1, max(0, (p8-kt)/min(.05, p8*.4)))
kam    = 1-min(.6, p14*.02)*(p15 > 0 ? .5+.5*oscili:k(1, p14, giSine, .25) : 0)
asig   = a1*interp(ke*ke*(3-2*ke)*kam)*.42
asig   tone asig, p19 > 0 ? p19 : 16000
aL     = asig
aR     = asig
${OUT}`,
2:`instr 2                              ; a piano that wants to be a bird: hard, short, and high
${T}ke     = exp(-kt*(2.2+p7*.0021))*min(1, max(0, (p8+.25-kt)*14))
a1     oscili 1, p7*1.0003, giSine
a2     oscili .5, p7*2.002, giSine
a3     oscili .3, p7*3.008, giSine
a4     oscili .16, p7*4.02, giSine
a5     oscili .1, p7*5.04, giSine
ab     rand exp(-kt*160)*.35
ab     butterbp ab, 1400, 1600
asig   = ((a1+a2*exp(-kt*2)+a3*exp(-kt*4)+a4*exp(-kt*6)+a5*exp(-kt*9))*interp(ke)*.3+ab*.4)*min(1, kt*900)
aL     = asig
aR     = asig
${OUT}`,
3:`instr 3                              ; a flute
${T}kvi    oscili limit(kt-.15, 0, 1)*.008, 5.2, giSine
kf     = p7*(1+kvi)
anz    rand .4
an2    butterbp anz, kf*1.5, kf
a1     oscili .5, kf, giSine
a2     oscili .16, kf*2, giSine
a3     oscili .05, kf*3, giSine
ke     = min(1, kt*28)*min(1, max(0, (p8+.08-kt)*16))
asig   = (a1+a2+a3+an2*(.12+.5*exp(-kt*40)))*interp(ke)*.5
aL     = asig
aR     = asig
${OUT}`,
4:`instr 4                              ; a xylophone
${T}a1     oscili exp(-kt*11), p7, giSine
a2     oscili exp(-kt*19)*.45, p7*3, giSine
a3     oscili exp(-kt*32)*.25, p7*6.1, giSine
asig   = (a1+a2+a3)*min(1, kt*2500)*.5
aL     = asig
aR     = asig
${OUT}`,
5:`instr 5                              ; the wood before sunrise: leaves, air, and a brook. p7 how bright, p9 the brook
${T}an1    pinker
an2    pinker
kg     = .55+.45*sin(kt*.31+sin(kt*.11)*2.3)
aL     butterbp an1, p7, p7*1.2
aR     butterbp an2, p7*1.13, p7*1.2
ab1    rand 1
kb     randi 1, 17, 2
kb2    randi 1, 23, 2
ab     butterbp ab1, 900+500*kb, 90
ab2    butterbp ab1, 1500+700*kb2, 110
ke     = min(1, kt/min(4, p8*.4))*min(1, max(0, (p8-kt)/min(4, p8*.4)))
aL     = (aL*kg*.5+ab*p9*.35)*interp(ke)
aR     = (aR*(1.2-kg)*.5+ab2*p9*.35)*interp(ke)
${OUT}`};
export const HANDS=`instr 20                                       ; a bird under your hand
kf     port chnget:k("bhz"), .008, chnget:i("bhz")
ka     port chnget:k("bam"), .012, 0
ktw    chnget "btw"
ktr    oscili ktw, port:k(chnget:k("btr"), .05), giSine
ks     chnget "bse"
kf     = limit(kf*2^(ktr/12), 60, 14000)
a1     oscili .5, kf, giSine
a2     oscili .09, kf*2, giSine
ab     oscili .4*(ks != 0 ? 1 : 0), kf*2^(ks/12), giSine
asig   = (a1+a2+ab)*interp(ka)*.5*linsegr:k(1, .1, 0)
gaL    = gaL+asig
gaR    = gaR+asig
endin`;
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)))+'\n'+HANDS;
