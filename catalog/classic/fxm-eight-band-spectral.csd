<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-eight-band-spectral.csd: An Equalizer with 512 Bands
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkeq0     init      50  ; 1, 50 to 0
gkeq1     init      50  ; 2, 50 to 0
gkeq2     init      50  ; 3, 50 to 0
gkeq3     init      50  ; 4, 50 to 0
gkeq4     init      50  ; 5, 50 to 0
gkeq5     init      50  ; 6, 50 to 0
gkeq6     init      50  ; 7, 50 to 0
gkeq7     init      50  ; 8, 50 to 0
gkmix     init      0   ; Mix, 0 to 1

gkmix     init      1   ;
          instr     99

inbins    =         512
isliders  =         8
iloopsize =         inbins/isliders
ifftsize  =         1024

; make ftables
iampfl    ftgen     0, 0, inbins, 2, 0
iampfr    ftgen     0, 0, inbins, 2, 0

; a1 = gaL
; a2 = gaR
a1, a2    diskin2   "drumsS.wav", 1, 0, 1

; analyse and write amp & freq values to ftables
fsigl     pvsanal   a1, ifftsize, ifftsize/2, ifftsize, 0
kflagl    pvsftw    fsigl, iampfl

fsigr     pvsanal   a2, ifftsize, ifftsize/2, ifftsize, 0
kflagr    pvsftw    fsigr, iampfr

keq       =         gkeq0

kindex    =         0 * 12

kval      table     kindex, iampfl
          tablew    kval * keq * 1, kindex, iampfl
kval      table     kindex, iampfr
          tablew    kval * keq * 1, kindex, iampfr

kval      table     kindex + 1, iampfl
          tablew    kval * keq * 1, kindex + 1, iampfl
kval      table     kindex + 1, iampfr
          tablew    kval * keq * 1, kindex + 1, iampfr

kval      table     kindex + 2, iampfl
          tablew    kval * keq * 1, kindex + 2, iampfl
kval      table     kindex + 2, iampfr
          tablew    kval * keq * 1, kindex + 2, iampfr

kval      table     kindex + 3, iampfl
          tablew    kval * keq * 1, kindex + 3, iampfl
kval      table     kindex + 3, iampfr
          tablew    kval * keq * 1, kindex + 3, iampfr

kval      table     kindex + 4, iampfl
          tablew    kval * keq * 1, kindex + 4, iampfl
kval      table     kindex + 4, iampfr
          tablew    kval * keq * 1, kindex + 4, iampfr

kval      table     kindex + 5, iampfl
          tablew    kval * keq * 1, kindex + 5, iampfl
kval      table     kindex + 5, iampfr
          tablew    kval * keq * 1, kindex + 5, iampfr

kval      table     kindex + 6, iampfl
          tablew    kval * keq * 1, kindex + 6, iampfl
kval      table     kindex + 6, iampfr
          tablew    kval * keq * 1, kindex + 6, iampfr

kval      table     kindex + 7, iampfl
          tablew    kval * keq * 1, kindex + 7, iampfl
kval      table     kindex + 7, iampfr
          tablew    kval * keq * 1, kindex + 7, iampfr

kval      table     kindex + 8, iampfl
          tablew    kval * keq * 1, kindex + 8, iampfl
kval      table     kindex + 8, iampfr
          tablew    kval * keq * 1, kindex + 8, iampfr

kval      table     kindex + 9, iampfl
          tablew    kval * keq * 1, kindex + 9, iampfl
kval      table     kindex + 9, iampfr
          tablew    kval * keq * 1, kindex + 9, iampfr

kval      table     kindex + 10, iampfl
          tablew    kval * keq * 1, kindex + 10, iampfl
kval      table     kindex + 10, iampfr
          tablew    kval * keq * 1, kindex + 10, iampfr

kval      table     kindex + 11, iampfl
          tablew    kval * keq * 1, kindex + 11, iampfl
kval      table     kindex + 11, iampfr
          tablew    kval * keq * 1, kindex + 11, iampfr
keq       =         gkeq1

kindex    =         1 * 12

kval      table     kindex, iampfl
          tablew    kval * keq * 1, kindex, iampfl
kval      table     kindex, iampfr
          tablew    kval * keq * 1, kindex, iampfr

kval      table     kindex + 1, iampfl
          tablew    kval * keq * 1, kindex + 1, iampfl
kval      table     kindex + 1, iampfr
          tablew    kval * keq * 1, kindex + 1, iampfr

kval      table     kindex + 2, iampfl
          tablew    kval * keq * 1, kindex + 2, iampfl
kval      table     kindex + 2, iampfr
          tablew    kval * keq * 1, kindex + 2, iampfr

