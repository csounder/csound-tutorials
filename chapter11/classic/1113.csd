<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1113.csd: A Brass Fanfare by Waveshaping
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1113                     ; DUAL WAVESHAPING
ifr       =         cpspch(p5)               ; PITCH TO FREQUENCY
ioffset   =         .5                       ; OFFSET
ibeatfb   =         1.01*ifr                 ; BEGIN VALUE OF BEATING FREQUENCY
ibeatff   =         0.99*ifr                 ; FINAL VALUE OF BEATING FREQUENCY
inobeat   =         0.8                      ; PROPORTION OF NON-BEATING OSCILLATOR
ibeat     =         0.2                      ; PROPORTION OF BEATING OSCILLATOR
kenv      oscil1i   0, 1, p3, p8             ; ENVELOPE (DISTORTION INDEX)
kfreq2    line      ibeatfb, p3, ibeatff     ; FREQUENCY CHANGE
ain1      oscili    ioffset, ifr, p6         ; 1ST OSCILLATOR
awsh1     tablei    kenv*ain1, p7, 1, ioffset ; WAVESHAPING OF 1ST OSCILLATOR
ain2      oscili    ioffset, kfreq2, p6      ; 2ND OSCILLATOR
awsh2     tablei    kenv*ain2, p7, 1, ioffset ; WAVESHAPING OF 2ND OSCILLATOR
asig      =         kenv*p4*(inobeat*awsh1+ibeat*awsh2)
          outall    asig                     ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                               ; sine wave
f2   0  8192  13 0.5 1 0 1 .7 .8 .3 .1 .8 .9 1 1                 ; waveshaper, from Chebyshev polynomials
f3   0  512   7 0 96 1 96 .8 96 .84 96 0.77 32 0.6 96 0          ; index for short sounds
f4   0  512   7 0 32 1 32 .8 64 .9 128 0.6 128 0.4 100 0.25 28 0 ; index for long sounds

; first phrase: upper part
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0      0.825  0.15   8.00  1     2     3
i 1113  +      0.125  >      8.05  .     .     .
i 1113  1      .      0.195  8.10  .     .     .
i 1113  1.125  3.5    0.165  8.05  .     .     4

; lower part
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0      0.825  0.15   7.10  1     2     3
i 1113  +      0.125  >      7.11  .     .     .
i 1113  1      .      0.195  7.11  .     .     .
i 1113  1.125  3.5    0.165  7.11  .     .     4
s
; second phrase
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.5    0.825  0.15   8.00  1     2     3
i 1113  +      0.125  >      8.05  .     .     .
i 1113  1.5    .      >      8.10  .     .     .
i 1113  1.625  4      0.285  9.01  .     .     4

; lower part
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.5    0.825  0.15   7.10  1     2     3
i 1113  +      0.125  >      8.02  .     .     .
i 1113  1.5    .      >      8.01  .     .     .
i 1113  1.625  2      0.285  8.03  .     .     3
i 1113  +      .      0.21   8.02  .     .     4
s
; third phrase
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.5    0.125  0.297  8.05  1     2     3
i 1113  0.677  .      >      8.10  .     .     .
i 1113  0.84   1.3    0.315  9.01  .     .     .

; lower part
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.5    0.125  0.297  8.03  1     2     3
i 1113  0.677  .      >      8.07  .     .     .
i 1113  0.84   1.3    0.315  8.05  .     .     .
s
; fourth phrase
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.1    0.1    0.33   8.05  1     2     3
i 1113  0.225  .      >      8.07  .     .     .
i 1113  0.35   2.43   0.39   9.01  .     .     4

; lower part
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.1    0.1    0.39   8.04  1     2     3
i 1113  0.225  .      >      8.02  .     .     .
i 1113  0.35   2.43   0.39   8.04  .     .     4
s
; fifth phrase
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.12   0.12   0.39   9.07  1     2     3
i 1113  0.286  .      0.39   9.02  .     .     .
i 1113  0.452  .      0.39   8.11  .     .     .
i 1113  0.619  3.35   0.39   8.03  .     .     4

; lower part
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.12   0.12   0.42   7.05  1     2     3
i 1113  0.286  .      0.39   7.10  .     .     .
i 1113  0.452  .      0.39   8.01  .     .     .
i 1113  0.619  1.5    0.39   8.02  .     .     3
i 1113  +      1.85   0.345  8.01  .     .     4
s
; sixth phrase
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0      0.85   0.15   8.03  1     2     3
i 1113  0.92   0.1    >      .     .     .     .
i 1113  1.045  5.5    0.18   8.08  .     .     4

; lower part
; ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0      0.85   0.15   8.00  1     2     3
i 1113  0.92   0.1    >      7.11  .     .     .
i 1113  1.045  5.5    0.18   7.09  .     .     4
</CsScore>
</CsoundSynthesizer>
