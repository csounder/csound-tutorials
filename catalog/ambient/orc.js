/* Ambient Csound: the instruments. p4 seconds that are already over, p5 loudness, p6 left and right, p7 Hz. Dr.B & Dr.C, December 30, 2026 */
const OUT=`aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
export const TAB=`giSine ftgen 0, 0, 8192, 10, 1
giFelt ftgen 0, 0, 8192, 10, 1, .42, .16, .09, .03, .02       ; a string under felt
giWire ftgen 0, 0, 8192, 10, .5, .5, .45, .3, .28, .2, .12, .1, .06, .05
giCol1 ftgen 501, 0, 8192, 10, 1, .22, .07, .02                                       ; five colors, from dark to light: a flute in the distance
giCol2 ftgen 502, 0, 8192, 10, 1, .05, .42, .03, .22, .02, .1, .01, .05              ; a clarinet
giCol3 ftgen 503, 0, 8192, 10, 1, .6, .42, .3, .2, .14, .1, .07, .05, .035            ; strings
giCol4 ftgen 504, 0, 8192, 10, .8, .5, .3, .5, .42, .3, .12, .06, .05, .06, .04        ; voices: ah
giCol5 ftgen 505, 0, 8192, 10, .8, .1, .3, .02, .05, .26, .02, .02, .16, .01, .02, .1  ; glass
giReed ftgen 0, 0, 8192, 10, 1, .3, .33, .12, .1, .05, .05`;
export const I={
1:`instr 1                              ; a piano that stands far away. p8 0 felt, 1 electric, 2 the tape at half speed, p9 how hard it is struck
ihalf  = (p8 == 2 ? 2 : 1)
isoft  = limit(p9, .02, 1)
idec   = limit(ihalf*7*(262/p7)^.45, 1.2, 30)
kt     line p4, p3, p4+p3
kenv   = exp(-kt*3/idec)
aenv   = interp(kenv)*linseg:a(0, (p4 > .01 ? .02 : .004*ihalf+.012*(1-isoft)), 1, 1, 1)*linsegr:a(1, .9, 0)
kbr    = isoft*exp(-kt*9/idec)                    ; the bright part dies away first
irnd   = frac(p7*7.31)
if p8 == 1 then
 a1    foscili 1, p7, 1, 1, kbr*1.5+.12, giSine
 a2    poscil kbr*.16, p7*7.01, giSine
 a3    poscil .5, p7*1.0011, giSine, irnd
 asig  = (a1*.62+a2+a3*.4)*(1+.10*poscil:k(1, 3.1))
else
 a1    poscil .55, p7, giFelt
 a2    poscil .42, p7*(1+.0009/ihalf), giFelt, irnd     ; no piano has only one string for one key
 a3    poscil kbr*.55, p7*1.0004, giWire, irnd*.5
 asig  = a1+a2+a3
 if p4 < .01 then
  ath  butterlp rand:a(1), 420/ihalf+500*isoft
  asig = asig+ath*expsegr:a(1, .05*ihalf, .001, .1, .001)*.5*isoft
 endif
