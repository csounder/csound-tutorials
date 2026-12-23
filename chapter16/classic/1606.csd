<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1606.csd: Nine Distributions You Can Hear
; John ffitch. From The Csound Book, chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0                  ; DIFFERENT EVERY TIME. TRY 16 INSTEAD OF 0

          instr     1606               ; STARTS TWELVE NOTES A SECOND
kgo       metro     12
          schedkwhen kgo, 0, 0, 2, 0, .6, p4
          endin

          instr     2                  ; ONE NOTE, AT A RANDOM PITCH
          if p4 != 1 igoto next1
irnd      unirand   1                  ; UNIFORM
next1:
          if p4 != 2 igoto next2
irnd      linrand   1                  ; LINEAR: LOW VALUES ARE LIKELIER
next2:
          if p4 != 3 igoto next3
irnd      trirand   1                  ; TRIANGULAR
irnd      =         (irnd+1)/2
next3:
          if p4 != 4 igoto next4
irnd      gauss     1                  ; GAUSSIAN
irnd      =         (irnd+1)/2
next4:
          if p4 != 5 igoto next5
irnd      cauchy    40                 ; CAUCHY
irnd      =         (irnd+1)/2
next5:
          if p4 != 6 igoto next6
irnd      exprand   .2                 ; EXPONENTIAL
next6:
          if p4 != 7 igoto next7
irnd      weibull   .4, 3              ; WEIBULL
next7:
          if p4 != 8 igoto next8
irnd      betarand  1, .2, .4          ; BETA
next8:
          if p4 != 9 igoto next9
irnd      poisson   4                  ; POISSON
irnd      =         irnd/12
next9:
irnd      limit     irnd, 0, 1
; 0 TO 1 BECOMES THREE AND A HALF OCTAVES, IN QUARTER TONES, AND LEFT TO RIGHT
ifreq     =         cpsoct(6.5+int(irnd*84)/24)
kenv      expseg    .2, p3, .0005
asig      oscili    kenv, ifreq, 1
          outch     1, asig*sqrt(1-irnd), 2, asig*sqrt(irnd)
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 .3 .1 ; sine

; UNIFORM
; ins   strt  dur  kind
i 1606  0     5.4  1

; LINEAR
; ins   strt  dur  kind
i 1606  6     5.4  2

; TRIANGULAR
; ins   strt  dur  kind
i 1606  12    5.4  3

; GAUSSIAN
; ins   strt  dur  kind
i 1606  18    5.4  4

; CAUCHY
; ins   strt  dur  kind
i 1606  24    5.4  5

; EXPONENTIAL
; ins   strt  dur  kind
i 1606  30    5.4  6

; WEIBULL
; ins   strt  dur  kind
i 1606  36    5.4  7

; BETA
; ins   strt  dur  kind
i 1606  42    5.4  8

; POISSON
; ins   strt  dur  kind
i 1606  48    5.4  9
</CsScore>
</CsoundSynthesizer>