kval      table     kindex + 3, iampfl
          tablew    kval * keq * 1, kindex + 3, iampfl
kval      table     kindex + 3, iampfr
          tablew    kval * keq * 1, kindex + 3, iampfr

kval      table     kindex + 4, iampfl
          tablew    kval * keq * 1, kindex + 4, iampfl
kval      table     kindex + 4, iampfr
          tablew    kval * keq * 1, kindex + 4, iampfr

kval      table     kindex + 5, iampfl
          tablew    kval * keq * 1, kindex + 5, iampfl
kval      table     kindex + 5, iampfr
          tablew    kval * keq * 1, kindex + 5, iampfr

kval      table     kindex + 6, iampfl
          tablew    kval * keq * 1, kindex + 6, iampfl
kval      table     kindex + 6, iampfr
          tablew    kval * keq * 1, kindex + 6, iampfr

kval      table     kindex + 7, iampfl
          tablew    kval * keq * 1, kindex + 7, iampfl
kval      table     kindex + 7, iampfr
          tablew    kval * keq * 1, kindex + 7, iampfr

kval      table     kindex + 8, iampfl
          tablew    kval * keq * 1, kindex + 8, iampfl
kval      table     kindex + 8, iampfr
          tablew    kval * keq * 1, kindex + 8, iampfr

kval      table     kindex + 9, iampfl
          tablew    kval * keq * 1, kindex + 9, iampfl
kval      table     kindex + 9, iampfr
          tablew    kval * keq * 1, kindex + 9, iampfr

kval      table     kindex + 10, iampfl
          tablew    kval * keq * 1, kindex + 10, iampfl
kval      table     kindex + 10, iampfr
          tablew    kval * keq * 1, kindex + 10, iampfr

kval      table     kindex + 11, iampfl
          tablew    kval * keq * 1, kindex + 11, iampfl
kval      table     kindex + 11, iampfr
          tablew    kval * keq * 1, kindex + 11, iampfr
keq       =         gkeq2

kindex    =         2 * 12

kval      table     kindex, iampfl
          tablew    kval * keq * 1, kindex, iampfl
kval      table     kindex, iampfr
          tablew    kval * keq * 1, kindex, iampfr

kval      table     kindex + 1, iampfl
          tablew    kval * keq * 1, kindex + 1, iampfl
kval      table     kindex + 1, iampfr
          tablew    kval * keq * 1, kindex + 1, iampfr

kval      table     kindex + 2, iampfl
          tablew    kval * keq * 1, kindex + 2, iampfl
kval      table     kindex + 2, iampfr
          tablew    kval * keq * 1, kindex + 2, iampfr

kval      table     kindex + 3, iampfl
          tablew    kval * keq * 1, kindex + 3, iampfl
kval      table     kindex + 3, iampfr
          tablew    kval * keq * 1, kindex + 3, iampfr

kval      table     kindex + 4, iampfl
          tablew    kval * keq * 1, kindex + 4, iampfl
kval      table     kindex + 4, iampfr
          tablew    kval * keq * 1, kindex + 4, iampfr

kval      table     kindex + 5, iampfl
          tablew    kval * keq * 1, kindex + 5, iampfl
kval      table     kindex + 5, iampfr
          tablew    kval * keq * 1, kindex + 5, iampfr

kval      table     kindex + 6, iampfl
          tablew    kval * keq * 1, kindex + 6, iampfl
kval      table     kindex + 6, iampfr
          tablew    kval * keq * 1, kindex + 6, iampfr

kval      table     kindex + 7, iampfl
          tablew    kval * keq * 1, kindex + 7, iampfl
kval      table     kindex + 7, iampfr
          tablew    kval * keq * 1, kindex + 7, iampfr

kval      table     kindex + 8, iampfl
          tablew    kval * keq * 1, kindex + 8, iampfl
kval      table     kindex + 8, iampfr
          tablew    kval * keq * 1, kindex + 8, iampfr

kval      table     kindex + 9, iampfl
          tablew    kval * keq * 1, kindex + 9, iampfl
kval      table     kindex + 9, iampfr
          tablew    kval * keq * 1, kindex + 9, iampfr

kval      table     kindex + 10, iampfl
          tablew    kval * keq * 1, kindex + 10, iampfl
kval      table     kindex + 10, iampfr
          tablew    kval * keq * 1, kindex + 10, iampfr

kval      table     kindex + 11, iampfl
          tablew    kval * keq * 1, kindex + 11, iampfl
kval      table     kindex + 11, iampfr
          tablew    kval * keq * 1, kindex + 11, iampfr
