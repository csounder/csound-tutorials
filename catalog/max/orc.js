/* Csound to the Max: the instruments. p4 = seconds that are already over, p5 loudness, p6 left and right, p7 Hz. Dr.B & Dr.C, December 30, 2026 */
const OUT=`aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
export const I={
1:`instr 1                              ; the table look-up oscillator. p8 whole length, p9 the table, p10 0 = take the nearest number, 1 = draw a line between two, 2 = a curve
kt     line p4, p3, p4+p3
kenv   = limit(kt/.02, 0, 1)*limit((p8-kt)/(p8*.3+.02), 0, 1)*(.55+.45*exp(-3*kt))
awhere phasor p7                     ; the pointer. It runs around, p7 times in a second
if p10 == 0 then
 asig  table awhere, p9, 1           ; what stands there?
elseif p10 == 1 then
 asig  tablei awhere, p9, 1
else
 asig  table3 awhere, p9, 1
endif
asig   = asig*interp(kenv)*p5*linsegr:a(1, .02, 0)
${OUT}`,
2:`opcode Tie, 0, iii                   ; who is tied to whom? A 1 in the matrix is a spring
in1, in2, ifn xin
       tablew 1, in1*64+in2, ifn
       tablew 1, in2*64+in1, ifn
endop
opcode Net, i, i                      ; 0 a string, 1 a ring, 2 a cloth, 3 a tube: 64 masses each
inet   xin
ifn    ftgentmp 0, 0, 4096, -2, 0
ifn    ftgen 0, 0, 4096, -2, 0
im     = 0
while im < 64 do
 irow  = int(im/8)
 icol  = im%8
 if inet < 2 && im < 63 then
       Tie im, im+1, ifn
 endif
 if inet > 1 && icol < 7 then
       Tie im, im+1, ifn
 endif
 if inet > 1 && irow < 7 then
       Tie im, im+8, ifn
 endif
 if inet == 3 && icol == 7 then
       Tie im, im-7, ifn
 endif
 im    = im+1
od
if inet == 1 then
       Tie 63, 0, ifn
endif
       xout ifn
endop
giNet0 Net 0
giNet1 Net 1
giNet2 Net 2
giNet3 Net 3
giOne  ftgen 0, 0, 64, -7, 1, 64, 1   ; every mass is the same
giNull ftgen 0, 0, 64, -2, 0
giId   init 10

instr 2                              ; scanned synthesis. p8 whole length, p9 the net, p10 the path, p11 springs, p12 how fast it gets tired, p13 the first shape, p14 strokes in a second
kt     line p4, p3, p4+p3
giId   = giId+1
iid    = giId
inet   = (p9 == 0 ? giNet0 : (p9 == 1 ? giNet1 : (p9 == 2 ? giNet2 : giNet3)))
kstif  = .004*60^p11
kdamp  = -.0004*150^p12
kpush  = 0
if p14 > 0 then                      ; a hand that comes back
 kpush = .05*max(0, sin(6.2832*p14*kt))^8
endif
kwhere = .5+.35*sin(kt*1.7)
ain    init 0
       scanu p13, .01, giNull, giOne, inet, giOne, giOne, 2.2, kstif, .012, kdamp, .2, .8, kwhere, kpush, ain, 0, iid
asig   scans 1, p7*(1+poscil:k(.002, 4.7)), p10, iid
asig   = dcblock2(asig)
asig   = butterlp(asig, 9000)
asig   = tanh(asig*7)*interp(limit(kt/.015, 0, 1)*limit((p8-kt)/(p8*.35+.05), 0, 1)^1.4)*p5*linsegr:a(1, .03, 0)
${OUT}`,
3:`instr 3                              ; one phasor filter. p8 whole length, p9 how long it rings, p10 what excites it, p11 Hz at the end, p12 how often
kt     line p4, p3, p4+p3
itau   = p9/6.91                     ; -60 dB after p9 seconds
kgl    = limit((kt/p8-.3)/.45, 0, 1) ; in the middle, the filter may wander to another pitch
kgl    = kgl*kgl*(3-2*kgl)
afr    = interp(p7*(p11/p7)^kgl)
if p10 == 0 then                     ; one stroke
 aex   mpulse (p4 < .05 ? 1 : exp(-p4/itau)), 0
elseif p10 == 1 then                 ; a stroke again and again
 aex   mpulse .8, 1/p12
elseif p10 == 2 then                 ; rain
 aex   dust2 1, p12
else                                 ; breath
 aex   rand 2.3/sqrt(itau*sr), 2, 1
 aex   = aex*interp(.55+.45*sin(kt*6.2832*p12/8+p7*.01))
