<CsoundSynthesizer>
; White noise behind a slit that moves. After an idea of Joji Yuasa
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
instr 1                              ; p4 loudness, p5 to p7 three pitches, p8 how wide, p9 place
kfr    expseg p5, p3*.55, p6, p3*.45, p7
asig   rand .5, .001+rnd(.998), 1
asig   butterbp asig, kfr, kfr*p8
asig   butterbp asig, kfr, kfr*p8
aenv   linseg 0, p3*.35, 1, p3*.3, .8, p3*.35, 0
asig   = asig*aenv*p4*sqrt(1/p8)
aL, aR pan2 asig, p9
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.88, 7000
       outs tanh((gaL+awL*0.35)*1.9), tanh((gaR+awR*0.35)*1.9)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0 9 .8 300 2600 900 .07 .3
i 1 4 9 .7 5200 1400 3100 .05 .75
i 1 9 10 .8 180 420 7000 .12 .5
i 1 14 9 .6 2200 2250 640 .03 .2
i 1 16 8 .5 900 3300 3200 .03 .85
i 90 0 27
e
</CsScore>
</CsoundSynthesizer>
