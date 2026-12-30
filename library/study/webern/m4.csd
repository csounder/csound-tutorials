<CsoundSynthesizer>
; After the middle something new comes, out of the same tones
; Study Room Webern, Dr.B's Csound Instrument Library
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
instr 1                              ; a harp: a string and its body. p4 key, p5 loudness, p6 left and right
ihz    = cpsmidinn(p4)
a1     pluck 1, ihz, ihz, 0, 1
a1     butterlp a1, 2600+2200*p5
a2     poscil .35, ihz
asig   = (a1*.8+a2*expseg:a(1, 1.4, .02))*p5*linseg:a(0, .003, 1, max(p3-.2, .01), 1, .19, 0)
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                              ; a muted horn, by frequency modulation
ihz    = cpsmidinn(p4)
kenv   linseg 0, .06, 1, max(p3-.2, .01), .8, .14, 0
a1     foscili .6, ihz, 1, 1, .3+1.5*kenv*p5
asig   = butterlp:a(a1, 1800)*kenv*p5
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.85, 7000
       outs tanh((gaL+awL*0.3)*0.66), tanh((gaR+awR*0.3)*0.66)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 2 0.100 0.520 69 0.5 0.68
i 1 0.520 1.110 80 0.8 0.35
i 1 0.940 1.110 67 0.45 0.35
i 2 1.150 0.730 66 0.6 0.68
i 1 1.990 1.110 77 0.4 0.35
i 1 2.200 1.110 76 0.7 0.35
i 2 2.830 0.940 58 0.5 0.68
i 1 3.670 1.110 73 0.9 0.35
i 1 4.090 1.110 72 0.4 0.35
i 2 4.300 0.520 63 0.55 0.68
i 1 4.720 1.110 74 0.75 0.35
i 2 5.140 0.520 71 0.5 0.68
i 1 5.560 1.740 67 0.4 0.35
i 1 6.400 1.110 76 0.8 0.35
i 2 6.820 0.310 81 0.5 0.68
i 2 7.240 0.520 46 0.55 0.68
i 2 7.660 0.310 74 0.6 0.68
i 1 8.290 1.530 77 0.75 0.35
i 1 9.130 1.320 80 0.4 0.35
i 2 9.550 0.520 66 0.5 0.68
i 1 9.970 1.110 63 0.9 0.35
i 2 10.180 0.310 71 0.5 0.68
i 1 10.600 1.110 72 0.45 0.35
i 1 10.810 1.110 73 0.7 0.35
i 90 0 13.92
e
</CsScore>
</CsoundSynthesizer>
