<CsoundSynthesizer>
; The shadow stands still, in front of you, to the left
; Study Room Boulez, Dr.B's Csound Instrument Library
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
gisin  ftgen 1, 0, 8192, 10, 1
instr 1                              ; a clarinet that is computed: a tube with a reed. p4 key, p5 loudness, p6 .. p7 place at the beginning and at the end in degrees, 0 in front, 180 behind, p8 how many loudspeakers sound together
ihz    = cpsmidinn(p4)
kenv   linseg 0, .04, 1, max(p3-.1, .01), .85, .06, 0
a1     wgclar .5, ihz, -.3, .06, .08, .12, 5.1, .06, 1, 60
asig   = dcblock2(a1)*kenv*p5
ki     = 0
kang   line p6, p3, p7
aL     = 0
aR     = 0
kn     = 0
while kn < p8 do                     ; six loudspeakers stand around you, 60 degrees apart
 ka    = (kang+kn*60)*$M_PI/180
 kpan  = .5+.48*sin(ka)
 kfr   = .5+.5*cos(ka)
 aL    = aL+asig*sqrt(1-kpan)*(.55+.45*kfr)
 aR    = aR+asig*sqrt(kpan)*(.55+.45*kfr)
 kn    = kn+1
od
kfront = (p8 == 1 ? .5+.5*cos(kang*$M_PI/180) : .7)
aL     tone aL, 800+6000*kfront      ; what comes from behind is darker
aR     tone aR, 800+6000*kfront
gaL    = gaL+aL/sqrt(p8)
gaR    = gaR+aR/sqrt(p8)
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.85, 7000
       outs tanh((gaL+awL*0.3)*0.68), tanh((gaR+awR*0.3)*0.68)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.100 0.540 60 0.9 -60.0 -60.0 1
i 1 0.600 0.217 61 0.75 -60.0 -60.0 1
i 1 0.770 0.217 67 0.75 -60.0 -60.0 1
i 1 0.940 0.697 66 0.9 -60.0 -60.0 1
i 1 1.600 0.217 74 0.75 -60.0 -60.0 1
i 1 1.770 0.373 73 0.75 -60.0 -60.0 1
i 1 2.100 0.932 65 0.9 -60.0 -60.0 1
i 1 3.000 0.217 63 0.75 -60.0 -60.0 1
i 1 3.170 0.217 64 0.75 -60.0 -60.0 1
i 1 3.340 0.217 70 0.75 -60.0 -60.0 1
i 1 3.510 0.736 69 0.9 -60.0 -60.0 1
i 1 4.210 0.295 77 0.75 -60.0 -60.0 1
i 1 4.460 0.217 76 0.75 -60.0 -60.0 1
i 1 4.630 1.030 68 0.9 -60.0 -60.0 1
i 1 5.630 0.217 59 0.75 -60.0 -60.0 1
i 1 5.800 0.217 60 0.75 -60.0 -60.0 1
i 1 5.970 0.217 66 0.75 -60.0 -60.0 1
i 1 6.140 0.540 65 0.9 -60.0 -60.0 1
i 1 6.640 0.217 73 0.75 -60.0 -60.0 1
i 1 6.810 0.217 72 0.75 -60.0 -60.0 1
i 1 6.980 0.834 78 0.9 -60.0 -60.0 1
i 1 7.780 0.373 70 0.75 -60.0 -60.0 1
i 1 8.110 0.373 71 0.75 -60.0 -60.0 1
i 1 8.440 1.324 62 0.9 -60.0 -60.0 1
i 90 0 12.84
e
</CsScore>
</CsoundSynthesizer>
