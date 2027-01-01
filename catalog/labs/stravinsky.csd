<CsoundSynthesizer>
; A signature for the lab of Igor Stravinsky: a few seconds of our own, no quotation. Dr.B & Dr.C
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
       outs tanh((gaL+awL*.28)*0.66), tanh((gaR+awR*.28)*0.66)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.000 0.120 0.170 82.41 0.50 5 1
i 1 0.000 0.120 0.170 123.47 0.50 5 1
i 1 0.000 0.120 0.170 164.81 0.50 5 1
i 1 0.000 0.120 0.170 185.00 0.50 5 1
i 1 0.000 0.120 0.170 233.08 0.50 5 1
i 1 0.170 0.120 0.170 82.41 0.50 5 1
i 1 0.170 0.120 0.170 123.47 0.50 5 1
i 1 0.170 0.120 0.170 164.81 0.50 5 1
i 1 0.170 0.120 0.170 185.00 0.50 5 1
i 1 0.170 0.120 0.170 233.08 0.50 5 1
i 1 0.340 0.120 0.170 82.41 0.50 5 1
i 1 0.340 0.120 0.170 123.47 0.50 5 1
i 1 0.340 0.120 0.170 164.81 0.50 5 1
i 1 0.340 0.120 0.170 185.00 0.50 5 1
i 1 0.340 0.120 0.170 233.08 0.50 5 1
i 1 0.510 0.120 0.360 82.41 0.50 5 1
i 1 0.510 0.120 0.360 123.47 0.50 5 1
i 1 0.510 0.120 0.360 164.81 0.50 5 1
i 1 0.510 0.120 0.360 185.00 0.50 5 1
i 1 0.510 0.120 0.360 233.08 0.50 5 1
i 5 0.510 0.250 0.500 60.00 0.50 0 0
i 1 0.680 0.120 0.170 82.41 0.50 5 1
i 1 0.680 0.120 0.170 123.47 0.50 5 1
i 1 0.680 0.120 0.170 164.81 0.50 5 1
i 1 0.680 0.120 0.170 185.00 0.50 5 1
i 1 0.680 0.120 0.170 233.08 0.50 5 1
i 1 0.850 0.120 0.360 82.41 0.50 5 1
i 1 0.850 0.120 0.360 123.47 0.50 5 1
i 1 0.850 0.120 0.360 164.81 0.50 5 1
i 1 0.850 0.120 0.360 185.00 0.50 5 1
i 1 0.850 0.120 0.360 233.08 0.50 5 1
i 5 0.850 0.250 0.500 60.00 0.50 0 0
i 1 1.020 0.120 0.170 82.41 0.50 5 1
i 1 1.020 0.120 0.170 123.47 0.50 5 1
i 1 1.020 0.120 0.170 164.81 0.50 5 1
i 1 1.020 0.120 0.170 185.00 0.50 5 1
i 1 1.020 0.120 0.170 233.08 0.50 5 1
i 1 1.190 0.120 0.170 82.41 0.50 5 1
i 1 1.190 0.120 0.170 123.47 0.50 5 1
i 1 1.190 0.120 0.170 164.81 0.50 5 1
i 1 1.190 0.120 0.170 185.00 0.50 5 1
i 1 1.190 0.120 0.170 233.08 0.50 5 1
i 1 1.360 0.120 0.170 82.41 0.50 5 1
i 1 1.360 0.120 0.170 123.47 0.50 5 1
i 1 1.360 0.120 0.170 164.81 0.50 5 1
i 1 1.360 0.120 0.170 185.00 0.50 5 1
i 1 1.360 0.120 0.170 233.08 0.50 5 1
i 1 1.530 0.120 0.170 82.41 0.50 5 1
i 1 1.530 0.120 0.170 123.47 0.50 5 1
i 1 1.530 0.120 0.170 164.81 0.50 5 1
i 1 1.530 0.120 0.170 185.00 0.50 5 1
i 1 1.530 0.120 0.170 233.08 0.50 5 1
i 1 1.700 0.120 0.360 82.41 0.50 5 1
i 1 1.700 0.120 0.360 123.47 0.50 5 1
i 1 1.700 0.120 0.360 164.81 0.50 5 1
i 1 1.700 0.120 0.360 185.00 0.50 5 1
i 1 1.700 0.120 0.360 233.08 0.50 5 1
i 5 1.700 0.250 0.500 60.00 0.50 0 0
i 1 1.870 0.120 0.170 82.41 0.50 5 1
i 1 1.870 0.120 0.170 123.47 0.50 5 1
i 1 1.870 0.120 0.170 164.81 0.50 5 1
i 1 1.870 0.120 0.170 185.00 0.50 5 1
i 1 1.870 0.120 0.170 233.08 0.50 5 1
i 1 2.040 0.120 0.170 82.41 0.50 5 1
i 1 2.040 0.120 0.170 123.47 0.50 5 1
i 1 2.040 0.120 0.170 164.81 0.50 5 1
i 1 2.040 0.120 0.170 185.00 0.50 5 1
i 1 2.040 0.120 0.170 233.08 0.50 5 1
i 1 2.210 0.120 0.360 82.41 0.50 5 1
i 1 2.210 0.120 0.360 123.47 0.50 5 1
i 1 2.210 0.120 0.360 164.81 0.50 5 1
i 1 2.210 0.120 0.360 185.00 0.50 5 1
i 1 2.210 0.120 0.360 233.08 0.50 5 1
i 5 2.210 0.250 0.500 60.00 0.50 0 0
i 1 2.380 0.120 0.170 82.41 0.50 5 1
i 1 2.380 0.120 0.170 123.47 0.50 5 1
i 1 2.380 0.120 0.170 164.81 0.50 5 1
i 1 2.380 0.120 0.170 185.00 0.50 5 1
i 1 2.380 0.120 0.170 233.08 0.50 5 1
i 1 2.550 0.120 0.170 82.41 0.50 5 1
i 1 2.550 0.120 0.170 123.47 0.50 5 1
i 1 2.550 0.120 0.170 164.81 0.50 5 1
i 1 2.550 0.120 0.170 185.00 0.50 5 1
i 1 2.550 0.120 0.170 233.08 0.50 5 1
i 90 0 4.27
e
</CsScore>
</CsoundSynthesizer>
