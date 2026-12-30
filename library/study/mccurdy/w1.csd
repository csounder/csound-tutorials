<CsoundSynthesizer>
; The brightness wanders
; Study Room Iain McCurdy, Dr.B's Csound Instrument Library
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
giCos ftgen 0, 0, 65536, 11, 1
seed 41
instr 1                              ; one tone. Only one of its four numbers wanders
kmul = rspline:k(.08, .93, .35, .9)
kdet = 0
kamp = .6
kpan = .5
asig = gbuzz(kamp, cpsmidinn(p4+kdet), 40, 1, kmul, giCos)*linseg:a(0, 1, .3, p3-2.5, .3, 1.5, 0)
aL, aR pan2 asig, kpan
gaL  = gaL+aL
gaR  = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.85, 7000
       outs tanh((gaL+awL*0.2)*1.15), tanh((gaR+awR*0.2)*1.15)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 .1 10 43
i 1 .5 9.6 50
i 90 0 11
e
</CsScore>
</CsoundSynthesizer>
