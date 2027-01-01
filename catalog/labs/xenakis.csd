<CsoundSynthesizer>
; A signature for the lab of Iannis Xenakis: a few seconds of our own, no quotation. Dr.B & Dr.C
; From The Composers' Labs, Dr.B's Csound Instrument Library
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
giSine ftgen 0, 0, 8192, 10, 1
giCos  ftgen 0, 0, 8192, 11, 1

instr 1                              ; tones: p4 loudness, p5 Hz, p6 left and right, p7 which player
kt     timeinsts
ity    = int(p7)
ksu    = min(1, kt*6)*min(1, max(0, (p3-kt)*4))
if ity == 0 then                     ; piano
 a1    gbuzz 1, p5, 14, 1, .66, giCos
 a1    = a1*.42*exp(-kt*(1+p5*.003))
elseif ity == 1 then                 ; organ, with a hard edge
 a1    oscili .6*min(1, kt*200), p5, giSine
 a2    oscili .3*min(1, kt*200), p5*1.27, giSine
 a1    = (a1+a2)*min(1, max(0, (p3-kt)*40))
elseif ity == 2 then                 ; flute
 kv    oscili .006, 5, giSine
 a1    oscili .8, p5*(1+kv), giSine
 a2    oscili .16, p5*2, giSine
 a1    = (a1+a2)*ksu
elseif ity == 3 then                 ; bell
 a1    oscili exp(-kt*1.1), p5, giSine
 a2    oscili .6*exp(-kt*1.9), p5*2.76, giSine
 a3    oscili .4*exp(-kt*3), p5*5.4, giSine
 a4    oscili .4*exp(-kt*.8), p5*.56, giSine
 a1    = (a1+a2+a3+a4)*.6
elseif ity == 4 then                 ; harpsichord
 a1    gbuzz 1, p5, 24, 1, .86, giCos
 a1    = a1*1.6*exp(-kt*4)
elseif ity == 5 then                 ; strings
 kv    oscili .005, 5.3+rnd(.6), giSine
 a1    vco2 .6, p5*(1+kv)
 a1    tone a1, 1700
 a1    = a1*(p8 > 0 ? min(1, kt*60)*min(1, max(0, (p3-kt)*30)) : ksu)*1.3
elseif ity == 8 then                 ; a computer in 1961
 a1    vco2 .6, p5, 12
 a1    = a1*min(1, kt*50)*min(1, max(0, (p3-kt)*30))
elseif ity == 10 then                ; vibraphone
 a1    oscili exp(-kt*1.6), p5, giSine
 a2    oscili .35*exp(-kt*4), p5*4, giSine
 a1    = a1+a2
else                                 ; wood, metal: 6 and 9
 a1    oscili exp(-kt*9), p5, giSine
 a2    oscili .4*exp(-kt*18), p5*(ity == 9 ? 2.41 : 3.9), giSine
 a1    = a1+a2
endif
a1     = a1*min(1, kt*900)*min(1, max(0, (p3-kt)*60))*p4
gaL    = gaL+a1*sqrt(1-p6)
gaR    = gaR+a1*sqrt(p6)
endin

instr 2                              ; frequency modulation: p7 ratio, p8 index
kt     timeinsts
ke     = min(1, kt*60)*exp(-kt*1.1)*min(1, max(0, (p3-kt)*20))
am     oscili p8*p5*p7*ke, p5*p7, giSine
a1     oscili p4*ke, p5+am, giSine
gaL    = gaL+a1*sqrt(1-p6)
gaR    = gaR+a1*sqrt(p6)
endin

instr 3                              ; a band of noise that moves from p5 to p8
kt     timeinsts
kf     expon p5, p3, p8
an     rand 1
a1     butterbp an, kf, kf*p7
a1     = a1*p4*2.2*min(1, kt*20)*min(1, max(0, (p3-kt)*8))
gaL    = gaL+a1*sqrt(1-p6)
gaR    = gaR+a1*sqrt(p6)
endin