endif
asig   mvmfilter aex, afr, a(itau)
asig   = asig*interp(limit((p8-kt)/(p8*.2+.02), 0, 1))*interp(p10 == 0 ? 1 : limit(kt/.4, 0, 1))*p5*linsegr:a(1, .05, 0)
${OUT}`,
4:`opcode Wood, a, aiiip                ; one resonance of the body, and then the next
ain, ifn, inum, isharp, ix xin
ihz    tab_i (ix-1)*3, ifn
idec   tab_i (ix-1)*3+1, ifn
iamp   tab_i (ix-1)*3+2, ifn
iq     = idec*2^isharp
a1     mvmfilter ain, ihz, iq
a1     = a1*iamp/(iq*sr*.5)*(ix%2 == 0 ? -1 : 1)*2^(isharp*.6)
if ix < inum then
 a2    Wood ain, ifn, inum, isharp, ix+1
 a1    = a1+a2
endif
       xout a1
endop
instr 4                              ; the electronic violin. p8 whole length, p9 the melody, p10 how many tones, p11 the body, p12 its resonances, p13 how sharp they are, p14 the singer in it, p15 vibrato, p16 how much wood
kt     line p4, p3, p4+p3
kn     init 0
kn     = 0
while kn < p10-1 && kt >= tab:k(kn*2+2, p9) do
 kn    = kn+1
od
kbeg   = tab:k(kn*2, p9)
knote  = tab:k(kn*2+1, p9)
kst    = kt-kbeg
kmi    = portk(knote, .022, tab_i(1, p9))
kvib   = p15*limit((kst-.12)*2.6, 0, 1)*sin(phasor:k(5.6+jitter:k(.35, 1, 3))*6.2832)*.32
khz    = p7*semitone(kmi+kvib+jitter:k(.05, 2, 6))
kbow   = limit(kst/.07, .25, 1)*(.82+.18*sin(limit(kst, 0, 3)*1.05))*limit((p8-kt)/.16, 0, 1)
kbow   = portk(kbow, .012)
abow   vco2 .5, khz                  ; what the bow does to the string: a sawtooth
abow   = abow*interp(kbow)+rand:a(.012+.05*exp(-kst*22))*interp(kbow)
abow   butterhp abow, 150
aold   Wood abow, p11, p12, p13
asing  butterbp abow, 2900, 900      ; the singing formant
asig   = abow*(1-p16)*.25+aold*p16+asing*p14*1.5
asig   = butterlp(asig, 9500)*4.2*p5*linsegr:a(1, .05, 0)
adel   delay asig, .011
aL, aR pan2 asig, p6
gaL    = gaL+aL*.8+adel*.2
gaR    = gaR+aR*.8-adel*.12
endin`,
5:`instr 5                              ; strings that wait for the conductor. p8 whole length
kt     line p4, p3, p4+p3
kenv   = sin(1.5708*limit(kt/.09, 0, 1))^2*limit((p8-kt)/.14, 0, 1)
a1     vco2 .5, p7*(1+poscil:k(.003, 5.2))
a2     vco2 .5, p7*1.0036
asig   butterlp a1+a2, 500+p7*1.5+3200*p5
asig   = asig*interp(kenv)*p5*linsegr:a(1, .12, 0)*.62
${OUT}`,
6:`instr 6                              ; a harp. p8 whole length
idur   = max(p8, 1.2)
kdec   = expseg:k(1, 1.1+500/p7, .02, 1, .002)
asig   poscil interp(kdec), p7
asig   = asig+poscil:a(interp(kdec^1.5)*.5*(p5+.4), p7*2.001)+poscil:a(interp(kdec^2)*.38*(p5+.3), p7*3.003)+poscil:a(interp(kdec^3)*.3*p5, p7*4.01)
asig   = asig*linsegr:a(0, .003, 1, .25, 0)*p5
${OUT}`,
7:`instr 7                              ; a flute. p8 whole length
kt     line p4, p3, p4+p3
kenv   = limit(kt/.07, 0, 1)*limit((p8-kt)/.1, 0, 1)*(.85+.15*sin(kt*2))
khz    = p7*(1+poscil:k(.0045, 5.1)*limit(kt*2, 0, 1))
asig   poscil 1, khz
asig   = asig+poscil:a(.22+.25*p5, khz*2)+poscil:a(.06+.12*p5, khz*3)+butterbp(rand:a(.5), p7*2, p7)*.35
asig   = asig*interp(kenv)*p5*linsegr:a(1, .08, 0)*.8
${OUT}`,
8:`instr 8                              ; a kettle drum. p8 whole length
kdec   = expseg:k(1, .5, .15, 1.2, .002)
asig   poscil interp(kdec), p7*(1+.06*expseg:k(1, .06, .001, 1, .001))
asig   = asig+poscil:a(interp(kdec^1.6)*.6, p7*1.504)+poscil:a(interp(kdec^2)*.4, p7*1.98)+tone(rand:a(expseg:a(1, .05, .001, 1, .001)), 900)*.8
asig   = asig*p5*linsegr:a(1, .3, 0)
${OUT}`,
9:`giVow  ftgen 0, 0, -30, -2, 730, 1090, 2440, 2900, 3500,  530, 1840, 2480, 2900, 3500,  300, 2250, 2950, 3300, 3700,  520, 900, 2400, 2800, 3400,  330, 870, 2240, 2700, 3300,  520, 1300, 2400, 2850, 3400
instr 9                              ; a computer that sings. p8 whole length, p9 the vowel: a e i o u and the one in "the"
kt     line p4, p3, p4+p3
kenv   = limit(kt/.06, 0, 1)*limit((p8-kt)/.07, 0, 1)
kvib   = 1+poscil:k(.012, 5.3)*limit((kt-.25)*2, 0, 1)
ab     vco2 .5, p7*kvib
ab     = ab+rand:a(.015)
iv     = int(p9)*5
a1     reson ab, tab_i(iv, giVow), 80, 1
a2     reson ab, tab_i(iv+1, giVow), 100, 1
a3     reson ab, tab_i(iv+2, giVow), 130, 1
a4     reson ab, tab_i(iv+3, giVow), 180, 1
a5     reson ab, tab_i(iv+4, giVow), 250, 1
asig   = (a1+a2*.55+a3*.35+a4*.35+a5*.18)*3*interp(kenv)*p5*linsegr:a(1, .06, 0)
${OUT}`,
10:`instr 10                             ; Dr. B's FM from his Radio Sonata (fmPan, 2011). p8 whole length
kenv   linsegr 0, .01, p5, 2, p5*.5, 1, p5*.2, .25, 0
kindx  expon 19, 2, 1                ; the index falls from 19 to 1 in two seconds: bright at first, and then round
kindx  = min(kindx+6*p5, 15000/p7)   ; but never higher than a computer can sing
asig   foscili kenv, p7, 1, .5, kindx
asig   = asig*.9
${OUT}`,
11:`giArp  ftgen 0, 0, 8192, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7
instr 11                             ; the arpeggio by Jean-Claude Risset, as Dr. B used it in the Radio Sonata. Nine nearly equal tones. p8 whole length
kenv   linsegr 0, .01, 1, .06, 0
asig   = poscil(1, p7, giArp)
ii     = 1
while ii <= 4 do
 asig  = asig+poscil(1, p7+ii*.03, giArp)+poscil(1, p7-ii*.03, giArp)
 ii    = ii+1
