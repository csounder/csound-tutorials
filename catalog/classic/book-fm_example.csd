<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-fm_example.csd: FM Science Fiction Voice
; Erik Spjut. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     11                   ; FM SCI-FI VOICE EXAMPLE
a1        soundin   "hamlet.aif"
a1        =         a1*32768
a3        line      0, p3, 0.4           ; MODULATION INDEX
a2        oscil     10000, 256-a3*a1, 1  ; MODULATE
          outall    a2/11703
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; SINE TABLE
i 11 0 22
</CsScore>
</CsoundSynthesizer>
