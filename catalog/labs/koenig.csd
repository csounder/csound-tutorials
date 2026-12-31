<CsoundSynthesizer>
; A signature for the lab of Gottfried Michael Koenig: a few seconds of our own, no quotation. Dr.B & Dr.C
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
       outs tanh((gaL+awL*.28)*0.79), tanh((gaR+awR*.28)*0.79)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.000 0.220 0.260 286.96 0.62 2 0
i 1 0.070 0.220 0.260 1300.70 0.85 8 0
i 1 0.140 0.220 0.260 311.38 0.09 1 0
i 1 0.210 0.220 0.260 1320.72 0.33 9 0
i 1 0.280 0.220 0.260 336.20 0.56 2 0
i 1 0.350 0.220 0.260 1334.37 0.80 8 0
i 1 0.420 0.220 0.260 361.18 0.03 1 0
i 1 0.490 0.220 0.260 1341.46 0.27 9 0
i 1 0.560 0.220 0.260 386.10 0.51 2 0
i 1 0.630 0.220 0.260 1341.87 0.74 8 0
i 1 0.700 0.220 0.260 410.68 0.98 1 0
i 1 0.770 0.220 0.260 1335.61 0.21 9 0
i 1 0.840 0.220 0.260 434.66 0.45 2 0
i 1 0.910 0.220 0.260 1322.76 0.69 8 0
i 1 0.980 0.220 0.260 457.74 0.92 1 0
i 1 1.050 0.220 0.260 1303.52 0.16 9 0
i 1 1.120 0.220 0.260 479.65 0.40 2 0
i 1 1.190 0.220 0.260 1278.16 0.63 8 0
i 1 1.260 0.220 0.260 500.11 0.87 1 0
i 1 1.330 0.220 0.260 1247.07 0.10 9 0
i 1 1.400 0.220 0.260 518.85 0.34 2 0
i 1 1.470 0.220 0.260 229.83 0.58 8 0
i 1 1.540 0.220 0.260 535.62 0.81 1 0
i 1 1.610 0.220 0.260 252.29 0.05 9 0
i 1 1.680 0.220 0.260 550.17 0.28 2 0
i 1 1.750 0.220 0.260 275.55 0.52 8 0
i 1 1.820 0.220 0.260 562.31 0.76 1 0
i 1 1.890 0.220 0.260 299.47 0.99 9 0
i 1 1.960 0.220 0.260 571.85 0.23 2 0
i 1 2.030 0.220 0.260 323.85 0.46 8 0
i 1 2.100 0.220 0.260 578.67 0.70 1 0
i 1 2.170 0.220 0.260 348.46 0.94 9 0
i 1 2.240 0.220 0.260 582.65 0.17 2 0
i 1 2.310 0.220 0.260 373.08 0.41 8 0
i 1 2.380 0.220 0.260 583.74 0.64 1 0
i 1 2.450 0.220 0.260 397.46 0.88 9 0
i 1 2.520 0.220 0.260 581.93 0.12 2 0
i 1 2.590 0.220 0.260 421.32 0.35 8 0
i 1 2.660 0.220 0.260 577.23 0.59 1 0
i 1 2.730 0.220 0.260 444.39 0.82 9 0
i 1 2.800 0.220 0.260 569.73 0.06 2 0
i 1 2.870 0.220 0.260 466.39 0.30 8 0
i 1 2.940 0.220 0.260 559.52 0.53 1 0
i 1 3.010 0.220 0.260 487.04 0.77 9 0
i 1 3.080 0.220 0.260 546.76 0.01 2 0
i 1 3.150 0.220 0.260 506.08 0.24 8 0
i 1 3.220 0.220 0.260 531.64 0.48 1 0
i 1 3.350 1.300 0.340 523.25 0.50 8 0
i 90 0 6.25
e
</CsScore>
</CsoundSynthesizer>