od
asig   = asig*kenv*p5*.085
${OUT}`};
I[2]=I[2].replace('ifn    ftgentmp 0, 0, 4096, -2, 0\n','').replace(/in1, in2, ifn xin/,'ia, ic, ifn xin').replace('1, in1*64+in2, ifn','1, ia*64+ic, ifn').replace('1, in2*64+in1, ifn','1, ic*64+ia, ifn');
export const ORC=Object.values(I).join('\n\n');
export const prune=u=>Object.entries(I).filter(([k])=>u.has(+k)).map(([,v])=>v).join('\n\n');

/* the left stick: where it is, there is the orchestra. live: from the page; otherwise from the score */
export const LEFT=live=>`instr 89                             ; the left stick. It takes the whole orchestra in its hand: left and right is the place, high and low is the loudness
${live?`kx     port limit(chnget:k("lx"), 0, 1), .05, .5
ky     port limit(chnget:k("ly"), 0, 1), .05, .7
kon    port chnget:k("lon"), .05, 0
kroom  = gkRoom`:`kx     port gkLx, .03, .5
ky     port gkLy, .03, .7
kon    = 1
kroom  = i(gkRoom)`}
amid   = (gaL+gaR)*.5
aside  = (gaL-gaR)*.5*(1-.8*abs(2*kx-1))     ; at the side, the orchestra stands closer together
aL     = amid*cos(kx*1.5708)*1.414+aside
aR     = amid*sin(kx*1.5708)*1.414-aside
aL     tone aL, 1500+13500*ky*ky             ; who plays softly and far away, sounds darker
aR     tone aR, 1500+13500*ky*ky
kloud  = .07+1.4*ky^1.7
gaL    = gaL*(1-kon)+aL*kloud*kon
gaR    = gaR*(1-kon)+aR*kloud*kon
gkRoom = kroom*(1+kon*2*(1-ky))              ; and there is more hall around it
endin`;