endif
asig   butterlp asig, limit(p7*(2.2+9*isoft)/ihalf+500, 200, 11000)
asig   = asig*aenv*p5*(.35+.65*isoft)*.42*(220/max(110, p7))^.22
${OUT}`,
2:`instr 2                              ; voices without words. p8 whole length, p9 seconds to swell, p10 seconds to fade, p11 the vowel, 0 oo to 1 ah
kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/p9))*min(1, max(0, (p8-kt)/p10))
klev   = klev*klev*(3-2*klev)
kvib   = jspline(.004, .1, .4)+.0035*klev*poscil:k(1, 4.6+frac(p7*3.7))
asrc   = 0
asrc   = asrc+vco2(.3, p7*(1+kvib))
asrc   = asrc+vco2(.3, p7*(1.0031+kvib+jspline:k(.0025, .1, .3)))
asrc   = asrc+vco2(.3, p7*(.9966+kvib+jspline:k(.0025, .1, .3)))
kv     = limit(p11+jspline(.12, .05, .2), 0, 1)
abr    butterbp rand:a(.5), 1400+900*kv, 900
asrc   = asrc+abr*.10
a1     reson asrc, 310+420*kv, 90, 1
a2     reson asrc, 780+420*kv, 110, 1
a3     reson asrc, 2650, 210, 1
asig   = (a1+a2*(.35+.35*kv)+a3*.10)*interp(klev)*p5*linsegr:a(1, 1, 0)*(p7 < 200 ? .9 : .62)
asig   butterlp asig, 5200
${OUT}`,
3:`instr 3                              ; a slow synthesizer on an old tape. p8 whole length, p9 swell, p10 fade, p11 the color, 0 to 1
kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/p9))*min(1, max(0, (p8-kt)/p10))
klev   = klev*klev*(3-2*klev)
kd1    = 1+jspline(.0028, .07, .3)
kd2    = 1.0042+jspline(.0028, .07, .3)
a1     poscil .5, p7*kd1, giWire
a2     poscil .5, p7*kd2, giReed, .3
a3     poscil .45, p7*.5*kd1, giSine
kcf    = p7*(1.4+p11*7)*(.6+.5*klev)*(1+jspline(.35, .04, .15))+130
asig   moogladder a1+a2+a3, limit(kcf, 90, 9000), .18
asig   = asig*interp(klev)*p5*linsegr:a(1, 1, 0)*.5
${OUT}`,
4:`instr 4                              ; humming air: a chord of the natural harmonics that breathes. p8 whole length, p9 swell, p10 fade, p11 how much moves inside
kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/p9))*min(1, max(0, (p8-kt)/p10))
klev   = klev*klev*(3-2*klev)
a1     poscil .5+jspline:k(.3*p11, .04, .2), p7, giSine
a2     poscil .3+jspline:k(.3*p11, .05, .25), p7*2.003, giSine
a3     poscil .24+jspline:k(.24*p11, .06, .3), p7*3, giSine
a4     poscil .13+jspline:k(.13*p11, .07, .35), p7*4.007, giSine
a5     poscil .09+jspline:k(.09*p11, .08, .5), p7*5, giSine
a6     poscil .06+jspline:k(.06*p11, .1, .6), p7*7, giSine
anz    butterbp rand:a(.6), p7*3, p7*.4
aall   = a1+a2+a3+a4+a5+a6+anz*.12*(1+p11)
apan   = .5+.35*p11*poscil:a(1, .043+frac(p7*1.7)*.05)
asig   = aall*interp(klev)*p5*linsegr:a(1, 1, 0)*.42
gaL    = gaL+asig*sqrt(1-apan)*sqrt(1-p6)*1.4
gaR    = gaR+asig*sqrt(apan)*sqrt(p6)*1.4
endin`,
5:`instr 5                              ; the tide: waves without a groove. p8 whole length, p9 seconds from wave to wave, p10 how free, p11 the color
kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/4))*min(1, max(0, (p8-kt)/6))
kper   init p9
kph    init 0
kph    = kph+1/(kr*kper)
if kph >= 1 then                                  ; a new wave: it takes its own time
 kph   = 0
 kper  = p9*(1+p10*random:k(-.38, .38))
