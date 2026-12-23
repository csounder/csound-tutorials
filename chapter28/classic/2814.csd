<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2814.csd: VPVOC with TABLESEG
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr  2814       ; ONE SPECTRAL ENVELOPE BECOMES ANOTHER
iend      =      p4
ktime     line   0, p3, iend
          tableseg p5, p3, p6
asig      vpvoc  ktime, 1, "violin.pvx"
          outall asig*1
          endin
</CsInstruments>
<CsScore>
f2   0  512   7 1 512 1    ; all ones
f3   0  512   7 0 512 0    ; all zeros
f4   0  512   5 1 512 .001 ; lowpass
f5   0  512   7 .001 512 1 ; highpass

; FADES OUT
; ins   strt  dur  srcdur  table1  table2
i 2814  0     6    1       2       3

; FROM LOWPASS TO HIGHPASS
; ins   strt  dur  srcdur  table1  table2
i 2814  6.2   6    1       4       5
</CsScore>
</CsoundSynthesizer>
