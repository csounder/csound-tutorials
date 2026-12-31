<CsoundSynthesizer>
; two behaviors
; Study Room Essl, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giSine ftgen 0, 0, 16384, 10, 1
giV1   ftgen 0, 0, 8, -2, 320, 460, 720, 480, 300, 300, 300, 300
giV2   ftgen 0, 0, 8, -2, 800, 900, 1200, 1800, 2200, 2200, 2200, 2200

instr 1                              ; a small singing machine. p9 which vowel, 0 to 4. p10 half-tones that it slides at the beginning
kt     line p4, p3, p4+p3
ke     = min(1, kt*22)*min(1, max(0, (p8-kt)*14))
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
aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                              ; one granule: a short pure tone
kt     line p4, p3, p4+p3
ke     = sin(3.14159*min(1, max(0, kt/p8)))
a1     oscili .5, p7, giSine
a1     = a1*interp(ke*ke)
aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 3                              ; a string of the piano, struck. p9 how hard, 0 to 1
kt     line p4, p3, p4+p3
ii     = .00035*(p7/260)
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
aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 4                              ; you: a warm reed
kt     line p4, p3, p4+p3
ke     = min(1, kt*40)*min(1, max(0, (p8-kt)*12))*(.55+.45*exp(-kt*2))
kvi    oscili .004*min(1, kt*2), 5, giSine
a1     vco2 .7, p7*(1+kvi), 10
a1     butterlp a1, 500+p7*1.6*(1+ke)
a1     = a1*interp(ke)
aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 5                              ; the one who listens. p9 half-tones that he slides, p10 how rough, 0 to 1
kt     line p4, p3, p4+p3
ke     = min(1, kt*30)*min(1, max(0, (p8-kt)*10))*(.5+.5*exp(-kt*2.5))
kf     = p7*2^(p9*kt/p8/12)
am     oscili kf*(.6+2.4*p10)*ke, kf*(p10 > .6 ? 1.41 : 1), giSine
a1     oscili .5, a(kf)+am, giSine
a2     oscili .25, kf*2, giSine
a1     = (a1+a2)*interp(ke)
aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 6                              ; a small tongue of wood
kt     line p4, p3, p4+p3
ke     = exp(-kt*(3.2+p7/300))*min(1, kt*900+.1)*min(1, max(0, (p8-kt)*20))
a1     oscili .6, p7, giSine
a2     oscili .3*exp(-kt*22), min(14000, p7*3.93), giSine
a3     oscili .12*exp(-kt*50), min(14000, p7*9.2), giSine
a1     = (a1+a2+a3)*interp(ke)
aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.82, 7000
       outs tanh((gaL+awL*0.25)*1), tanh((gaR+awR*0.25)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 3 0 1.403 0 0.372 0.508 349.228 1.403 0.668
i 3 0.5 1.375 0 0.237 0.242 55 1.375 0.305
i 3 0.645 2.457 0 0.42 0.542 440 2.457 0.795
i 3 0.85 1.375 0 0.315 0.242 55 1.375 0.515
i 3 1.2 1.375 0 0.345 0.242 55 1.375 0.595
i 3 1.55 1.375 0 0.316 0.242 55 1.375 0.515
i 3 1.9 1.375 0 0.238 0.242 55 1.375 0.305
i 3 2.042 1.177 0 0.44 0.542 440 1.177 0.849
i 3 2.526 1.855 0 0.428 0.525 391.995 1.855 0.818
i 3 3.494 1.403 0 0.388 0.517 369.994 1.403 0.709
i 3 3.65 1.375 0 0.216 0.292 77.782 1.375 0.248
i 3 4 1.375 0 0.267 0.292 77.782 1.375 0.385
i 3 4.139 1.177 0 0.328 0.575 554.365 1.177 0.549
i 3 4.35 1.375 0 0.309 0.292 77.782 1.375 0.497
i 3 4.7 1.375 0 0.336 0.292 77.782 1.375 0.57
i 3 5.05 1.375 0 0.345 0.292 77.782 1.375 0.595
i 3 5.4 1.375 0 0.336 0.292 77.782 1.375 0.57
i 3 5.423 1.855 0 0.358 0.508 349.228 1.855 0.628
i 3 5.75 1.375 0 0.309 0.292 77.782 1.375 0.497
i 3 6.1 1.375 0 0.267 0.292 77.782 1.375 0.385
i 3 6.39 1.855 0 0.399 0.467 261.626 1.855 0.739
i 3 6.45 1.375 0 0.216 0.292 77.782 1.375 0.249
i 3 7.357 1.855 0 0.427 0.475 277.183 1.855 0.816
i 3 8.2 1.375 0 0.22 0.292 77.782 1.375 0.257
i 3 8.325 1.855 0 0.44 0.542 440 1.855 0.849
i 3 8.55 1.375 0 0.276 0.292 77.782 1.375 0.408
i 3 8.9 1.375 0 0.319 0.292 77.782 1.375 0.524
i 3 9.25 1.375 0 0.342 0.292 77.782 1.375 0.587
i 3 9.293 1.855 0 0.434 0.592 622.254 1.855 0.834
i 3 9.6 1.375 0 0.342 0.292 77.782 1.375 0.587
i 3 9.95 1.375 0 0.319 0.292 77.782 1.375 0.524
i 3 10.26 1.855 0 0.411 0.608 698.456 1.855 0.772
i 3 10.3 1.375 0 0.276 0.292 77.782 1.375 0.409
i 90 0 13
e
</CsScore>
</CsoundSynthesizer>
