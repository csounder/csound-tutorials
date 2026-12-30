<CsoundSynthesizer>
; A slow melody, and what lies under it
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

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.86, 7000
       outs tanh((gaL+awL*0.3)*0.75), tanh((gaR+awR*0.3)*0.75)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.100 2.387 73.416 0.36 0.38
i 1 0.100 2.387 110.000 0.26 0.38
i 1 2.440 2.387 73.416 0.36 0.38
i 1 2.440 2.387 110.000 0.26 0.38
i 1 3.220 0.796 739.989 0.5 0.62
i 1 4.000 0.796 880.000 0.5 0.62
i 1 4.780 0.796 783.991 0.5 0.62
i 1 4.780 2.387 73.416 0.36 0.38
i 1 4.780 2.387 110.000 0.26 0.38
i 1 5.560 0.796 739.989 0.5 0.62
i 1 6.340 0.796 554.365 0.5 0.62
i 1 7.120 0.796 493.883 0.5 0.62
i 1 7.120 2.387 73.416 0.36 0.38
i 1 7.120 2.387 110.000 0.26 0.38
i 1 7.900 0.796 554.365 0.5 0.62
i 1 8.680 0.796 587.330 0.5 0.62
i 1 9.460 2.387 73.416 0.36 0.38
i 1 9.460 2.387 110.000 0.26 0.38
i 1 9.460 2.387 440.000 0.5 0.62
i 1 11.800 2.387 73.416 0.36 0.38
i 1 11.800 2.387 110.000 0.26 0.38
i 1 12.580 0.796 739.989 0.5 0.62
i 1 13.360 0.796 880.000 0.5 0.62
i 1 14.140 0.796 783.991 0.5 0.62
i 1 14.140 2.387 73.416 0.36 0.38
i 1 14.140 2.387 110.000 0.26 0.38
i 1 14.920 0.796 739.989 0.5 0.62
i 1 15.700 0.796 554.365 0.5 0.62
i 1 16.480 2.387 73.416 0.36 0.38
i 1 16.480 2.387 110.000 0.26 0.38
i 1 16.480 2.387 493.883 0.5 0.62
i 90 0 22.5
e
</CsScore>
</CsoundSynthesizer>
