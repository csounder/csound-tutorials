<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1602.csd: Chorusing with a Gaussian Blur
; John ffitch. From The Csound Book, chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1602               ; ADDITIVE WITH "GAUSSIAN" FREQUENCY DEVIATION
          setksmps  8                  ; NEW RANDOM VALUES 5512 TIMES A SECOND
k1        gauss     p5
k2        gauss     p6
a1        oscili    p4/2, 333, 1
a2        oscili    p4/2, 333+k1, 1
a3        oscili    p4/2, 333+k2, 1
          outch     1, a1+a2, 2, a1+a3
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine

; ins   strt  dur  amp   blurL  blurR
i 1602  0     2    0.3   33     33
i 1602  +     .    0.45  33     33
i 1602  +     .    0.6   33     33
</CsScore>
</CsoundSynthesizer>