keq       =         gkeq3

kindex    =         3 * 12

kval      table     kindex, iampfl
          tablew    kval * keq * 1, kindex, iampfl
kval      table     kindex, iampfr
          tablew    kval * keq * 1, kindex, iampfr

kval      table     kindex + 1, iampfl
          tablew    kval * keq * 1, kindex + 1, iampfl
kval      table     kindex + 1, iampfr
          tablew    kval * keq * 1, kindex + 1, iampfr

kval      table     kindex + 2, iampfl
          tablew    kval * keq * 1, kindex + 2, iampfl
kval      table     kindex + 2, iampfr
          tablew    kval * keq * 1, kindex + 2, iampfr

kval      table     kindex + 3, iampfl
          tablew    kval * keq * 1, kindex + 3, iampfl
kval      table     kindex + 3, iampfr
          tablew    kval * keq * 1, kindex + 3, iampfr

kval      table     kindex + 4, iampfl
          tablew    kval * keq * 1, kindex + 4, iampfl
kval      table     kindex + 4, iampfr
          tablew    kval * keq * 1, kindex + 4, iampfr

kval      table     kindex + 5, iampfl
          tablew    kval * keq * 1, kindex + 5, iampfl
kval      table     kindex + 5, iampfr
          tablew    kval * keq * 1, kindex + 5, iampfr

kval      table     kindex + 6, iampfl
          tablew    kval * keq * 1, kindex + 6, iampfl
kval      table     kindex + 6, iampfr
          tablew    kval * keq * 1, kindex + 6, iampfr

kval      table     kindex + 7, iampfl
          tablew    kval * keq * 1, kindex + 7, iampfl
kval      table     kindex + 7, iampfr
          tablew    kval * keq * 1, kindex + 7, iampfr

kval      table     kindex + 8, iampfl
          tablew    kval * keq * 1, kindex + 8, iampfl
kval      table     kindex + 8, iampfr
          tablew    kval * keq * 1, kindex + 8, iampfr

kval      table     kindex + 9, iampfl
          tablew    kval * keq * 1, kindex + 9, iampfl
kval      table     kindex + 9, iampfr
          tablew    kval * keq * 1, kindex + 9, iampfr

kval      table     kindex + 10, iampfl
          tablew    kval * keq * 1, kindex + 10, iampfl
kval      table     kindex + 10, iampfr
          tablew    kval * keq * 1, kindex + 10, iampfr

kval      table     kindex + 11, iampfl
          tablew    kval * keq * 1, kindex + 11, iampfl
kval      table     kindex + 11, iampfr
          tablew    kval * keq * 1, kindex + 11, iampfr
keq       =         gkeq4

kindex    =         4 * 12

kval      table     kindex, iampfl
          tablew    kval * keq * 1, kindex, iampfl
kval      table     kindex, iampfr
          tablew    kval * keq * 1, kindex, iampfr

kval      table     kindex + 1, iampfl
          tablew    kval * keq * 1, kindex + 1, iampfl
kval      table     kindex + 1, iampfr
          tablew    kval * keq * 1, kindex + 1, iampfr

kval      table     kindex + 2, iampfl
          tablew    kval * keq * 1, kindex + 2, iampfl
kval      table     kindex + 2, iampfr
          tablew    kval * keq * 1, kindex + 2, iampfr

kval      table     kindex + 3, iampfl
          tablew    kval * keq * 1, kindex + 3, iampfl
kval      table     kindex + 3, iampfr
          tablew    kval * keq * 1, kindex + 3, iampfr

kval      table     kindex + 4, iampfl
          tablew    kval * keq * 1, kindex + 4, iampfl
kval      table     kindex + 4, iampfr
          tablew    kval * keq * 1, kindex + 4, iampfr

kval      table     kindex + 5, iampfl
          tablew    kval * keq * 1, kindex + 5, iampfl
kval      table     kindex + 5, iampfr
          tablew    kval * keq * 1, kindex + 5, iampfr

kval      table     kindex + 6, iampfl
          tablew    kval * keq * 1, kindex + 6, iampfl
kval      table     kindex + 6, iampfr
          tablew    kval * keq * 1, kindex + 6, iampfr

kval      table     kindex + 7, iampfl
          tablew    kval * keq * 1, kindex + 7, iampfl
kval      table     kindex + 7, iampfr
          tablew    kval * keq * 1, kindex + 7, iampfr

kval      table     kindex + 8, iampfl
          tablew    kval * keq * 1, kindex + 8, iampfl
kval      table     kindex + 8, iampfr
          tablew    kval * keq * 1, kindex + 8, iampfr

