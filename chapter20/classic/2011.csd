<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2011.csd: A Sci-Fi Voice with Frequency Modulation
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2011              ; FM SCI-FI VOICE EXAMPLE
a1        soundin   "Hamlet.aif"
a3        line      0, p3, .4*32768   ; MODULATION INDEX
a2        oscil     .3, 256-a3*a1, 1  ; MODULATE
          outall    a2
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins   strt  dur
i 2011  0     22
</CsScore>
</CsoundSynthesizer>
