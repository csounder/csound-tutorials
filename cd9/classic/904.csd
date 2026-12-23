<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 904.csd: Tutorials 3 and 4: P-Fields
; Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     904
asig      oscili    p4, p5, 1         ; p4 IS THE AMPLITUDE AND p5 THE PITCH
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; ins  strt  dur  amp  cps
i 904  0     3    .15  500
i 904  1     2    .06  750
i 904  2     2    .21  100
i 904  2.5   3    .15  4000
</CsScore>
</CsoundSynthesizer>
