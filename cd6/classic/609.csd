<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 609.csd: CS14PTLS: Changing Partials in One Tone
; Archer Endrich. From The Csound Book, CD-ROM chapter 6. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kenv      linen     p4, p6, p3, p7
a1        oscili    kenv, p5, p8
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                          ; 1 partial
f2   0  8192  10 1 0.55                                     ; 2 partials
f3   0  8192  10 1 0.55 0.6                                 ; 3 partials
f4   0  8192  10 1 0.55 0.6 0.65                            ; 4 partials
f5   0  8192  10 1 0.55 0.6 0.65 0.7                        ; 5 partials
f6   0  8192  10 1 0.55 0.6 0.65 0.7 0.75                   ; 6 partials
f7   0  8192  10 1 0.55 0.6 0.65 0.7 0.75 0.8               ; 7 partials
f8   0  8192  10 1 0.55 0.6 0.65 0.7 0.75 0.8 0.85          ; 8 partials
f9   0  8192  10 1 0.55 0.6 0.65 0.7 0.75 0.8 0.85 0.9      ; 9 partials
f10  0  8192  10 1 0.55 0.6 0.65 0.7 0.75 0.8 0.85 0.9 0.95 ; 10 partials

; -n10 -s1 -d1 -f261.63 -b0.5 -e0.5
; ins  strt  dur  amp    freq    rise  decay  table
i 1    0     1    0.13   261.63  0.5   0.5    1
i 1    1     2    0.13   261.63  0.5   0.5    2
i 1    2     3    0.13   261.63  0.5   0.5    3
i 1    3     4    0.13   261.63  0.5   0.5    4
i 1    4     5    0.13   261.63  0.5   0.5    5
i 1    5     6    0.13   261.63  0.5   0.5    6
i 1    6     6    0.13   261.63  0.5   0.5    7
i 1    7     5    0.13   261.63  0.5   0.5    8
i 1    8     4    0.13   261.63  0.5   0.5    9
i 1    9     3    0.13   261.63  0.5   0.5    10

; -n10 -s0.5 -d0.4 -f110 -b0.75 -e0.75
; ins  strt  dur  amp    freq    rise  decay  table
i 1    15    1    0.12   110     0.75  0.75   1
i 1    15.5  1.4  0.135  110     0.75  0.75   2
i 1    16    1.8  0.15   110     0.75  0.75   3
i 1    16.5  2.2  0.165  110     0.75  0.75   4
i 1    17    2.6  0.18   110     0.75  0.75   5
i 1    17.5  3    0.195  110     0.75  0.75   6
i 1    18    3    0.195  110     0.75  0.75   7
i 1    18.5  2.6  0.18   110     0.75  0.75   8
i 1    19    2.2  0.165  110     0.75  0.75   9
i 1    19.5  1.8  0.15   110     0.75  0.75   10
</CsScore>
</CsoundSynthesizer>
