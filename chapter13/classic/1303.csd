<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1303.csd: A 220 Hz Sine Tone, the Source for the First Examples
; Allan S. C. Lee. From The Csound Book, chapter 13. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1303                 ; 220 HZ SINE TONE
a1        oscil     .6, 220, 1, 0
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  524288 10 1 ; sine

; ins   strt  dur
i 1303  0     10
</CsScore>
</CsoundSynthesizer>