instr 4                              ; a glide from p5 to p7, p8 how rough
kt     timeinsts
kf     expon p5, p3, p7
ar     oscili p8*2, kf*.5, giSine
a1     gbuzz p4, kf, 6, 1, .3+p8*.3, giCos
a1     = a1*(1+ar)*min(1, kt/min(.25, p3*.25))*min(1, max(0, (p3-kt)/min(.4, p3*.3)))*.9
gaL    = gaL+a1*sqrt(1-p6)
gaR    = gaR+a1*sqrt(p6)
endin

instr 5                              ; drums: p7 0 a skin, 1 a snare
kt     timeinsts
a1     oscili exp(-kt*14), p5*(1+2.4*exp(-kt*50)), giSine
an     rand exp(-kt*22)
an     butterhp an, 900
a1     = (a1+an*p7*.7)*p4*min(1, kt*800)
gaL    = gaL+a1*sqrt(1-p6)
gaR    = gaR+a1*sqrt(p6)
endin

instr 6                              ; a voice: from vowel p7 to vowel p8 (0 oo, 1 oh, 2 ah, 3 eh, 4 ee)
kt     timeinsts
kv     line p7, p3, p8
k1     = (kv < 2 ? 310+220*kv : 750-225*(kv-2))
k2     = (kv < 2 ? 700+240*kv : 1180+560*(kv-2))
a0     vco2 1, p5
a1     butterbp a0, k1, 90
a2     butterbp a0, k2, 130
a3     butterbp a0, 2800, 260
a1     = (a1*1.5+a2+a3*.6)*p4*2*min(1, kt*40)*min(1, max(0, (p3-kt)*25))
gaL    = gaL+a1*sqrt(1-p6)
gaR    = gaR+a1*sqrt(p6)
endin

instr 90                             ; the room
awL, awR reverbsc gaL, gaR, .82, 8000
       outs tanh((gaL+awL*.28)*0.92), tanh((gaR+awR*.28)*0.92)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 4 0.000 3.000 0.090 130.81 0.00 1046.5 0.1
