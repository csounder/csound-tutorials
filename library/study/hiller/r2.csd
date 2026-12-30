<CsoundSynthesizer>
; Each voice alone follows the rules of melody. 127 tones were thrown away. Dr.B & Dr.C, Dr.B's Csound Instrument Library, 2026. After Hiller and Isaacson, 1956
; The strings are samples from a General MIDI SoundFont: put sf_GMbank.sf2 next to this file
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giSF   sfload "sf_GMbank.sf2"
gi1    sfpreset 40, 0, giSF, 40
gi2    sfpreset 41, 0, giSF, 41
gi3    sfpreset 42, 0, giSF, 42
gaL    init 0
gaR    init 0

instr 1                              ; one player of the quartet
aL, aR sfplay3 75, p4, 1, 1, p7
aenv   linsegr 0, .03, 1, p3-.05, 1, .18, 0
asig   = (aL+aR)/65536*aenv*p5*p8*3.4
a1, a2 pan2 asig, p6
gaL    = gaL+a1
gaR    = gaR+a2
endin

instr 90                             ; the room, and out
aL, aR reverbsc gaL, gaR, .82, 8000
       outs gaL+aL*.25, gaR+aR*.25
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.05 0.62 65 .5 0.25 40 1.02
i 1 0.05 0.62 64 .5 0.42 40 1.02
i 1 0.05 0.62 53 .5 0.6 41 1.1
i 1 0.05 0.62 55 .5 0.78 42 0.98
i 1 0.65 0.62 69 .5 0.25 40 1.02
i 1 0.65 0.62 59 .5 0.42 40 1.02
i 1 0.65 0.62 65 .5 0.6 41 1.1
i 1 0.65 0.62 59 .5 0.78 42 0.98
i 1 1.25 0.62 64 .5 0.25 40 1.02
i 1 1.25 0.62 60 .5 0.42 40 1.02
i 1 1.25 0.62 62 .5 0.6 41 1.1
i 1 1.25 0.62 59 .5 0.78 42 0.98
i 1 1.85 0.62 72 .5 0.25 40 1.02
i 1 1.85 0.62 67 .5 0.42 40 1.02
i 1 1.85 0.62 65 .5 0.6 41 1.1
i 1 1.85 0.62 60 .5 0.78 42 0.98
i 1 2.45 0.62 69 .5 0.25 40 1.02
i 1 2.45 0.62 64 .5 0.42 40 1.02
i 1 2.45 0.62 57 .5 0.6 41 1.1
i 1 2.45 0.62 48 .5 0.78 42 0.98
i 1 3.05 0.62 76 .5 0.25 40 1.02
i 1 3.05 0.62 62 .5 0.42 40 1.02
i 1 3.05 0.62 60 .5 0.6 41 1.1
i 1 3.05 0.62 50 .5 0.78 42 0.98
i 1 3.65 0.62 74 .5 0.25 40 1.02
i 1 3.65 0.62 69 .5 0.42 40 1.02
i 1 3.65 0.62 62 .5 0.6 41 1.1
i 1 3.65 0.62 48 .5 0.78 42 0.98
i 1 4.25 0.62 67 .5 0.25 40 1.02
i 1 4.25 0.62 67 .5 0.42 40 1.02
i 1 4.25 0.62 60 .5 0.6 41 1.1
i 1 4.25 0.62 57 .5 0.78 42 0.98
i 1 4.85 0.62 69 .5 0.25 40 1.02
i 1 4.85 0.62 64 .5 0.42 40 1.02
i 1 4.85 0.62 62 .5 0.6 41 1.1
i 1 4.85 0.62 55 .5 0.78 42 0.98
i 1 5.45 0.62 74 .5 0.25 40 1.02
i 1 5.45 0.62 67 .5 0.42 40 1.02
i 1 5.45 0.62 53 .5 0.6 41 1.1
i 1 5.45 0.62 55 .5 0.78 42 0.98
i 1 6.05 0.62 71 .5 0.25 40 1.02
i 1 6.05 0.62 59 .5 0.42 40 1.02
i 1 6.05 0.62 55 .5 0.6 41 1.1
i 1 6.05 0.62 48 .5 0.78 42 0.98
i 1 6.65 2.2 74 .5 0.25 40 1.02
i 1 6.65 2.2 62 .5 0.42 40 1.02
i 1 6.65 2.2 62 .5 0.6 41 1.1
i 1 6.65 2.2 52 .5 0.78 42 0.98
i 90 0 10.7
</CsScore>
</CsoundSynthesizer>
