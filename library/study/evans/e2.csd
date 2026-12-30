<CsoundSynthesizer>
; One melody, and the harmony under it
; Study Room Dr.B & Dr.C, Dr.B's Csound Instrument Library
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
instr 1                              ; a small piano: p4 pitch, p5 loudness, p6 place
kbr   expsegr 1, p3+.6, .12, .25, .02
a0    = 0
a1   poscil 1.0000*kbr^0.00, p4*1*sqrt(1+.0004*1), giSine
a0    = a0+a1
a2   poscil 0.3923*kbr^0.35, p4*2*sqrt(1+.0004*4), giSine
a0    = a0+a2
a3   poscil 0.2269*kbr^0.70, p4*3*sqrt(1+.0004*9), giSine
a0    = a0+a3
a4   poscil 0.1539*kbr^1.05, p4*4*sqrt(1+.0004*16), giSine
a0    = a0+a4
a5   poscil 0.1139*kbr^1.40, p4*5*sqrt(1+.0004*25), giSine
a0    = a0+a5
a6   poscil 0.0890*kbr^1.75, p4*6*sqrt(1+.0004*36), giSine
a0    = a0+a6
a7   poscil 0.0723*kbr^2.10, p4*7*sqrt(1+.0004*49), giSine
a0    = a0+a7
a8   poscil 0.0604*kbr^2.45, p4*8*sqrt(1+.0004*64), giSine
a0    = a0+a8
aen   = expseg:a(1, 1.1+260/p4, .12, 6, .001)*linsegr:a(0, .003, 1, p3, 1, .22, 0)
ahm   = tone(noise(.4, 0), 700)*expseg:a(1, .03, .001, p3, .001)
aout  = (a0*aen+ahm*.35)*p5
gaL   = gaL+aout*cos(p6*1.57)*.6
gaR   = gaR+aout*sin(p6*1.57)*.6
endin
instr 2                              ; double bass: p4 pitch, p5 loudness
asig  = pluck(1, p4, p4, 0, 1)
asig  = butterlp(asig+.6*poscil(1, p4, giSine)*expseg:a(1, .7, .2, 3, .01), 900)*linsegr:a(0, .006, 1, p3, 1, .08, 0)*p5*.8
gaL   = gaL+asig*.7
gaR   = gaR+asig*.66
endin
instr 3                              ; a cymbal, touched softly
asig  = butterhp(noise(1, 0), 7000)*expseg:a(1, .06, .25, .22, .001)*p4
gaL   = gaL+asig*.4
gaR   = gaR+asig*.8
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.24)*0.55), tanh((gaR+awR*0.24)*0.55)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.100 2.765 174.614 0.30 0.4
i 1 0.100 2.765 220.000 0.30 0.4
i 1 0.100 2.765 261.626 0.30 0.4
i 1 0.100 2.765 329.628 0.30 0.4
i 2 0.100 2.592 73.416 0.42
i 1 2.980 2.765 246.942 0.30 0.4
i 1 2.980 2.765 329.628 0.30 0.4
i 1 2.980 2.765 349.228 0.30 0.62
i 1 2.980 2.765 440.000 0.30 0.62
i 2 2.980 2.592 97.999 0.42
i 1 5.860 5.530 164.814 0.30 0.4
i 1 5.860 5.530 195.998 0.30 0.4
i 1 5.860 5.530 220.000 0.30 0.4
i 1 5.860 5.530 293.665 0.30 0.4
i 2 5.860 5.184 65.406 0.42
i 1 11.620 2.765 261.626 0.30 0.4
i 1 11.620 2.765 329.628 0.30 0.4
i 1 11.620 2.765 391.995 0.30 0.62
i 1 11.620 2.765 493.883 0.30 0.62
i 2 11.620 2.592 110.000 0.42
i 1 14.500 2.765 184.997 0.30 0.4
i 1 14.500 2.765 246.942 0.30 0.4
i 1 14.500 2.765 261.626 0.30 0.4
i 1 14.500 2.765 329.628 0.30 0.4
i 2 14.500 2.592 73.416 0.42
i 1 17.380 4.147 164.814 0.30 0.4
i 1 17.380 4.147 195.998 0.30 0.4
i 1 17.380 4.147 220.000 0.30 0.4
i 1 17.380 4.147 293.665 0.30 0.4
i 2 17.380 3.888 65.406 0.42
i 1 0.100 1.048 698.456 0.50 0.62
i 1 1.180 0.349 659.255 0.50 0.62
i 1 1.540 1.397 523.251 0.50 0.62
i 1 2.980 1.048 587.330 0.50 0.62
i 1 4.060 0.349 523.251 0.50 0.62
i 1 4.420 1.397 440.000 0.50 0.62
i 1 5.860 2.095 493.883 0.50 0.62
i 1 8.020 0.698 523.251 0.50 0.62
i 1 8.740 2.794 391.995 0.50 0.62
i 1 11.620 1.048 523.251 0.50 0.62
i 1 12.700 0.349 493.883 0.50 0.62
i 1 13.060 1.397 440.000 0.50 0.62
i 1 14.500 1.048 493.883 0.50 0.62
i 1 15.580 0.349 440.000 0.50 0.62
i 1 15.940 1.397 349.228 0.50 0.62
i 1 17.380 4.190 329.628 0.50 0.4
i 90 0 24.2
e
</CsScore>
</CsoundSynthesizer>
