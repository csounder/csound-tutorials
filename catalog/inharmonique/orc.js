/* Csound Inharmonique: the seven instruments. p4 = seconds that are already over, p5 loudness, p6 left and right, p7 Hz. Dr.B & Dr.C, December 30, 2026 */
export const ORC=`giSin  ftgen 0, 0, 16384, 10, 1
giArp  ftgen 0, 0, 16384, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7

instr 1                              ; one partial. p8 its whole length, p9 how long it swells, p10 1 = it is held
kt     line p4, p3, p4+p3
iat    = max(p9, .003)
if kt < iat then
 kenv  = sin(1.5708*kt/iat)^2
elseif p10 == 1 then
 kenv  = (kt < p8*.7 ? 1 : cos(1.5708*limit((kt-p8*.7)/(p8*.3), 0, 1))^2)
else
 kenv  = exp(-6.5*(kt-iat)/max(p8-iat, .01))
endif
asig   poscil interp(kenv)*p5*linsegr:a(1, .01, 0), p7, giSin
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                              ; a sine wave, bent by a curve. p9 1 = louder is brighter, p10 the shape, p11 the curve
kt     line p4, p3, p4+p3
kfade  = limit((p8-kt)/.12, 0, 1)
if p10 == 0 then                     ; a tone
 kenv  = limit(kt/.06, 0, 1)*(.72+.28*exp(-kt*5))*kfade
elseif p10 == 1 then                 ; it grows
 kenv  = limit(kt/.05, 0, 1)*(.08+.92*limit(kt/(p8*.85), 0, 1)^1.7)*kfade
elseif p10 == 2 then                 ; strong, then soft, then it grows
 kenv  = limit(kt/.03, 0, 1)*(exp(-kt*9)*.8+.12+.88*limit((kt-p8*.2)/(p8*.65), 0, 1)^2)*kfade
else                                 ; it grows, and dies away
 kenv  = abs(sin(3.1416*limit(kt/p8, 0, 1)))^1.4
endif
kenv   = max(kenv, 0)
kvib   = 1+(poscil:k(.0035, 5.1)+jitter:k(.003, 2, 7))*limit((kt-.25)*2, 0, 1)
kpush  = (p9 == 1 ? kenv : 1)        ; how far the sine wave reaches into the curve
aosc   poscil interp(kpush)*.4999, p7*kvib, giSin
abent  tablei aosc, p11, 1, .5
imid   tablei .5, p11, 1             ; the middle of the curve, so that nothing thumps
abent  butterhp abent-imid, p7*.4
asig   = butterhp(abent, p7*.4)*interp(p9 == 1 ? kenv^.35 : kenv)*p5*linsegr:a(1, .02, 0)
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

opcode Nine, a, iiip                 ; nine times the same wave, each one a tiny bit apart
ihz, idet, icut, ix xin
ifq    = ihz+(ix-5)*idet
a1     poscil 1, ifq, giArp, frac(frac(icut*ifq)+1)
if ix < 9 then
 a2    Nine ihz, idet, icut, ix+1
 a1    = a1+a2
endif
       xout a1
endop
instr 3                              ; the harmonics open like a fan. p8 its whole length, p9 the distance in Hz
kt     line p4, p3, p4+p3
kenv   = limit(kt/.04, 0, 1)*limit((p8-kt)/(p8*.35), 0, 1)^1.5
asig   = Nine(p7, p9, p4)*interp(kenv)*p5*linsegr:a(1, .02, 0)
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

opcode Stair, a, kiiiio              ; ten sine waves climb over a hill. p8 octaves in a minute, p9 the step between them, p10 how the hill moves
kt, ihz, ispeed, istep, ihill, ix xin
ispan  = 10*log2(istep)              ; octaves from the first to the last
irate  = ispeed/60/ispan
kpos   = frac(frac(ix/10+kt*irate)+1)
koct   = (kpos-.5)*ispan
khz    = ihz*2^koct
kamp   = exp(-1*((koct-ihill/60*kt)^2)/1.7)
kamp   = (khz > 17000 || khz < 18 ? 0 : kamp)
a1     poscil interp(kamp), khz, giSin
if ix < 9 then
 a2    Stair kt, ihz, ispeed, istep, ihill, ix+1
 a1    = a1+a2
endif
       xout a1
endop
instr 4                              ; stairs without an end. p11 its whole length
kt     line p4, p3, p4+p3
kenv   = sin(1.5708*limit(kt/min(3, p11*.25), 0, 1))^2*sin(1.5708*limit((p11-kt)/min(4, p11*.3), 0, 1))^2
asig   = Stair(kt, p7, p8, p9, p10)*interp(kenv)*p5*linsegr:a(1, .02, 0)
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 5                              ; one beat of the rhythm. p8 how much noise
aenv   expseg 1, .09+30/p7, .001, 1, .001
asig   poscil aenv, p7*(1+1.2*expseg:k(1, .02, .001, 1, .001)), giSin
ans    butterbp rand:a(expseg:a(1, .05, .001, 1, .001)), p7*7, p7*5
asig   = (asig*(1-p8*.6)+ans*p8*2.4)*p5
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 6                              ; the sea learns a scale. p8 whole length, p9 waves in a minute, p10 how much scale, p11 to p15 its tones
kt     line p4, p3, p4+p3
kwave  = (.5-.5*cos(6.2832*frac(kt*p9/60)))^2*(.75+.25*sin(kt*.21+1))+.06
kenv   = abs(sin(3.1416*limit(kt/p8, 0, 1)))^.6*kwave
asea   = pinker()
adry   = butterlp(asea, 300+5200*kwave)*.8
awet   = 0
iz     = 11
while iz <= 15 do
 iz    += 1
od
a1     reson asea, p11, p11*.006, 2
a2     reson asea, p12, p12*.006, 2
a3     reson asea, p13, p13*.006, 2
a4     reson asea, p14, p14*.006, 2
a5     reson asea, p15, p15*.006, 2
awet   = (a1+a2+a3+a4+a5)*.16
asig   = 1.9*(adry*cos(p10*1.5708)+awet*sin(p10*1.5708))*interp(kenv)*p5*linsegr:a(1, .02, 0)
adel   delay asig, .017
aL, aR pan2 asig, p6
gaL    = gaL+aL*.7+adel*.3
gaR    = gaR+aR
endin

instr 7                              ; a piano string: the louder, the brighter. p8 its whole length
kt     line p4, p3, p4+p3
idec   = min(p8, 1.2+900/p7)
kdec   = exp(-5*kt/(idec+.6))
asig   poscil interp(kdec), p7, giSin
asig   = asig+poscil:a(interp(kdec^1.3)*(.25+.55*p5), p7*2.002, giSin)+poscil:a(interp(kdec^1.6)*(.1+.6*p5), p7*3.006, giSin)+poscil:a(interp(kdec^2)*.6*p5, p7*4.015, giSin)+poscil:a(interp(kdec^2.4)*.55*p5^1.5, (p7 < 3000 ? p7*5.03 : 20), giSin)+poscil:a(interp(kdec^2.9)*.45*p5^2, (p7 < 2400 ? p7*6.06 : 20), giSin)
ahm    = tone(rand:a(expseg:a(1, .03, .001, 1, .001)), 900+3000*p5)
asig   = (asig+ahm*.6)*p5*linsegr:a(1, .15, 0)*interp(limit((p8-kt)/.12, 0, 1))
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin`.replace(/awet   = 0\niz     = 11\nwhile[\s\S]*?\nod\n/,'');
