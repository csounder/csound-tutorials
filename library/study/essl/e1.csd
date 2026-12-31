<CsoundSynthesizer>
; one behavior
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
i 3 0 2.457 0 0.353 0.517 369.994 2.457 0.615
i 3 1.397 0.951 0 0.391 0.583 587.33 0.951 0.716
i 3 1.72 1.177 0 0.42 0.567 523.251 1.177 0.795
i 3 2.204 1.177 0 0.437 0.567 523.251 1.177 0.84
i 3 2.688 1.855 0 0.44 0.567 523.251 1.855 0.848
i 3 3.655 1.177 0 0.428 0.5 329.628 1.177 0.818
i 3 4.139 2.457 0 0.404 0.517 369.994 2.457 0.753
i 3 5.536 1.177 0 0.37 0.517 369.994 1.177 0.66
i 3 6.02 1.177 0 0.328 0.567 523.251 1.177 0.549
i 3 7.304 2.457 0 0.353 0.517 369.994 2.457 0.615
i 3 8.701 1.855 0 0.391 0.575 554.365 1.855 0.716
i 3 9.669 1.855 0 0.42 0.608 698.456 1.855 0.795
i 90 0 13
e
</CsScore>
</CsoundSynthesizer>
