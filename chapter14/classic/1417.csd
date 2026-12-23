<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1417.csd: Five Vowels
; Michael Clarke. From The Csound Book, chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1417                 ; FIVE FORMANTS MAKE A VOWEL
iamp      =         p4
ipch      =         cpspch(p5)
ivowel    =         p6                   ; TABLE WITH THE FORMANT DATA
iolaps    =         ceil(ipch*.03)+1
if1       table     0, ivowel
if2       table     1, ivowel
if3       table     2, ivowel
if4       table     3, ivowel
if5       table     4, ivowel
ilv1      table     5, ivowel
ilv2      table     6, ivowel
ilv3      table     7, ivowel
ilv4      table     8, ivowel
ilv5      table     9, ivowel
ib1       table     10, ivowel
ib2       table     11, ivowel
ib3       table     12, ivowel
ib4       table     13, ivowel
ib5       table     14, ivowel
; VIBRATO THAT GROWS, AND A LITTLE RANDOM MOTION
kvib      linseg    0, .3, 0, .4, .012, p3, .012
kosc      oscili    kvib, 5.4, 1
kran      randi     .006, 7
afund     interp    ipch*(1+kosc+kran)
a1        fof       iamp*ampdb(ilv1), afund, if1, 0, ib1, .003, .02, .007, iolaps, 1, 2, p3
a2        fof       iamp*ampdb(ilv2), afund, if2, 0, ib2, .003, .02, .007, iolaps, 1, 2, p3
a3        fof       iamp*ampdb(ilv3), afund, if3, 0, ib3, .003, .02, .007, iolaps, 1, 2, p3
a4        fof       iamp*ampdb(ilv4), afund, if4, 0, ib4, .003, .02, .007, iolaps, 1, 2, p3
a5        fof       iamp*ampdb(ilv5), afund, if5, 0, ib5, .003, .02, .007, iolaps, 1, 2, p3
aenv      linseg    0, .08, 1, p3-.23, .8, .15, 0
          outall    (a1+a2+a3+a4+a5)*aenv
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                           ; sine
f2   0  1024  19 .5 .5 270 .5                                                ; the rise and decay of a grain
f11  0  16    -2 650 1080 2650 2900 3250 0 -6 -7 -8 -22 80 90 120 130 140    ; tenor "a": 5 formants, 5 levels in dB, 5 bandwidths
f12  0  16    -2 400 1700 2600 3200 3580 0 -14 -12 -14 -20 70 80 100 120 120 ; tenor "e": 5 formants, 5 levels in dB, 5 bandwidths
f13  0  16    -2 290 1870 2800 3250 3540 0 -15 -18 -20 -30 40 90 100 120 120 ; tenor "i": 5 formants, 5 levels in dB, 5 bandwidths
f14  0  16    -2 400 800 2600 2800 3000 0 -10 -12 -12 -26 40 80 100 120 120  ; tenor "o": 5 formants, 5 levels in dB, 5 bandwidths
f15  0  16    -2 350 600 2700 2900 3300 0 -20 -17 -14 -26 40 60 100 120 120  ; tenor "u": 5 formants, 5 levels in dB, 5 bandwidths

; ins   strt  dur  amp  pch   vowel
i 1417  0     1.4  .3   7.05  11
i 1417  1.4   1.4  .3   7.07  12
i 1417  2.8   1.4  .3   7.09  13
i 1417  4.2   1.4  .3   7.07  14
i 1417  5.6   2.8  .3   7.05  15
</CsScore>
</CsoundSynthesizer>