kval      table     kindex + 9, iampfl
          tablew    kval * keq * 1, kindex + 9, iampfl
kval      table     kindex + 9, iampfr
          tablew    kval * keq * 1, kindex + 9, iampfr

kval      table     kindex + 10, iampfl
          tablew    kval * keq * 1, kindex + 10, iampfl
kval      table     kindex + 10, iampfr
          tablew    kval * keq * 1, kindex + 10, iampfr

kval      table     kindex + 11, iampfl
          tablew    kval * keq * 1, kindex + 11, iampfl
kval      table     kindex + 11, iampfr
          tablew    kval * keq * 1, kindex + 11, iampfr
keq       =         gkeq5

kindex    =         5 * 12

kval      table     kindex, iampfl
          tablew    kval * keq * 1, kindex, iampfl
kval      table     kindex, iampfr
          tablew    kval * keq * 1, kindex, iampfr

kval      table     kindex + 1, iampfl
          tablew    kval * keq * 1, kindex + 1, iampfl
kval      table     kindex + 1, iampfr
          tablew    kval * keq * 1, kindex + 1, iampfr

kval      table     kindex + 2, iampfl
          tablew    kval * keq * 1, kindex + 2, iampfl
kval      table     kindex + 2, iampfr
          tablew    kval * keq * 1, kindex + 2, iampfr

kval      table     kindex + 3, iampfl
          tablew    kval * keq * 1, kindex + 3, iampfl
kval      table     kindex + 3, iampfr
          tablew    kval * keq * 1, kindex + 3, iampfr

kval      table     kindex + 4, iampfl
          tablew    kval * keq * 1, kindex + 4, iampfl
kval      table     kindex + 4, iampfr
          tablew    kval * keq * 1, kindex + 4, iampfr

kval      table     kindex + 5, iampfl
          tablew    kval * keq * 1, kindex + 5, iampfl
kval      table     kindex + 5, iampfr
          tablew    kval * keq * 1, kindex + 5, iampfr

kval      table     kindex + 6, iampfl
          tablew    kval * keq * 1, kindex + 6, iampfl
kval      table     kindex + 6, iampfr
          tablew    kval * keq * 1, kindex + 6, iampfr

kval      table     kindex + 7, iampfl
          tablew    kval * keq * 1, kindex + 7, iampfl
kval      table     kindex + 7, iampfr
          tablew    kval * keq * 1, kindex + 7, iampfr

kval      table     kindex + 8, iampfl
          tablew    kval * keq * 1, kindex + 8, iampfl
kval      table     kindex + 8, iampfr
          tablew    kval * keq * 1, kindex + 8, iampfr

kval      table     kindex + 9, iampfl
          tablew    kval * keq * 1, kindex + 9, iampfl
kval      table     kindex + 9, iampfr
          tablew    kval * keq * 1, kindex + 9, iampfr

kval      table     kindex + 10, iampfl
          tablew    kval * keq * 1, kindex + 10, iampfl
kval      table     kindex + 10, iampfr
          tablew    kval * keq * 1, kindex + 10, iampfr

kval      table     kindex + 11, iampfl
          tablew    kval * keq * 1, kindex + 11, iampfl
kval      table     kindex + 11, iampfr
          tablew    kval * keq * 1, kindex + 11, iampfr
keq       =         gkeq6

kindex    =         6 * 12

kval      table     kindex, iampfl
          tablew    kval * keq * 1, kindex, iampfl
kval      table     kindex, iampfr
          tablew    kval * keq * 1, kindex, iampfr

kval      table     kindex + 1, iampfl
          tablew    kval * keq * 1, kindex + 1, iampfl
kval      table     kindex + 1, iampfr
          tablew    kval * keq * 1, kindex + 1, iampfr

kval      table     kindex + 2, iampfl
          tablew    kval * keq * 1, kindex + 2, iampfl
kval      table     kindex + 2, iampfr
          tablew    kval * keq * 1, kindex + 2, iampfr

kval      table     kindex + 3, iampfl
          tablew    kval * keq * 1, kindex + 3, iampfl
kval      table     kindex + 3, iampfr
          tablew    kval * keq * 1, kindex + 3, iampfr

kval      table     kindex + 4, iampfl
          tablew    kval * keq * 1, kindex + 4, iampfl
kval      table     kindex + 4, iampfr
          tablew    kval * keq * 1, kindex + 4, iampfr

kval      table     kindex + 5, iampfl
          tablew    kval * keq * 1, kindex + 5, iampfl
kval      table     kindex + 5, iampfr
          tablew    kval * keq * 1, kindex + 5, iampfr

kval      table     kindex + 6, iampfl
          tablew    kval * keq * 1, kindex + 6, iampfl