endif
kw     = (kph < .38 ? kph/.38 : 1-(kph-.38)/.62)  ; it comes faster than it goes
kw     = kw*kw*(3-2*kw)
anz    pinker
ab     butterlp anz, 260+(1500+5200*p11)*kw*kw
ab     butterhp ab, 70
aside  butterbp anz, 500+1600*kw, 700
asig   = ab*interp((.10+.9*kw)*klev)*p5*linsegr:a(1, 1, 0)*2.4
kpan   = limit(p6+.28*(kph-.4), 0, 1)
gaL    = gaL+asig*sqrt(1-kpan)+aside*.05*p5*klev
gaR    = gaR+asig*sqrt(kpan)-aside*.05*p5*klev
endin`,
6:`instr 6                              ; a heart: very low, very soft. One beat. p8 how round
aenv   linseg 0, .012+.03*p8, 1, .16+.3*p8, .25, max(.05, p3-.2-.33*p8), 0
kf     expseg p7*1.5, .05, p7, p3, p7*.94
asig   poscil .8, kf, giSine
asig   butterlp asig, 300
asig   = asig*aenv*p5*1.6
${OUT}`,
7:`instr 7                              ; glass, touched with one finger. p8 how clear
kt     line p4, p3, p4+p3
kenv   = exp(-kt*4/p3)
a1     foscili 1, p7, 1, 2.756, kenv*kenv*(.3+1.6*p8), giSine
a2     poscil .4, p7*1.0013, giSine, .2
asig   = (a1+a2)*interp(kenv)*linseg:a(0, .012, 1, max(.02, p3-.3), 1, .28, 0)*linsegr:a(1, .4, 0)*p5*.28
${OUT}`,
8:`instr 8                              ; rain at the window. p8 whole length, p9 drops in a second, p10 how near
kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/3))*min(1, max(0, (p8-kt)/5))*linsegr:k(1, 1, 0)
abed   pinker
abed   butterhp butterlp:a(abed, 5200), 700
aL1    dust .9, p9*.5
aR1    dust .9, p9*.5
aL2    reson aL1, 900+randomh:k(0, 2600, 21), 260, 2
aR2    reson aR1, 1000+randomh:k(0, 2800, 23), 280, 2
SF     sprintf "nf%d", p11                     ; a fader of your own, if there is one
kf     port chnget:k(SF), .2, 0
kf     = (p11 == 0 ? 1 : kf)
gaL    = gaL+(abed*.13+butterhp:a(aL2, 400)*(1+4.5*p10))*klev*p5*kf
gaR    = gaR+(abed*.13+butterhp:a(aR2, 400)*(1+4.5*p10))*klev*p5*kf
endin`,
9:`instr 9                              ; the void: a place, and no melody. p8 whole length, p9 swell, p10 fade, p11 how much wanders in it
kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/p9))*min(1, max(0, (p8-kt)/p10))
klev   = klev*klev*(3-2*klev)
a1     poscil .5, p7*(1+jspline:k(.004, .02, .09)), giReed
a2     poscil .5, p7*1.4983*(1+jspline:k(.005, .02, .1)), giReed, .4
a3     poscil .4, p7*2.0045*(1+jspline:k(.006, .03, .1)), giWire, .7
a4     poscil .22, p7*2.99*(1+jspline:k(.012, .03, .12)), giWire, .2
anz    pinker
ksw    = .5+.5*jspline(1, .02, .07)*p11
aa     moogladder a1+a3+anz*.18, limit(160+1500*ksw*ksw*(.4+p11), 90, 6000), .32
ab     moogladder a2+a4+anz*.14, limit(160+1700*(1-ksw)*(1-ksw)*(.4+p11), 90, 6000), .32
asub   poscil .35, p7*.5, giSine
klev   = klev*linsegr:k(1, 1.5, 0)
gaL    = gaL+(aa+ab*.35+asub)*interp(klev)*p5*.95*sqrt(1-p6)*1.4
gaR    = gaR+(ab+aa*.35+asub)*interp(klev)*p5*.95*sqrt(p6)*1.4
endin`,
10:`instr 10                             ; a blossom: one tone that opens. p8 whole length, p9 when it is open (0 to 1), p10 p11 its color at the beginning and at the end (0 to 4), p12 how rich it gets, p13 how much it is alive inside, p14 how much air it grows out of
kt     line p4, p3, p4+p3
ku     = kt/p8
klev   = (ku < p9 ? ku/p9 : 1-(ku-p9)/(1-p9))
klev   = klev*klev*(3-2*klev)                     ; from nothing, and back to nothing
kcol   = limit(p10+(p11-p10)*ku+jspline(.35*p13, .04, .13), 0, 3.999)
ka     = 501+int(kcol)
kx     = frac(kcol)
ap1    phasor p7*(1+jspline:k(.0030, .05, .2))    ; three players for one tone
ap2    phasor p7*(1.0036+jspline:k(.0034, .05, .22)), .37
ap3    phasor p7*(.9968+jspline:k(.0034, .05, .18)), .71
a1     = tableikt:a(ap1, ka, 1)*(1-kx)+tableikt:a(ap1, ka+1, 1)*kx
a2     = tableikt:a(ap2, ka, 1)*(1-kx)+tableikt:a(ap2, ka+1, 1)*kx
a3     = tableikt:a(ap3, ka, 1)*(1-kx)+tableikt:a(ap3, ka+1, 1)*kx
kop    = klev*(.35+.65*p12)                       ; the petals: each overtone waits for its own moment
ah     = 0
ah     = ah+poscil:a(.26*limit((kop-.15)*3, 0, 1)*(1+jspline:k(.6*p13, .05, .2)), p7*2.001, giSine)
ah     = ah+poscil:a(.20*limit((kop-.30)*3, 0, 1)*(1+jspline:k(.7*p13, .06, .23)), p7*3.002, giSine)
ah     = ah+poscil:a(.13*limit((kop-.45)*3, 0, 1)*(1+jspline:k(.8*p13, .07, .27)), p7*4.996, giSine)
ah     = ah+poscil:a(.09*limit((kop-.58)*3, 0, 1)*(1+jspline:k(.9*p13, .08, .3)), p7*6.004, giSine)
ah     = ah+poscil:a(.06*limit((kop-.70)*4, 0, 1)*(1+jspline:k(.9*p13, .09, .4)), p7*8.01, giSine)
kair   = limit(1-ku/(p9*1.1), 0, 1)               ; it emerges: first there is only air around the tone, and slowly the air becomes the tone
air    butterbp rand:a(1), p7, p7*(.02+.6*kair*kair)
air    = air*p14*(.5+2.5*kair)*sqrt(klev)
kpan   = limit(p6+jspline(.34*p13, .012, .05), .04, .96)  ; and it drifts around you, so slowly that you do not notice
kcf    = limit(p7*(1.1+5.5*klev*(.3+p12))*(1+jspline(.25*p13, .05, .17))+180, 120, 9000)
aL     butterlp a1*.6+a2*.75+a3*.25+ah+air, kcf
aR     butterlp a1*.6+a2*.25+a3*.75+ah+air, kcf
kg     = klev*p5*.30*(200/max(100, p7))^.25*linsegr:k(1, 1.5, 0)
gaL    = gaL+aL*interp(kg*sqrt(1-kpan))*1.4
gaR    = gaR+aR*interp(kg*sqrt(kpan))*1.4
endin`,
11:`instr 11                             ; the washing machine in the next room: a rhythm that has become a piece of furniture. p8 whole length, p9 seconds from beat to beat, p10 how much it changes, p11 how far away
kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/8))*min(1, max(0, (p8-kt)/10))*linsegr:k(1, 1, 0)
aph    phasor 1/p9, frac(p4/p9)
a2     phasor 2/p9, frac(p4*2/p9)
a3     phasor .5/p9, frac(p4*.5/p9)
kbr    = limit(.35+.5*jspline(p10, .015, .06)+.18*jspline(p10, .08, .2), .02, 1)       ; its brightness: this is where the music is
kwet   = limit(.5+.5*jspline(p10, .02, .07), 0, 1)
kdec   = 5+9*(1-kwet)
aa     = limit(aph*30, 0, 1)*exp(-aph*kdec)            ; the drum turns, and something heavy falls
ab     = limit(a2*24, 0, 1)*exp(-a2*(4+7*kwet))        ; the water
ac     = limit(a3*60, 0, 1)*exp(-a3*26)                ; a button on somebody's shirt
anz    pinker
alow   butterlp poscil:a(1, p7*(1+.25*k(aa)), giSine)*aa, 240
aw1    butterbp anz, 280+2400*kbr*kbr, 260+900*kbr
aw1    = aw1*ab*(.5+1.6*kbr)
ab1    butterbp anz, 1500+1800*kbr, 180
asig   = alow*.75+aw1*1.5+ab1*ac*1.4*kwet+butterlp:a(anz, 300)*.16
asig   butterlp asig, 400+5200*(1-p11)^2+1500*kbr*(1-p11)
asig   = asig*interp(klev)*p5*4.6
${OUT}`};
I[12]=`instr 12                             ; a clock in the room: it ticks, and it wants nothing. p8 whole length, p9 seconds from tick to tick, p10 how far away
kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/6))*min(1, max(0, (p8-kt)/8))*linsegr:k(1, .5, 0)
aph    phasor .5/p9, frac(p4*.5/p9)                 ; tick and tock are two halves of one swing
atk    = frac(aph*2)*p9                             ; seconds since the last tick
ahi    = limit((.5-aph)*100000, 0, 1)
aenv   = limit(atk*2500, 0, 1)*exp(-atk*95)
anz    rand 1, 2
ab1    mode anz*aenv*.02, p7*4, 14                  ; the little wheel
ab2    mode anz*aenv*.02, p7*5.4, 11
abd    = poscil:a(1, p7, giSine)*limit(atk*900, 0, 1)*exp(-atk*42)
asig   = (ab1*ahi+ab2*(1-ahi)+abd*.3*(.7+.3*ahi))*3.6
asig   butterlp asig, 700+7000*(1-p10)^2
asig   = asig*interp(klev)*p5
${OUT}`;
const FAD=`SF     sprintf "nf%d", p11                     ; a fader of your own, if there is one
kf     port chnget:k(SF), .2, 0
kf     = (p11 == 0 ? 1 : kf)`,OPEN=`kt     line p4, p3, p4+p3
klev   = min(1, max(0, kt/6))*min(1, max(0, (p8-kt)/8))*linsegr:k(1, 1, 0)`;
I[13]=`instr 13                             ; a breeze: it comes, it goes, and it never comes twice in the same way. p8 whole length, p9 how restless, p10 how much of it is in the leaves
${OPEN}
k1     = limit(.45+.5*jspline(1, .03, .13+.3*p9), .03, 1)
k2     = limit(.4+.5*jspline(1, .05, .2+.5*p9), 0, 1)
anL    pinker
anR    pinker
aL1    butterbp anL, 240+520*k1, 110+160*k1
aR1    butterbp anR, 260+500*k1, 110+160*k1
afL    butterhp butterlp:a(anL, 6500), 2200                       ; the leaves
afR    butterhp butterlp:a(anR, 6000), 2300
klf    = k1*k2*(.7+.3*randi:k(1, 11))*p10
${FAD}
gaL    = gaL+(aL1*k1*k1*1.5+afL*klf*.9)*klev*4.6*p5*kf*sqrt(limit(2*(1-p6), 0, 1))
gaR    = gaR+(aR1*k1*k1*1.5+afR*klf*.9)*klev*4.6*p5*kf*sqrt(limit(2*p6, 0, 1))
endin`;
I[14]=`instr 14                             ; somebody walks through dry leaves, stops, and goes on. p8 whole length, p9 seconds from step to step, p10 how often they stop
${OPEN}
kper   init p9
kel    init p9*.5
kz     init 0
knr    init 0
kgo    = (jspline(1, .05, .16) > p10*1.3-.75 ? 1 : 0)              ; walking, or standing still
kel    = kel+1/kr
if kel > kper then
 kel   = 0
 knr   = 1-knr
 kper  = p9*random:k(.86, 1.16)
 kz    = kgo*random:k(.55, 1)
