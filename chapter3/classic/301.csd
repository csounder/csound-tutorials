<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 301.csd: Two Instruments and a Global Reverb
; John ffitch. From The Csound Book, chapter 3. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     301                      ; REVERB SEND WITH EXPON AMPLITUDE ENVELOPE
kenv      expon     .24, p3, .0000003
asig      oscil     kenv, cpspch(p4), 1
          outch     1, asig
garvb     =         garvb+(asig*.45)
          endin

          instr     302                      ; REVERB SEND WITH GAUSS PITCH ENVELOPE
ifrq      =         cpspch(p4)
k1        gauss     ifrq*2*sqrt(10/ksmps)    ; SAME ROUGHNESS AT ANY KSMPS
kenv      linen     1, p3*.8, p3, p3*.1
a1        oscil     .24, ifrq, 2
a2        oscil     .15, ifrq+k1, 2
asig      =         (a1+a2)*kenv
          outch     2, asig
garvb     =         garvb+(asig*.2)
          endin

          instr     399                      ; SIMPLE REVERB
irvbtime  =         11.6*p4
asig      nreverb   garvb, irvbtime, .4
          outch     1, asig, 2, asig
garvb     =         0
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 0 1 0 1 0 1 0 1 0 1 ; odd harmonics, all equal
f2   0  8192  10 1 1 0 0 1             ; harmonics 1, 2 and 5

; the reverb plays throughout
; ins  strt  dur  rvb
i 399  0     42   1

; the first part, written out in full
; ins  strt  dur  pch
i 301  0.0   0.5  8.05
i 301  0.5   1.5  8.07
i 301  2.0   1.0  8.07
i 301  3.0   0.5  8.07
i 301  3.5   0.5  8.09
i 301  4.0   0.5  8.11
i 301  4.5   1.5  9.00
i 301  18.0  1.0  8.06
i 301  18.0  1.0  8.09
i 301  19.0  1.0  8.07
i 301  19.0  1.0  8.04
i 301  20.0  1.0  8.05

; then the second part, which starts back at beat 1
; ins  strt  dur  pch
i 302  1.0   0.5  7.00
i 302  1.5   0.5  7.02
i 302  2.0   0.5  7.04
i 302  2.5   0.5  7.05
i 302  3.0   2.0  7.05
i 302  5.0   0.5  7.05
i 302  5.5   0.5  7.07
i 302  18.0  1.0  8.00
i 302  18.0  1.0  8.04
i 302  19.0  1.0  7.11
i 302  20.0  1.0  8.00
i 302  20.0  1.0  7.08
t 0 120 10 100 20 120
</CsScore>
</CsoundSynthesizer>
