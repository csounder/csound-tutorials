<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-am_example.csd: AM Science Fiction Voice
; Erik Spjut. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     12            ; AM SCI-FI VOICE EXAMPLE
afmod     expseg    8000, p3, 40  ; VARY CARRIER FREQUENCY
a1        soundin   "hamlet.aif"
a2        oscil     1, afmod, 1   ; GENERATE CARRIER
          outall    a1*a2         ; MODULATE
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; SINE TABLE
i 12 0 22
e
</CsScore>
</CsoundSynthesizer>
