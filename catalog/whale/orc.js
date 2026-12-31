/* Csound Whale: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 31, 2026 */
export const TAB=`giSine ftgen 0, 0, 8192, 10, 1
giCos  ftgen 0, 0, 8192, 11, 1
; the large throat: a buzz with many harmonics, three resonances, and a roughness that comes from every second vibration
opcode Throat, a, kkkk
 kf, krough, kpul, kbr xin
 kja   randi .012+krough*.05, 7, 2
 kf    = limit(kf*(1+kja), 18, 12000)
 kmul  = limit(.42+kbr*.3-kf/9000, .12, .8)
 a1    gbuzz .5, kf, int(limit(9000/kf, 1, 40)), 1, kmul, giCos
 asub  oscili krough*.75, kf*.5, giSine
 as3   oscili krough*.4, kf*.3333, giSine
 a1    = a1*(1+asub+as3)
 anz   rand .5
 anz   butterbp anz, limit(kf*2.2, 40, 14000), limit(kf*1.6, 40, 9000)
 a1    = a1+anz*(.05+krough*.45)
 ; pulses: slow ones are knocks, fast ones are a growl
 apu   gbuzz 1, max(.5, kpul), 6, 0, .75, giCos
 kpon  = limit(kpul/2, 0, 1)
 a1    = a1*(1-kpon+kpon*limit(apu*.45, 0, 1.4))
 ab1   butterbp a1, limit(kf*1.05, 60, 12500), limit(60+kf*.5, 60, 6000)
 ab2   butterbp a1, 420, 260
 ab3   butterbp a1, 1250, 700
 ab4   butterbp a1, 2900, 1500
       xout (ab1*1.1+ab2*.75+ab3*.55+ab4*.3)
endop`;
const OUT=`gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin`,T=`kt     line p4, p3, p4+p3\n`;
export const I={
1:`instr 1                              ; one call. p9 to p13: the pitch, in half-tones away from p7, at the beginning, at a quarter, in the middle, at three quarters, at the end
; p14 roughness, p15 and p16 pulses in a second at the beginning and at the end, p17 what the water lets through (Hz)
${T}kx     = min(1, kt/p8)*4
kc     = (kx < 1 ? p9+(p10-p9)*kx : (kx < 2 ? p10+(p11-p10)*(kx-1) : (kx < 3 ? p11+(p12-p11)*(kx-2) : p12+(p13-p12)*(kx-3))))
kc     portk kc, p8*.035, p9
kf     = p7*2^(kc/12)
kpul   = p15*(max(.01, p16)/max(.01, p15))^(kx/4)
a1     Throat kf, p14, p15 > 0 ? kpul : 0, .3
ke     = min(1, kt/min(.12, p8*.25))*min(1, max(0, (p8-kt)/min(.45, p8*.4)))
asig   = a1*interp(ke*ke*(3-2*ke))*1.05
asig   tone asig, p17
aL     = asig
aR     = asig
${OUT}`,
2:`instr 2                              ; glass under water: a few pure tones, and the water bends them. p9 how long it rings
${T}kw     oscili .004, .23+rnd(.2), giSine, rnd(1)
kf     = p7*(1+kw)
a1     oscili exp(-kt/p9), kf, giSine
a2     oscili exp(-kt/p9*1.7)*.35, kf*2.003, giSine
a3     oscili exp(-kt/p9*3.1)*.22, kf*3.76, giSine
asig   = (a1+a2+a3)*min(1, kt*90)*min(1, max(0, (p8-kt)*2))*.32
aL     = asig
aR     = asig
${OUT}`,
3:`instr 3                              ; the cry of a gull on a string: the hand glides, and the harmonics break again and again
${T}kx     = kt/p8
kn     = 9-kx*6.4                    ; it falls through the harmonics of one string
kst    = p7*(1+kx*.5)
ks     = kst*(kn-int(kn/2.2)*.9)
ks     portk ks, .02, p7*9
a1     vco2 .3, ks, 0
a1     butterlp a1, ks*2.4
anz    rand .05
anz    butterbp anz, ks*2, ks
ktr    oscili .25, 6.3, giSine
ke     = min(1, kt*4)*min(1, max(0, (p8-kt)*3))
asig   = (a1+anz)*interp(ke*(.75+ktr))*.5
aL     = asig
aR     = asig
${OUT}`,
4:`instr 4                              ; a flute, and the player sings into it. p9 how much of the voice
${T}kvi    oscili limit(kt-.3, 0, 1)*.007, 4.7, giSine
kf     = p7*(1+kvi)
anz    rand .3
af     butterbp anz, kf, kf*.12
a1     oscili .5, kf, giSine
a2     oscili .12, kf*2, giSine
av     gbuzz .5, kf*.5*(1+.004*randi:k(1, 5, 2)), 12, 1, .7, giCos
av     butterbp av, 640, 380
ke     = min(1, kt*7)*min(1, max(0, (p8-kt)*4))
asig   = (a1+a2+af)*(1-p9*.4)+(a1+a2)*av*3*p9+av*p9*.8
asig   = asig*interp(ke)*.42
aL     = asig
aR     = asig
${OUT}`,
5:`instr 5                              ; the sea. p7 how bright, p9 how high the waves are
${T}an1    pinker
an2    pinker
kw1    = .5+.5*sin(kt*.71+sin(kt*.13)*2)
kw2    = .5+.5*sin(kt*.57+1.9+sin(kt*.17)*2)
aL     butterlp an1, p7*(.4+kw1)
aR     butterlp an2, p7*(.4+kw2)
ke     = min(1, kt/min(3, p8*.4))*min(1, max(0, (p8-kt)/min(3, p8*.4)))
aL     = aL*interp(ke*(1-p9+p9*kw1))*.7
aR     = aR*interp(ke*(1-p9+p9*kw2))*.7
${OUT}`,
6:`instr 6                              ; one bubble: small ones are high, and each one climbs a little while it dies
${T}kf     = p7*(1+kt*3.2)
asig   oscili exp(-kt*p7*.022)*min(1, kt*900), kf, giSine
asig   = asig*.4
aL     = asig
aR     = asig
${OUT}`};
export const HANDS=`instr 20                                       ; the whale under your hand
kf     port chnget:k("whz"), .05, chnget:i("whz")
kro    port chnget:k("wro"), .06
kpu    port chnget:k("wpu"), .05
ka     port chnget:k("wam"), .07, 0
a1     Throat kf, kro, kpu, .3
a1     tone a1, port:k(chnget:k("wlp"), .2, 9000)
a1     = a1*interp(ka)*1.05*linsegr:k(1, .3, 0)
gaL    = gaL+a1
gaR    = gaR+a1
endin`;
export const prune=used=>{const s=Object.keys(I).map(Number).filter(i=>used.has(i));return TAB+'\n\n'+s.map(i=>I[i]).join('\n\n')};
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)))+'\n'+HANDS;
