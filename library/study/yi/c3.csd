<CsoundSynthesizer>
; A rhythm of one bar, four times
; Study Room Dr.B & Dr.C, Dr.B's Csound Instrument Library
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
instr 1                              ; two pieces of wood
aenv  = expseg:a(1, .05, .1, .25, .001)
asig  = (poscil(.5, 2350)+poscil(.2, 3610))*aenv
gaL   = gaL+asig*.6
gaR   = gaR+asig*.45
endin
instr 2                              ; a foot, very softly
asig  = poscil(.35*expon:k(1, p3, .01), 95)
gaL   = gaL+asig*.4
gaR   = gaR+asig*.5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.7, 7000
       outs tanh((gaL+awL*0.1)*1.9), tanh((gaR+awR*0.1)*1.9)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 2 0.2000 .06
i 1 0.2000 .3
i 1 0.6687 .3
i 2 0.8250 .06
i 1 1.1375 .3
i 2 1.4500 .06
i 1 1.4500 .3
i 1 1.9187 .3
i 2 2.0750 .06
i 1 2.3875 .3
i 2 2.7000 .06
i 1 2.7000 .3
i 1 3.1688 .3
i 2 3.3250 .06
i 1 3.6375 .3
i 2 3.9500 .06
i 1 3.9500 .3
i 1 4.4188 .3
i 2 4.5750 .06
i 1 4.8875 .3
i 2 5.2000 .06
i 1 5.2000 .3
i 1 5.6688 .3
i 2 5.8250 .06
i 1 6.1375 .3
i 2 6.4500 .06
i 1 6.4500 .3
i 1 6.9188 .3
i 2 7.0750 .06
i 1 7.3875 .3
i 2 7.7000 .06
i 1 7.7000 .3
i 1 8.1687 .3
i 2 8.3250 .06
i 1 8.6375 .3
i 2 8.9500 .06
i 1 8.9500 .3
i 1 9.4187 .3
i 2 9.5750 .06
i 1 9.8875 .3
i 90 0 11
e
</CsScore>
</CsoundSynthesizer>
