/* Who Cares If You Csound?: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz, p8 whole length. Dr.B & Dr.C, December 30, 2026 */
export const TAB=`giSine ftgen 0, 0, 8192, 10, 1
giSig  ftgen 0, 0, 1024, 19, .5, .5, 270, .5
; the vowels of a soprano: a e i o u, and for each one three formants (Hz, dB, width)
giVow  ftgen 0, 0, -45, -2, 800,0,80, 1150,-6,90, 2900,-32,120,  350,0,60, 2000,-20,100, 2800,-15,120,  270,0,60, 2140,-12,90, 2950,-26,100,  450,0,40, 800,-11,80, 2830,-22,100,  325,0,50, 700,-16,60, 2700,-35,170
opcode Vow, k, ki                                 ; reads one number of the vowels, and walks from one vowel to the next
 kv, icol xin
 k0    = limit(floor(kv), 0, 4)
 ka    tablekt k0*9+icol, giVow
 kb    tablekt min(k0+1, 4)*9+icol, giVow
       xout ka+(kb-ka)*(kv-k0)
endop
opcode Sing, a, kk                                ; a soprano: Hz, vowel
 kf, kv xin
 kf1   = max(kf, Vow(kv, 0))
 a1    fof ampdb(Vow(kv, 1)), kf, kf1, 0, Vow(kv, 2), .003, .02, .007, 40, giSine, giSig, 3600
 a2    fof ampdb(Vow(kv, 4)), kf, max(kf, Vow(kv, 3)), 0, Vow(kv, 5), .003, .02, .007, 40, giSine, giSig, 3600
 a3    fof ampdb(Vow(kv, 7)), kf, Vow(kv, 6), 0, Vow(kv, 8), .003, .02, .007, 40, giSine, giSig, 3600
       xout a1+a2+a3
endop`;
const OUT=`gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin`,T=`kt     line p4, p3, p4+p3\n`;
export const I={
1:`instr 1                              ; a tone of the wall of cabinets. p9 timbre: 0 dark, 1 triangle, 2 hollow, 3 bright, 4 noise with a pitch. p10 how: 0 struck, 1 even, 2 swelling
${T}ke     init 0
if p10 == 0 then
 ke    = exp(-4.5*kt/p8)
elseif p10 == 1 then
 ke    = .62
else
 ke    = (kt/p8)^2
endif
ke     = ke*min(1, kt*250)*min(1, max(0, (p8-kt)*60))
if p9 == 1 then
 asig  vco2 1, p7, 12
 asig  = asig*1.5
elseif p9 == 2 then
 asig  vco2 .7, p7, 10
elseif p9 == 4 then
 anz   rand 1
 asig  reson anz, p7, max(8, p7*.012), 2
 asig  = asig*.9
else
 asig  vco2 .8, p7
endif
asig   moogladder asig, limit((p9 == 3 ? 9 : 3.2)*p7*(.45+ke), 90, 13000), .12
asig   = asig*ke*.42*(280/max(140, p7))^.18
aL     = asig
aR     = asig
${OUT}`,
2:`instr 2                              ; the soprano, or one of her recordings. p9 from this vowel, p10 to this vowel, p11 slides in from (half-tones), p12 0 live, 1 from the tape
${T}kv     = p9+(p10-p9)*min(1, kt/p8)
kvib   oscili limit(kt-.18, 0, .5)*.022, 5.4, giSine
kf     = p7*2^(p11*exp(-kt*22)/12)*(1+kvib)
asig   Sing kf, kv
if p12 == 1 then                                 ; the tape: a little narrower, and with a shadow of itself
 asig  butterbp asig, 1900, 2600
 ad    vdelay3 asig, a(12+3*oscili:k(1, .7, giSine)), 60
 asig  = asig+ad*.7
endif
asig   = asig*.075*min(1, kt*28)*min(1, max(0, (p8-kt)*14))
aL     = asig
aR     = asig
${OUT}`,
3:`instr 3                              ; the nightingale. p9 which figure: 0 a call, 1 a trill, 2 a slide up
${T}ku     = kt/p8
if p9 == 0 then
 kf    = p7*(1+.35*exp(-kt*40)-.05*ku)
elseif p9 == 1 then
 kf    = p7*(1+.09*oscili:k(1, 17+9*ku, giSine))
else
 kf    = p7*(.8+.4*ku*ku)
endif
asig   foscili 1, limit(kf, 200, 9000), 1, 2, .25+.3*ku, giSine
aeol   = 1-(p9 == 1 ? .55 : .1)*(.5+.5*oscili:a(1, 17+9*ku, giSine))
asig   = asig*aeol*.2*min(1, kt*90)*min(1, max(0, (p8-kt)*30))
aL     = asig
aR     = asig
${OUT}`,
4:`instr 4                              ; the vibraphone
${T}a1     oscili exp(-kt*1.5), p7, giSine
a2     oscili .32*exp(-kt*4.5), p7*4, giSine
a3     oscili .1*exp(-kt*22), p7*10.1, giSine
atr    = .82+.18*oscili:a(1, 5.6, giSine)
asig   = (a1*atr+a2+a3)*.32*min(1, kt*600)*min(1, max(0, (p8-kt)*18))
aL     = asig
aR     = asig
${OUT}`,
5:`instr 5                              ; the double bass, plucked
${T}apl    pluck 1, p7, p7, 0, 1
alow   oscili .7, p7, giSine
asig   butterlp apl, 900+1600*exp(-kt*9)
asig   = (asig*.8+alow)*.5*exp(-kt*1.7)*min(1, kt*200)*min(1, max(0, (p8-kt)*22))
aL     = asig
aR     = asig
${OUT}`,
6:`instr 6                              ; the wind players. p9: 0 trumpet, 1 alto saxophone, 2 tenor saxophone, 3 trombone
${T}ke     = min(1, kt*(p9 == 0 || p9 == 3 ? 28 : 40))*(.72+.28*exp(-kt*5))*min(1, max(0, (p8-kt)*24))
kvib   oscili limit(kt-.25, 0, .4)*.016, 5.1, giSine
kf     = p7*(1+kvib-.02*exp(-kt*45))
if p9 == 0 || p9 == 3 then                       ; brass: the louder, the brighter
 asig  foscili 1, kf, 1, 1, (p9 == 0 ? 3.6 : 2.6)*ke, giSine
 asig  = dcblock2(asig)*.34
else                                             ; the saxophones: a reed, a tube, and some air
 ar    vco2 .5, kf, 2, .28
 anz   rand .05
 ar    = ar+anz
 a1    reson ar, (p9 == 1 ? 900 : 620), 420, 1
 a2    reson ar, (p9 == 1 ? 2300 : 1500), 800, 1
 asig  = ar*.24+a1*.45+a2*.3
endif
asig   = asig*ke
aL     = asig
aR     = asig
${OUT}`,
7:`instr 7                              ; the drums. p9: 0 ride cymbal, 1 hi-hat, 2 brush, 3 bass drum, 4 a stick on the edge
${T}anz   noise 1, 0
asig  init 0
if p9 == 0 then
 amt  = vco2(.3, 3170, 10)*vco2(.5, 5337, 10)+oscili(.16, 6120)+oscili(.12, 8211)
 asig = (butterhp(anz*.16+amt*.5, 5200))*(.75*exp(-kt*26)+.25*exp(-kt*4.2))*.8
elseif p9 == 1 then
 asig = butterhp(anz, 8200)*exp(-kt*52)*.4
elseif p9 == 2 then
 asig = butterbp(anz, 2900, 3000)*(exp(-kt*20)+.35*exp(-kt*7))*.5
elseif p9 == 3 then
 asig = oscili(exp(-kt*13), 50+70*exp(-kt*40))*.45
else
 asig = (butterbp(anz, 2100, 500)*1.4+oscili(.5, 1720))*exp(-kt*75)*.6
endif
asig  = asig*min(1, kt*900)
aL    = asig
aR    = asig
${OUT}`,
8:`instr 8                              ; the piano
${T}idec   = .55*(p7/220)^.55
kix    = 2.1*exp(-kt*6)*(330/max(200, p7))^.4
a1     foscili exp(-kt*idec*2.2), p7, 1, 1, kix*.8, giSine
a2     foscili .4*exp(-kt*idec*4), p7*1.0012, 1, 3, kix*.5, giSine
akn    rand exp(-kt*110)*.12
akn    butterbp akn, 1300, 1500
asig   = (a1+a2+akn)*.27*min(1, kt*700)*min(1, max(0, (p8-kt)*14))
aL     = asig
aR     = asig
${OUT}`,
9:`instr 9                              ; the soprano under your finger. Channels: hz, vow, amp
kf     port chnget:k("hz"), .035, chnget:i("hz")
kv     port chnget:k("vow"), .05, chnget:i("vow")
ka     port chnget:k("amp"), .04, 0
kvib   oscili .011*ka, 5.4, giSine
asig   Sing kf*(1+kvib), kv
asig   = asig*.075*ka*linsegr:k(1, .1, 0)
aL     = asig
aR     = asig
${OUT}`,
10:`instr 10                             ; the tick of the clock
${T}asig   oscili exp(-kt*90), p7, giSine
asig   = asig*.12
aL     = asig
aR     = asig
${OUT}`};
export const prune=used=>TAB+'\n\n'+Object.keys(I).map(Number).filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=()=>prune(new Set(Object.keys(I).map(Number)));
