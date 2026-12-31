<CsoundSynthesizer>
; A signature for the lab of Nakamura and Di Scipio: a few seconds of our own, no quotation. Dr.B & Dr.C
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
       outs tanh((gaL+awL*.28)*1.14), tanh((gaR+awR*.28)*1.14)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.000 2.200 0.260 110.00 0.40 8 0
i 1 0.800 2.000 0.120 1005.03 0.70 1 0
i 1 1.600 1.800 0.200 225.14 0.60 8 0
i 1 2.423 0.050 0.100 695.39 0.46 6 0
i 1 2.552 0.050 0.100 1847.95 0.22 6 0
i 1 2.556 0.050 0.100 917.45 0.86 6 0
i 1 2.560 0.050 0.100 1448.37 0.10 6 0
i 1 2.583 0.050 0.100 837.98 0.67 6 0
i 1 2.618 0.050 0.100 1334.11 0.90 6 0
i 1 2.683 0.050 0.100 768.94 0.11 6 0
i 1 2.711 0.050 0.100 2418.51 0.99 6 0
i 1 2.765 0.050 0.100 530.28 0.08 6 0
i 1 2.775 0.050 0.100 981.43 0.61 6 0
i 1 2.784 0.050 0.100 1072.97 0.32 6 0
i 1 2.816 0.050 0.100 2488.17 0.40 6 0
i 1 2.847 0.050 0.100 1725.10 0.43 6 0
i 1 2.866 0.050 0.100 567.79 0.98 6 0
i 1 2.880 0.050 0.100 734.75 0.28 6 0
i 1 3.071 0.050 0.100 2102.36 0.37 6 0
i 1 3.089 0.050 0.100 2197.18 0.17 6 0
i 1 3.117 0.050 0.100 1470.10 0.09 6 0
i 1 3.213 0.050 0.100 1633.40 0.76 6 0
i 1 3.233 0.050 0.100 957.03 0.14 6 0
i 1 3.268 0.050 0.100 2418.19 0.54 6 0
i 1 3.285 0.050 0.100 543.51 0.42 6 0
i 1 3.290 0.050 0.100 614.34 0.05 6 0
i 1 3.294 0.050 0.100 2320.45 0.42 6 0
i 1 3.311 0.050 0.100 2331.37 0.59 6 0
i 1 3.352 0.050 0.100 692.56 0.63 6 0
i 1 3.367 0.050 0.100 2278.09 0.07 6 0
i 1 3.372 0.050 0.100 538.24 0.08 6 0
i 1 3.401 0.050 0.100 1612.78 0.07 6 0
i 1 3.407 0.050 0.100 980.49 0.17 6 0
i 1 3.411 0.050 0.100 653.36 0.09 6 0
i 1 3.444 0.050 0.100 691.69 0.61 6 0
i 1 3.451 0.050 0.100 1085.69 0.40 6 0
i 1 3.491 0.050 0.100 666.17 0.27 6 0
i 1 3.492 0.050 0.100 533.40 0.06 6 0
i 1 3.500 0.050 0.100 560.96 0.37 6 0
i 1 3.510 0.050 0.100 559.03 0.38 6 0
i 1 3.557 0.050 0.100 1257.53 0.30 6 0
i 1 3.602 0.050 0.100 690.02 0.84 6 0
i 1 3.613 0.050 0.100 1359.28 0.77 6 0
i 1 3.666 0.050 0.100 1086.95 0.73 6 0
i 1 3.670 0.050 0.100 2435.80 0.24 6 0
i 1 3.688 0.050 0.100 1822.88 0.88 6 0
i 1 3.705 0.050 0.100 1678.48 0.10 6 0
i 1 3.706 0.050 0.100 1035.03 0.09 6 0
i 1 3.794 0.050 0.100 973.19 0.75 6 0
i 1 3.811 0.050 0.100 545.19 0.78 6 0
i 1 3.839 0.050 0.100 890.43 0.43 6 0
i 1 3.854 0.050 0.100 1169.60 0.71 6 0
i 1 3.857 0.050 0.100 722.48 0.89 6 0
i 1 3.960 0.050 0.100 528.73 0.50 6 0
i 1 3.983 0.050 0.100 571.73 0.38 6 0
i 1 4.000 0.050 0.100 1262.02 0.52 6 0
i 1 4.017 0.050 0.100 596.31 0.55 6 0
i 1 4.032 0.050 0.100 627.21 0.60 6 0
i 1 4.094 0.050 0.100 548.18 0.99 6 0
i 1 4.125 0.050 0.100 571.17 0.56 6 0
i 1 4.140 0.050 0.100 928.40 0.14 6 0
i 1 4.175 0.050 0.100 1324.94 0.02 6 0
i 1 4.191 0.050 0.100 2628.35 0.12 6 0
i 90 0 5.84
e
</CsScore>
</CsoundSynthesizer>
