<CsoundSynthesizer>
; One flute, two lines. The distance between them: 12 semitones. Dr.B & Dr.C, Dr.B's Csound Instrument Library, 2026
; The flute is a sample from a General MIDI SoundFont: put sf_GMbank.sf2 next to this file
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giSF   sfload "sf_GMbank.sf2"
giFl   sfpreset 73, 0, giSF, 0
gaL    init 0
gaR    init 0

instr 1                              ; a short tone of the flute
aL, aR sfplay3 int(90*p5), p4, 1, 1, giFl
aenv   linseg 0, .012, 1, p3-.05, .8, .038, 0
asig   = (aL+aR)/65536*aenv*p5*6
gaL    = gaL+asig
gaR    = gaR+asig
endin

instr 90                             ; the room, and out
aL, aR reverbsc gaL, gaR, .72, 7000
       outs tanh(gaL+aL*.2), tanh(gaR+aR*.2)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.050 .15 73 0.78
i 1 0.195 .15 61 0.7
i 1 0.340 .15 75 0.78
i 1 0.485 .15 61 0.7
i 1 0.630 .15 76 0.78
i 1 0.775 .15 62 0.7
i 1 0.920 .15 73 0.78
i 1 1.065 .15 62 0.7
i 1 1.210 .15 78 0.78
i 1 1.355 .15 61 0.7
i 1 1.500 .15 76 0.78
i 1 1.645 .15 61 0.7
i 1 1.790 .15 80 0.78
i 1 1.935 .15 59 0.7
i 1 2.080 .15 78 0.78
i 1 2.225 .15 59 0.7
i 1 2.370 .15 76 0.78
i 1 2.515 .15 61 0.7
i 1 2.660 .15 75 0.78
i 1 2.805 .15 61 0.7
i 1 2.950 .15 78 0.78
i 1 3.095 .15 62 0.7
i 1 3.240 .15 73 0.78
i 1 3.385 .15 62 0.7
i 1 3.530 .15 71 0.78
i 1 3.675 .15 61 0.7
i 1 3.820 .15 73 0.78
i 1 3.965 .15 59 0.7
i 1 4.110 .15 76 0.78
i 1 4.255 .15 60 0.7
i 1 4.400 .15 75 0.78
i 1 4.545 .15 61 0.7
i 90 0 7
e
</CsScore>
</CsoundSynthesizer>