i 4 0.000 3.000 0.090 155.56 0.14 783.991 0.1
i 4 0.000 3.000 0.090 185.00 0.29 587.33 0.1
i 4 0.000 3.000 0.090 220.00 0.43 440 0.1
i 4 0.000 3.000 0.090 261.63 0.57 329.628 0.1
i 4 0.000 3.000 0.090 311.13 0.71 246.942 0.1
i 4 0.000 3.000 0.090 369.99 0.86 184.997 0.1
i 4 0.000 3.000 0.090 440.00 1.00 138.591 0.1
i 1 1.833 0.050 0.100 1072.74 0.15 6 0
i 1 1.845 0.050 0.100 3333.66 0.43 6 0
i 1 1.870 0.050 0.100 2774.72 0.98 6 0
i 1 1.894 0.050 0.100 1583.14 0.97 6 0
i 1 1.933 0.050 0.100 1071.00 0.01 6 0
i 1 1.974 0.050 0.100 3643.22 0.51 6 0
i 1 1.993 0.050 0.100 1659.75 0.72 6 0
i 1 2.015 0.050 0.100 3388.02 0.76 6 0
i 1 2.055 0.050 0.100 2173.98 0.17 6 0
i 1 2.077 0.050 0.100 2239.49 0.70 6 0
i 1 2.084 0.050 0.100 2352.99 0.86 6 0
i 1 2.097 0.050 0.100 4142.96 0.86 6 0
i 1 2.111 0.050 0.100 1209.51 0.67 6 0
i 1 2.121 0.050 0.100 1648.39 0.99 6 0
i 1 2.129 0.050 0.100 2664.53 0.43 6 0
i 1 2.135 0.050 0.100 2423.13 0.82 6 0
i 1 2.147 0.050 0.100 1878.80 0.03 6 0
i 1 2.155 0.050 0.100 1920.33 0.50 6 0
i 1 2.157 0.050 0.100 2571.46 0.39 6 0
i 1 2.173 0.050 0.100 1441.24 0.22 6 0
i 1 2.188 0.050 0.100 3161.01 0.41 6 0
i 1 2.208 0.050 0.100 2079.80 0.45 6 0
i 1 2.208 0.050 0.100 3361.41 0.67 6 0
i 1 2.237 0.050 0.100 2806.47 0.45 6 0
i 1 2.274 0.050 0.100 2092.42 0.33 6 0
i 1 2.297 0.050 0.100 3848.12 0.74 6 0
i 1 2.315 0.050 0.100 2018.27 0.02 6 0
i 1 2.418 0.050 0.100 1875.68 0.19 6 0
i 1 2.429 0.050 0.100 2063.31 0.03 6 0
i 1 2.466 0.050 0.100 1484.82 0.01 6 0
i 1 2.482 0.050 0.100 1131.17 0.87 6 0
i 1 2.533 0.050 0.100 1087.88 0.23 6 0
i 1 2.535 0.050 0.100 1520.07 0.55 6 0
i 1 2.535 0.050 0.100 1563.89 0.02 6 0
i 1 2.576 0.050 0.100 1716.13 0.35 6 0
i 1 2.604 0.050 0.100 4083.28 0.77 6 0
i 1 2.608 0.050 0.100 2367.85 0.03 6 0
i 1 2.613 0.050 0.100 3079.00 0.52 6 0
i 1 2.614 0.050 0.100 1767.26 0.35 6 0
i 1 2.622 0.050 0.100 3919.07 0.58 6 0
i 1 2.662 0.050 0.100 2483.81 0.61 6 0
i 1 2.663 0.050 0.100 3448.94 0.23 6 0
i 1 2.666 0.050 0.100 3847.37 0.38 6 0
i 1 2.712 0.050 0.100 1380.56 0.50 6 0
i 1 2.721 0.050 0.100 1633.61 0.63 6 0
i 1 2.740 0.050 0.100 3556.69 0.85 6 0
i 1 2.749 0.050 0.100 1805.97 0.17 6 0
i 1 2.800 0.050 0.100 1686.95 0.07 6 0
i 1 2.843 0.050 0.100 3123.19 0.09 6 0
i 1 2.879 0.050 0.100 1759.28 0.44 6 0
i 1 2.885 0.050 0.100 2226.81 0.22 6 0
i 1 2.938 0.050 0.100 3832.95 0.42 6 0
i 1 2.950 0.050 0.100 1306.79 0.70 6 0
i 1 2.954 0.050 0.100 1437.04 0.95 6 0
i 1 3.009 0.050 0.100 1479.07 0.11 6 0
i 1 3.020 0.050 0.100 1049.56 0.45 6 0
i 1 3.052 0.050 0.100 1674.54 0.21 6 0
i 1 3.078 0.050 0.100 3159.66 0.82 6 0
i 1 3.095 0.050 0.100 2147.91 0.56 6 0
i 1 3.113 0.050 0.100 3574.98 0.74 6 0
i 1 3.128 0.050 0.100 2650.36 0.30 6 0
i 1 3.140 0.050 0.100 2263.39 0.64 6 0
i 1 3.188 0.050 0.100 4036.56 0.70 6 0
i 1 3.195 0.050 0.100 3642.51 0.02 6 0
i 1 3.201 0.050 0.100 1600.31 0.86 6 0
i 1 3.206 0.050 0.100 1102.98 0.82 6 0
i 1 3.242 0.050 0.100 1091.84 0.03 6 0
i 1 3.331 0.050 0.100 1054.82 0.78 6 0
i 1 3.340 0.050 0.100 2307.19 0.17 6 0
i 1 3.361 0.050 0.100 3162.79 0.52 6 0
i 90 0 5.01
e
</CsScore>
</CsoundSynthesizer>
