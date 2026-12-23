<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2012.csd: A Sci-Fi Voice with Amplitude Modulation
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2012              ; AM SCI-FI VOICE EXAMPLE
afmod     expseg    8000, p3, 40      ; VARY CARRIER FREQUENCY
a1        soundin   "Hamlet.aif"
a2        oscil     1, afmod, 1       ; GENERATE CARRIER
          outall    a1*a2*.98         ; MODULATE
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins   strt  dur
i 2012  0     22
</CsScore>
</CsoundSynthesizer>