endif
kheel  = exp(-1*((kel-.05)/.028)^2)                               ; first the heel, and then the toes
ktoe   = exp(-1*((kel-.21)/.07)^2)
ken    = (kheel*.8+ktoe)*kz
acr    dust 1.6, 60+1500*ken                                      ; every crackle is one leaf that breaks
acr    = acr*interp(ken)
acr    butterbp acr, 3100+900*knr, 3400
ars    butterhp butterlp:a(pinker()*interp(ken), 5200), 900
alow   butterlp pinker()*interp(kheel*kz), 170
asig   = acr*6.5+ars*1.9+alow*3.4
kpan   = limit(p6+.3*jspline(1, .02, .05)+.05*(knr-.5), 0, 1)
${FAD}
gaL    = gaL+asig*klev*p5*kf*sqrt(1-kpan)
gaR    = gaR+asig*klev*p5*kf*sqrt(kpan)
endin`;
I[15]=`opcode Bubble, aa, ki                             ; one bubble after the other. Each one becomes higher while it dies
 kmany, iseed xin
 kel   init 0
 kdur  init iseed*.013+.02
 kfr   init 700
 kup   init 1.3
 kam   init 0
 kpn   init .5
 kel   = kel+1/kr
 if kel > kdur then
  kel  = 0
  kdur = random:k(.014, .075)
  kfr  = 380*2^random:k(0, 2.3)
  kup  = random:k(.1, .65)
  kam  = (random:k(0, 1) < kmany ? random:k(.05, 1)^2.2 : 0)
  kpn  = random:k(.1, .9)
 endif
 kx    = kel/kdur
 kenv  = min(1, kx*9)*exp(-4.5*kx)*limit((1-kx)*8, 0, 1)
 a1    poscil interp(kam*kenv), kfr*(1+kup*kx), giSine
       xout a1*sqrt(1-kpn), a1*sqrt(kpn)
