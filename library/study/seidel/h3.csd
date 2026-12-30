<CsoundSynthesizer>
; The third out of four fifths, 81/64: 240 and 303.75 Hz
; Study Room Dave Seidel, Dr.B's Csound Instrument Library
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
giw    ftgen 1, 0, 65537, 10, 1, .6, .5, .42, .36, .3, .2, .12
instr 1                              ; a long tone with eight partials. p4 frequency, p5 loudness, p6 left and right
asig   poscil3 linseg:a(0, 1.5, 1, p3-3, 1, 1.5, 0)*p5, p4, 1
asig   butterlp asig, 2600
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.12)*0.62), tanh((gaR+awR*0.12)*0.62)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.1 11 240 .3 .42
i 1 2.1 9 303.7500 .3 .58
i 90 0 13.5
e
</CsScore>
</CsoundSynthesizer>
