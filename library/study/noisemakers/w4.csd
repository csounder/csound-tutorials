<CsoundSynthesizer>
; Strings on the overtones of one low tone, all at once. After an idea of Glenn Branca
; Study Room The Artists of Noise, Dr.B's Csound Instrument Library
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
instr 1                              ; a string that is struck again and again. p4 loudness, p5 the number of the overtone, p6 strokes per second, p7 place
kdens  = p6
kamp   linseg 0, p3*.5, 1, p3*.4, 1, p3*.1, 0
atr    mpulse .9, 1/p6, rnd(.2)
an     rand .5, .001+rnd(.998), 1
aex    = an*follow2(atr, .0005, .006)*9
icps   = 41.2*p5
asig   streson aex, icps, .985
asig   = tanh(asig*3)
asig   butterlp asig, 5200
asig   = asig*kamp*p4
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.25)*1), tanh((gaR+awR*0.25)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.0 24.0 0.2 2 7.47 0.15
i 1 0.9 23.1 0.2 4 8.45 0.07
i 1 1.8 22.2 0.2 3 8.11 0.37
i 1 2.7 21.3 0.2 6 6.67 0.51
i 1 3.6 20.4 0.13 8 6.61 0.43
i 1 4.5 19.5 0.13 9 6.71 0.09
i 1 5.4 18.6 0.2 7 7.77 0.83
i 1 6.3 17.7 0.13 12 6.87 0.22
i 1 7.2 16.8 0.13 14 8.38 0.95
i 1 8.1 15.9 0.13 11 8.23 0.40
i 1 9.0 15.0 0.13 16 9.43 0.05
i 1 9.9 14.1 0.13 18 9.08 0.29
i 1 10.8 13.2 0.13 13 6.93 0.12
i 1 11.7 12.3 0.13 22 7.43 0.82
i 90 0 26
e
</CsScore>
</CsoundSynthesizer>