endop
instr 15                             ; a babbling brook. p8 whole length, p9 how much water, p10 how near
${OPEN}
kw     = limit(p9+.25*jspline(1, .08, .3), .05, 1)
${Array.from({length:9},(_,i)=>`aL${i}, aR${i} Bubble kw, ${i+1}`).join('\n')}
aL     = ${Array.from({length:9},(_,i)=>`aL${i}`).join('+')}
aR     = ${Array.from({length:9},(_,i)=>`aR${i}`).join('+')}
abed   butterbp pinker(), 850+260*jspline:k(1, .4, 2), 900
abd2   butterlp pinker(), 240
${FAD}
kg     = klev*p5*kf*1.3
gaL    = gaL+(butterlp:a(aL, 1400+7000*p10)*(.4+.5*p10)+(abed*.16+abd2*.18)*(.4+p9))*kg
gaR    = gaR+(butterlp:a(aR, 1400+7000*p10)*(.4+.5*p10)+(abed*.16+abd2*.18)*(.4+p9))*kg
endin`;
/* the treatments, and out. gkFar near to far (the One Big Knob), gkEcho how much, gkTime seconds, gkBack how often it comes back, gkShim the harmonizer an octave higher, gkTape how worn the tape is, gkBlur how much everything runs into each other */
export const CTL={far:.45,echo:.25,time:3.4,back:.45,shim:.12,tape:.15,blur:0};
export const INIT=S=>Object.keys(CTL).map(k=>`gk${k[0].toUpperCase()+k.slice(1)} init ${S[k]??CTL[k]}`).join('\n');
export const ROOM=`opcode Octave, a, a                               ; two reading heads that take turns: everything comes out an octave higher
 ain   xin
 iw    = .11
 aph   phasor -1/iw
 aph2  = frac(aph+.5)
 a0    delayr iw+.05
 a1    deltapi aph*iw+.002
 a2    deltapi aph2*iw+.002
       delayw ain
       xout a1*sin(3.14159265*aph)^2+a2*sin(3.14159265*aph2)^2
