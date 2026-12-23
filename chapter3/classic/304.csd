<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 304.csd: Two Notes That Add Up to Too Much
; John ffitch. From The Csound Book, chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     306
a1        oscil     p4, 440, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur  amp
i 306  0     6    .6
i 306  0     6    .6
</CsScore>
</CsoundSynthesizer>