kval      table     kindex + 6, iampfr
          tablew    kval * keq * 1, kindex + 6, iampfr

kval      table     kindex + 7, iampfl
          tablew    kval * keq * 1, kindex + 7, iampfl
kval      table     kindex + 7, iampfr
          tablew    kval * keq * 1, kindex + 7, iampfr

kval      table     kindex + 8, iampfl
          tablew    kval * keq * 1, kindex + 8, iampfl
kval      table     kindex + 8, iampfr
          tablew    kval * keq * 1, kindex + 8, iampfr

kval      table     kindex + 9, iampfl
          tablew    kval * keq * 1, kindex + 9, iampfl
kval      table     kindex + 9, iampfr
          tablew    kval * keq * 1, kindex + 9, iampfr

kval      table     kindex + 10, iampfl
          tablew    kval * keq * 1, kindex + 10, iampfl
kval      table     kindex + 10, iampfr
          tablew    kval * keq * 1, kindex + 10, iampfr

kval      table     kindex + 11, iampfl
          tablew    kval * keq * 1, kindex + 11, iampfl
kval      table     kindex + 11, iampfr
          tablew    kval * keq * 1, kindex + 11, iampfr
keq       =         gkeq7

kindex    =         7 * 12

kval      table     kindex, iampfl
          tablew    kval * keq * 1, kindex, iampfl
kval      table     kindex, iampfr
          tablew    kval * keq * 1, kindex, iampfr

kval      table     kindex + 1, iampfl
          tablew    kval * keq * 1, kindex + 1, iampfl
kval      table     kindex + 1, iampfr
          tablew    kval * keq * 1, kindex + 1, iampfr

kval      table     kindex + 2, iampfl
          tablew    kval * keq * 1, kindex + 2, iampfl
kval      table     kindex + 2, iampfr
          tablew    kval * keq * 1, kindex + 2, iampfr

kval      table     kindex + 3, iampfl
          tablew    kval * keq * 1, kindex + 3, iampfl
kval      table     kindex + 3, iampfr
          tablew    kval * keq * 1, kindex + 3, iampfr

kval      table     kindex + 4, iampfl
          tablew    kval * keq * 1, kindex + 4, iampfl
kval      table     kindex + 4, iampfr
          tablew    kval * keq * 1, kindex + 4, iampfr

kval      table     kindex + 5, iampfl
          tablew    kval * keq * 1, kindex + 5, iampfl
kval      table     kindex + 5, iampfr
          tablew    kval * keq * 1, kindex + 5, iampfr

kval      table     kindex + 6, iampfl
          tablew    kval * keq * 1, kindex + 6, iampfl
kval      table     kindex + 6, iampfr
          tablew    kval * keq * 1, kindex + 6, iampfr

kval      table     kindex + 7, iampfl
          tablew    kval * keq * 1, kindex + 7, iampfl
kval      table     kindex + 7, iampfr
          tablew    kval * keq * 1, kindex + 7, iampfr

kval      table     kindex + 8, iampfl
          tablew    kval * keq * 1, kindex + 8, iampfl
kval      table     kindex + 8, iampfr
          tablew    kval * keq * 1, kindex + 8, iampfr

kval      table     kindex + 9, iampfl
          tablew    kval * keq * 1, kindex + 9, iampfl
kval      table     kindex + 9, iampfr
          tablew    kval * keq * 1, kindex + 9, iampfr

kval      table     kindex + 10, iampfl
          tablew    kval * keq * 1, kindex + 10, iampfl
kval      table     kindex + 10, iampfr
          tablew    kval * keq * 1, kindex + 10, iampfr

kval      table     kindex + 11, iampfl
          tablew    kval * keq * 1, kindex + 11, iampfl
kval      table     kindex + 11, iampfr
          tablew    kval * keq * 1, kindex + 11, iampfr

          pvsftr    fsigl, iampfl
          pvsftr    fsigr, iampfr

aoutl     pvsynth   fsigl
aoutr     pvsynth   fsigr

aoutl     clip      aoutl, 0, 1
aoutr     clip      aoutr, 0, 1
aoutl     butlp     aoutl, 2000
aoutr     butlp     aoutr, 2000
aoutl     butlp     aoutl, 8000
aoutr     butlp     aoutr, 8000

aLeft     =         (aoutl * gkmix) + (a1 * (1-gkmix))
aRight    =         (aoutr * gkmix) + (a2 * (1-gkmix))

          outs      aLeft, aRight

          endin
</CsInstruments>
<CsScore>
i 99 0 30
</CsScore>
</CsoundSynthesizer>