endop
instr 90                             ; the treatments: tape, long echo, harmonizer, plate, and out
kwow   = (jspline(.0016, .3, 1.1)+.0009*poscil:k(1, .55))*gkTape
abuL   delayr .05
aL     deltapi interp(limit(.012+kwow*2, .001, .04))
       delayw gaL
abuR   delayr .05
aR     deltapi interp(limit(.012+kwow*2, .001, .04))
       delayw gaR
aL     tone aL, 15000-12200*sqrt(gkTape)
aR     tone aR, 15000-12200*sqrt(gkTape)
fL     pvsanal aL, 2048, 512, 2048, 1             ; blur: the spectrum remembers what was there a moment ago
fR     pvsanal aR, 2048, 512, 2048, 1
kbl    limit gkBlur, 0, 1
fbL    pvsblur fL, .01+1.35*kbl, 1.5
fbR    pvsblur fR, .01+1.35*kbl, 1.5
abL    pvsynth fbL
abR    pvsynth fbR
kb1    port sin(limit(kbl*3, 0, 1)*1.5708), .1
kb0    port cos(limit(kbl*3, 0, 1)*1.5708), .1
aL     = aL*kb0+abL*kb1
aR     = aR*kb0+abR*kb1
aeL    init 0
aeR    init 0
ktime  port gkTime, .8, i(gkTime)
adl    delayr 9.1                    ; two tape machines: what goes in on the left comes back on the right
aeL    deltapi interp(limit(ktime+kwow*3, .02, 9))
       delayw aL*.9+tone:a(aeR, 3800)*gkBack
