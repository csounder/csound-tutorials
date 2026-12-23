<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3505.csd: Et Vitam Venturi III
; Arthur B. Hunkins. From The Csound Book, CD-ROM chapter 35. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifreq1   init      400               ; THE FIRST PITCH, FROM 350 TO 500 HZ
gicar     init      1                 ; MODULATION: 1 = LITTLE, 2 = LITTLE, VARIABLE, 3 = A LOT, 4 = A LOT, VARIABLE
gicar1    =         (gicar == 1 ? .38 : 1.1)

          instr     1                 ; THE FUNDAMENTAL
          tigoto    skip              ; A TIED NOTE KEEPS ITS FREQUENCY
ifreq     =         gifreq1
if        p4 == 2 igoto over
iamp      =         .24
ipan      =         1
icamp     =         (gicar > 2 ? .3 : 0)
          igoto     skip
over:
iamp      =         .382
ipan      =         2
icamp     =         (gicar > 2 ? .7 : .2)
skip:
kamp      linen     1, p6, p3, p7
kamp      table     kamp*511, 2
kamp2     linseg    0, p6, 1, p3-p6-p7, 1, p7, icamp*.5
kamp2     table     kamp2*511, 2
krand     randi     kamp*ifreq*.0086, 500, -.5 ; RANDOM FREQUENCY MODULATION
a1        foscil    iamp*kamp, ifreq+krand, 1, 1, kamp2*icamp, 1, -1
kpan      =         (ipan == 1 ? kamp2*.5 : 1-(kamp2*.5))
a2, a3, a4, a5 pan  a1, kpan, 1, 4, 1
          outch     1, a2, 2, a3
if        p3 < 99 goto fin
          ihold
fin:
          endin

          instr     2, 3              ; THE BELLS. EACH ONE CHANGES THE FREQUENCY OF THE NEXT
          tigoto    skip
ifreq     =         gifreq1
ipan      =         (p4 < 20 ? 1 : 2)
icamp     =         (int(gicar*.5) == (gicar*.5) ? p8 : gicar1)
icamp     =         (gicar == 2 ? icamp*.4 : icamp)
idiv      =         int(p4/8)
ifac      =         p4-(idiv*8)       ; WHICH OF THE EIGHT BELLS
icfreq    table     ifac, 3
icfreq2   =         (p4 > 23 ? -icfreq : icfreq)
ifreq2    =         gifreq1*icfreq2
ifreq3    =         gifreq1+ifreq2
; STAY BETWEEN 260 AND 1050 HZ
ifreq3    =         (ifreq3 > 1050 ? gifreq1-ifreq2 : ifreq3)
gifreq1   =         (ifreq3 < 260 ? gifreq1-ifreq2 : ifreq3)
skip:
kamp      linen     1, p6, p3, p7
kamp      table     kamp*511, 2
kamp2     linseg    0, p6, 1, p3-p6-p7, 1, p7, .5
kamp2     table     kamp2*511, 2
krand     randi     kamp*ifreq*.0028, 500, -.5
a1        foscil    .424*kamp, ifreq+krand, 1, icfreq, kamp2*icamp, 1, -1
kpan      =         (ipan == 1 ? .5-(kamp2*.5) : (kamp2*.5)+.5)
a2, a3, a4, a5 pan  a1, kpan, 1, 4, 1
          outch     1, a2, 2, a3
if        p3 < 99 goto fin
          ihold
fin:
          endin
</CsInstruments>
<CsScore>
f1   0  2048  10 1                               ; SINE
f2   0  512   8 0 256 .3 256 1 256 2             ; LOUDNESS CURVE
f3   0  8     -2 .44 .42 .39 .37 .31 .29 .24 .22 ; THE EIGHT BELLS: MODULATOR FREQUENCIES
f4   0  8193  -9 .25 1 0                         ; A QUARTER OF A SINE, FOR THE PANNING

; ins  strt     dur     type  x  rise  fall
i 1    0        14.573  1     0  5     3
i 1    14.573   99      2     0  6     0
i 1    33       3       0     0  0     3
; ins  strt     dur  bell  x  rise  fall  index
i 2    36       99   0     0  7     0     0.845
; ins  strt     dur  bell  x  rise  fall  index
i 3    57.365   99   6     0  7     0     0.832
; ins  strt     dur  bell  x  rise  fall  index
i 2    70       6    0     0  0     6     0
i 2    85.19    99   23    0  7     6     0.948
; ins  strt     dur  bell  x  rise  fall  index
i 3    103      6    0     0  0     6     0
i 3    114.525  99   18    0  7     6     0.903
; ins  strt     dur  bell  x  rise  fall  index
i 2    136      6    0     0  0     6     0
i 2    152.736  99   22    0  7     6     1.165
; ins  strt     dur  bell  x  rise  fall  index
i 3    169      6    0     0  0     6     0
i 3    181.962  99   39    0  7     6     1.022
; ins  strt     dur  bell  x  rise  fall  index
i 2    202      6    0     0  0     6     0
i 2    219.473  99   0     0  7     6     1.191
; ins  strt     dur  bell  x  rise  fall  index
i 3    235      6    0     0  0     6     0
i 3    254.42   99   34    0  7     6     1.084
; ins  strt     dur  bell  x  rise  fall  index
i 2    268      6    0     0  0     6     0
i 2    286.632  99   17    0  7     6     0.891
; ins  strt     dur  bell  x  rise  fall  index
i 3    301      6    0     0  0     6     0
i 3    315.553  99   19    0  7     6     0.777
; ins  strt     dur  bell  x  rise  fall  index
i 2    334      6    0     0  0     6     0
i 2    349.975  99   15    0  7     6     1.072
; ins  strt     dur  bell  x  rise  fall  index
i 3    367      6    0     0  0     6     0
i 3    381.669  99   10    0  7     6     1.013
; ins  strt     dur  bell  x  rise  fall  index
i 2    400      6    0     0  0     6     0
; ins  strt     dur     type  x  rise  fall
i 1    412.694  99      2     0  6     0
; ins  strt     dur  bell  x  rise  fall  index
i 3    432      6    0     0  0     6     0
; ins  strt     dur     type  x  rise  fall
i 1    432      18.12   0     0  0     3
i 1    450.12   99      1     0  5     0
i 1    461      4.5     0     0  0     4.5
</CsScore>
</CsoundSynthesizer>
