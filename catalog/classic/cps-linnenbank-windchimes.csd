<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-linnenbank-windchimes.csd: Wind Chimes
; David Linnenbank. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Wind Chimes in AC
; by David Linnenbank
; mailto:

          instr     101                        ; fm instrument with modulator on a pitch slope
kamp      =         ampdb(p5)
ifreq     =         cpspch(p4)
idive     =         cpspch(p8)                 ; initial/target pitch of modulator
idur      =         p3
kenv      linen     kamp, p6, idur, p7
kseg      linseg    idive, .25*idur, ifreq+.003, .76*idur, idive
a1        oscil     kenv, kseg, 1
a2        oscil     kenv, ifreq+a1, 1
acomb     comb      a2, 4, 1/ifreq             ; comb filter w/ loop time = period of ifreq
          outall    (acomb*kenv*.00175)/78019  ; rescaled for non-floats
          endin
</CsInstruments>
<CsScore>
; Wind Chimes in AC
; by David Linnenbank
; mailto:

f 1 0 4096 10 1

; instr start dur freq amp attack decay dive
i 101   0     69  3    54  4      4     2.065
i 101   10    10  8    52  1      3     6.07
i 101   17.5  .   6    52  1      3     9

i 101 +  7 7     42 1 3 4
i 101 30 . 6     42 1 3 10
i 101 32 5 7     43 1 3 5
i 101 33 . 7.005 41 1 3 7.06

i 101 37    . 9.03  47 1 3 12
i 101 38    . 9.035 47 1 3 12
i 101 40    . 9.06  48 1 3 11
i 101 40.2  . 9.065 48 1 3 11
i 101 41    . 9.05  49 1 3 11.03
i 101 41.23 . 9.053 48 1 3 11.06

i 101 44    . 9.02   46 1 3 12.01
i 101 44.17 . 9.024  46 1 3 12.03
i 101 46    . 9.05   47 1 3 11.08
i 101 46.2  . 9.055  47 1 3 11.09
i 101 48    . 9.04   46 1 3 11.05
i 101 48.1  . 9.0432 46 1 3 11.06

i 101 52    . 9.03   45 1 3 11.01
i 101 52.21 . 9.035  45 1 3 11.012
i 101 54    . 9.06   46 1 3 11.04
i 101 54.18 . 9.064  46 1 3 11.04
i 101 56    . 9.0905 48 1 3 12.02
i 101 56.2  . 9.094  48 1 3 12.02
i 101 57    . 9.104  47 1 3 12.01
i 101 57.14 . 9.101  46 1 3 12.012

i 101 60   . 9.08  46 1 3 11.10
i 101 60.1 . 9.084 46 1 3 11.09

i 101 64    7   9.0701 45 1 3 11.08
i 101 64.12 7.6 9.0734 44 1 3 11.083
i 101 64.7  7   9.072  38 1 3 11.09

i 101 72 63 3 52 4 4 2.09

i 101 80   6 10.07  39 0 4 19
i 101 80   . 10.073 39 0 4 19
i 101 80.7 . 10.04  37 0 4 19
i 101 80.7 . 10.046 37 0 4 19

i 101 83   5 8.03 36 1 3 1
i 101 84   . 8.06 37 1 3 1
i 101 84.9 . 8.05 36 1 3 1

i 101 88   6 10.091 38 0 4 19
i 101 88   . 10.095 38 0 4 19
i 101 88.4 . 10.05  36 0 4 19
i 101 88.4 . 10.053 36 0 4 19

i 101 89   5 8.02  36 1 3 1
i 101 90.3 . 8.05  37 1 3 1
i 101 91   . 8.041 36 1 3 1

i 101 93    6 10.08   36 0 4 19
i 101 93    . 10.0843 36 0 4 19
i 101 93.28 . 10.04   37 0 4 19
i 101 93.28 . 10.042  37 0 4 19

i 101 96   5 8.03  36 1 3 1
i 101 97.4 . 8.061 36 1 3 1
i 101 99   . 8.09  37 1 3 1
i 101 100  . 8.098 38 1 3 1

i 101 104   6 10.04  36 0 4 19
i 101 104   . 10.043 36 0 4 19
i 101 104.4 . 10.071 37 0 4 19
i 101 104.4 . 10.076 37 0 4 19

i 101 108 5 8.083 39 1 3 1
i 101 111 8 8.068 39 1 3 1
i 101 113 . 8.066 38 1 3 2
i 101 115 . 8.064 38 1 3 3
i 101 117 . 8.062 37 1 3 4
i 101 119 . 8.06  37 1 3 5
i 101 121 . 8.058 36 1 3 6
i 101 123 . 8.056 36 1 3 7
i 101 125 . 8.054 35 1 3 8
i 101 127 . 8.052 35 1 3 9
i 101 129 . 8.05  34 1 3 10
i 101 131 . 8.048 34 1 3 11

e
</CsScore>
</CsoundSynthesizer>
