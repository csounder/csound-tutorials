<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 601.csd: Two Formants
; Stephen David Beck. From The Csound Book, chapter 6. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     601                      ; PARALLEL BANDPASS FILTER
iatt      =         p3*.1                    ; ATTACK IS 10% OF DURATION
idec      =         p3*.1                    ; DECAY IS 10% OF DURATION
ifc1      =         200                      ; Fc OF RESON 1
iq1       =         5                        ; Q OF RESON 1
ifc2      =         550                      ; Fc OF RESON 2
iq2       =         3                        ; Q OF RESON 2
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
i 601  0     .3   .6   6.00   2
i 601  +     .    .    6.02   .
i 601  +     .    .    6.04   .
i 601  +     .    .    6.05   .
i 601  +     .    .    6.07   .
i 601  +     .    .    6.09   .
i 601  +     .    .    6.11   .
i 601  +     .    .    7.00   .
i 601  +     .    .    7.02   .
i 601  +     .    .    7.04   .
i 601  +     .    .    7.05   .
i 601  +     .    .    7.07   .
i 601  +     .    .    7.09   .
i 601  +     .    .    7.11   .
i 601  +     .    .    8.00   .
i 601  +     .    .    8.02   .
i 601  +     .    .    8.04   .
i 601  +     .    .    8.05   .
i 601  +     .    .    8.07   .
i 601  +     .    .    8.09   .
i 601  +     .    .    8.11   .
i 601  +     .    .    9.00   .
i 601  +     .    .    9.02   .
i 601  +     .    .    9.04   .
i 601  +     .    .    9.05   .
i 601  +     .    .    9.07   .
i 601  +     .    .    9.09   .
i 601  +     .    .    9.11   .
i 601  +     .    .    10.00  .
</CsScore>
</CsoundSynthesizer>
