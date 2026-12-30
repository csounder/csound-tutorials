<CsoundSynthesizer>
; One G. The electronics begin after 2.4 seconds. Dr.B & Dr.C, Dr.B's Csound Instrument Library, 2026
; The piano is a sample from a SoundFont: put sf_GrandPiano.sf2 next to this file
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giSF   sfload "sf_GrandPiano.sf2"
giPno  sfpreset 0, 0, giSF, 0
giCos  ftgen 0, 0, 16384, 11, 1
gaL    init 0
gaR    init 0

instr 1                              ; the piano: it can only die away
aL, aR sfplay3 100, 67, .6, cpsmidinn(67)/cpsmidinn(67), giPno
aL     = aL/32768*5
aR     = aR/32768*5
aenv   linseg 1, p3-.3, 1, .3, 0
gaL    = gaL+aL*aenv
gaR    = gaR+aR*aenv
endin

instr 2                              ; the electronics: they begin inside the piano, and then they do what it cannot
ihz    = cpsmidinn(67)
kenv   transeg 0, .9, 2, .16, p3-1.1, 2.4, .85, .2, -3, 0
kbri   = .15+kenv*1.1                ; louder is also brighter, as with a real instrument
kvib   poscil kenv*.0025, 5.1
a1     gbuzz .5, ihz*(1+kvib), 14, 1, limit(kbri*.75, .1, .82), giCos
a2     gbuzz .5, ihz*1.0016*(1+kvib), 14, 1, limit(kbri*.72, .1, .8), giCos
gaL    = gaL+a1*kenv*.95
gaR    = gaR+a2*kenv*.95
endin

instr 90                             ; the room, and out
aL, aR reverbsc gaL, gaR, .8, 7000
       outs tanh(gaL+aL*.16), tanh(gaR+aR*.16)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1  0    6
i 2  2.4  3.80
i 90 0    8
e
</CsScore>
</CsoundSynthesizer>
