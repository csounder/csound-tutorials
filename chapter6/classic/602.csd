<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 602.csd: Two Formants, with a Higher Q
; Stephen David Beck. From The Csound Book, chapter 6. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     602                      ; PARALLEL BANDPASS FILTER
iatt      =         p3*.1                    ; ATTACK IS 10% OF DURATION
idec      =         p3*.1                    ; DECAY IS 10% OF DURATION
ifc1      =         200                      ; Fc OF RESON 1
iq1       =         15                       ; Q OF RESON 1
ifc2      =         550                      ; Fc OF RESON 2
iq2       =         10                       ; Q OF RESON 2
kenv      linen     p4, iatt, p3, idec       ; AMPLITUDE ENVELOPE
asig      oscil     kenv, cpspch(p5), p6     ; OSCILLATOR
ares1     reson     asig, ifc1, ifc1/iq1     ; RESON1 - BANDWIDTH = Fc/Q
ares2     reson     asig, ifc2, ifc2/iq2     ; RESON2 - BANDWIDTH = Fc/Q
areso     =         ares1+ares2              ; ADD FILTERED SIGNALS
aout      balance   areso, asig              ; BALANCE AGAINST ORIGINAL
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                   ; sine
f2   0  8192  10 1 1 1 1 1 1 1 1 1 1 ; ten equal harmonics

; ins  strt  dur  amp  pch    fun
i 602  0     .3   .6   6.00   2
i 602  +     .    .    6.02   .
i 602  +     .    .    6.04   .
i 602  +     .    .    6.05   .
i 602  +     .    .    6.07   .
i 602  +     .    .    6.09   .
i 602  +     .    .    6.11   .
i 602  +     .    .    7.00   .
i 602  +     .    .    7.02   .
i 602  +     .    .    7.04   .
i 602  +     .    .    7.05   .
i 602  +     .    .    7.07   .
i 602  +     .    .    7.09   .
i 602  +     .    .    7.11   .
i 602  +     .    .    8.00   .
i 602  +     .    .    8.02   .
i 602  +     .    .    8.04   .
i 602  +     .    .    8.05   .
i 602  +     .    .    8.07   .
i 602  +     .    .    8.09   .
i 602  +     .    .    8.11   .
i 602  +     .    .    9.00   .
i 602  +     .    .    9.02   .
i 602  +     .    .    9.04   .
i 602  +     .    .    9.05   .
i 602  +     .    .    9.07   .
i 602  +     .    .    9.09   .
i 602  +     .    .    9.11   .
i 602  +     .    .    10.00  .
</CsScore>
</CsoundSynthesizer>
