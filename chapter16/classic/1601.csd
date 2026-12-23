<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1601.csd: Filtered White Noise
; John ffitch. From The Csound Book, chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1601               ; FILTERED NOISE WITH "DECLICKING" ENVELOPE
kband     line      p5, p3, p6
aenv      linseg    0, p3*.01, 1, p3*.8, .6, p3*.1, 0
a1        rand      p4
abp       butterbp  a1, 333, kband
          outall    abp*aenv
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  amp  band1  band2
i 1601  0     7    0.9  0      666
</CsScore>
</CsoundSynthesizer>
