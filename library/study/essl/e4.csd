<CsoundSynthesizer>
; only dice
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
i 3 0.19 1.207 0 0.225 0.567 523.251 1.207 0.292
i 3 0.274 0.933 0 0.35 0.233 51.913 0.933 0.64
i 3 0.76 2.033 0 0.192 0.642 880 2.033 0.201
i 3 1.039 1.794 0 0.328 0.742 1760 1.794 0.578
i 3 1.145 1.615 0 0.199 0.758 1975.533 1.615 0.22
i 3 1.316 2.027 0 0.22 0.725 1567.982 2.027 0.277
i 3 1.398 1.079 0 0.253 0.75 1864.655 1.079 0.37
i 3 1.492 1.292 0 0.285 0.608 698.456 1.292 0.458
i 3 1.723 1.101 0 0.22 0.542 440 1.101 0.278
i 3 1.763 0.967 0 0.25 0.242 55 0.967 0.36
i 3 2.256 1.287 0 0.416 0.517 369.994 1.287 0.821
i 3 2.28 0.975 0 0.436 0.775 2217.461 0.975 0.878
i 3 3.219 1.242 0 0.34 0.642 880 1.242 0.611
i 3 3.29 2.176 0 0.331 0.683 1174.659 2.176 0.587
i 3 3.327 1.031 0 0.415 0.55 466.164 1.031 0.821
i 3 3.399 0.936 0 0.221 0.383 146.832 0.936 0.281
i 3 3.468 1.287 0 0.26 0.583 587.33 1.287 0.39
i 3 3.613 1.995 0 0.209 0.408 174.614 1.995 0.247
i 3 3.814 1.365 0 0.371 0.4 164.814 1.365 0.696
i 3 4.021 1.957 0 0.321 0.675 1108.731 1.957 0.559
i 3 4.245 1.229 0 0.418 0.608 698.456 1.229 0.827
i 3 4.371 1.48 0 0.413 0.292 77.782 1.48 0.815
i 3 4.52 1.939 0 0.237 0.717 1479.978 1.939 0.326
i 3 4.803 0.758 0 0.331 0.4 164.814 0.758 0.586
i 3 4.902 1.054 0 0.346 0.592 622.254 1.054 0.628
i 3 4.91 1.615 0 0.321 0.358 123.471 1.615 0.558
i 3 4.978 0.948 0 0.257 0.3 82.407 0.948 0.38
i 3 5.207 1.405 0 0.265 0.308 87.307 1.405 0.403
i 3 5.688 1.956 0 0.337 0.258 61.735 1.956 0.604
i 3 6.112 1.733 0 0.362 0.475 277.183 1.733 0.672
i 3 6.977 0.717 0 0.277 0.7 1318.51 0.717 0.435
i 3 6.998 1.515 0 0.395 0.242 55 1.515 0.763
i 3 7.039 0.862 0 0.44 0.625 783.991 0.862 0.889
i 3 7.137 1.959 0 0.208 0.308 87.307 1.959 0.243
i 3 7.471 0.956 0 0.315 0.508 349.228 0.956 0.543
i 3 7.69 1.489 0 0.287 0.333 103.826 1.489 0.464
i 3 7.843 1.792 0 0.201 0.608 698.456 1.792 0.224
i 3 7.96 1.553 0 0.393 0.325 97.999 1.553 0.758
i 3 8.06 1.278 0 0.327 0.533 415.305 1.278 0.576
i 3 8.118 1.01 0 0.357 0.225 48.999 1.01 0.658
i 3 8.337 1.752 0 0.197 0.575 554.365 1.752 0.214
i 3 8.427 1.7 0 0.233 0.708 1396.913 1.7 0.313
i 3 9.326 1.921 0 0.336 0.508 349.228 1.921 0.599
i 3 9.726 2.149 0 0.441 0.367 130.813 2.149 0.891
i 90 0 13
e
</CsScore>
</CsoundSynthesizer>