adr    delayr 9.1
aeR    deltapi interp(limit(ktime*1.0002+kwow*3, .02, 9))
       delayw aR*.9+tone:a(aeL, 3800)*gkBack
aeL    dcblock2 aeL
aeR    dcblock2 aeR
kfar   = limit(gkFar, 0, 1)
kin    = .30+.55*kfar
arL    = (aL+aeL*gkEcho)*kin
arR    = (aR+aeR*gkEcho)*kin
awL, awR reverbsc arL, arR, .80+.155*kfar, 8500-3600*kfar          ; the plate
asL    Octave butterlp:a(awL, 3600)*gkShim*.8     ; the harmonizer stands behind the plate and has a small plate of its own. Nothing goes back, so that it can never run away
asR    Octave butterlp:a(awR, 3600)*gkShim*.8
asL2, asR2 reverbsc asL*.35, asR*.35, .90, 5200
awL    = awL+asL2
awR    = awR+asR2
kdry   = cos(kfar*1.22)
kdk    = 14000*(1-kfar)^2+1300
aoL    = tone:a(aL, kdk)*kdry+aeL*gkEcho*(1-.4*kfar)+awL*(.22+.7*kfar)*(gkRoom*2)
aoR    = tone:a(aR, kdk)*kdry+aeR*gkEcho*(1-.4*kfar)+awR*(.22+.7*kfar)*(gkRoom*2)
aoL    dcblock2 aoL*gkVol*.85
aoR    dcblock2 aoR*gkVol*.85
kloud  rms (abs(aoL)+abs(aoR))*.5, 2          ; a careful hand at the volume: if it ever gets too loud, it turns it down
ksafe  port min(1, .16/max(.0001, kloud)), .15, 1
       outs tanh(aoL*ksafe), tanh(aoR*ksafe)
gaL    = 0
gaR    = 0
endin`;
export const ALL=Object.keys(I).map(Number);
export const prune=(used,l,S)=>INIT(S)+'\n'+TAB+'\n\n'+ALL.filter(i=>used.has(i)).map(i=>I[i]).join('\n\n');
export const LIVE=S=>INIT(S)+'\n'+TAB+'\n\n'+ALL.map(i=>I[i]).join('\n\n');
