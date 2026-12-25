<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-chin-on-forehead.csd: Chin on Forehead, My Curtain Reels
; Blake Williams. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CHIN ON FOREHEAD, MY CURTAIN REELS
; BLAKE WILLIAMS

garvbsig  init      0

          instr     1                          ; some fm

ifreq     =         p4                         ; p4 = NOTE
ifreq1    =         ifreq * p5                 ; p5, p6, p7 = CARRIER RATIO
ifreq2    =         ifreq * p6
ifreq3    =         ifreq * p7
isc       =         15

; CARRIER ENVELOPES

kc1eg     oscil     isc * p11, 1 / p3, 2       ; p11-p16 = OP AMPLITUDE
kc2eg     oscil     isc * p12, 1 / p3, 4
kc3eg     oscil     isc * p13, 1 / p3, 6

; MODULATOR ENVELOPES

km1eg     oscil     isc * p14, 1 / p3, 3
km2eg     oscil     isc * p15, 1 / p3, 5
km3eg     oscil     isc * p16, 1 / p3, 7

; MODULATOR OSCILLATORS

am1       oscil     km1eg, p8  * ifreq1, 1     ; p8,p9,p10 = C:M RATIO
am2       oscil     km2eg, p9  * ifreq2, 1
amf       oscil     km3eg, p10 * ifreq3, 1
am3       oscil     km3eg, p10 * ifreq3 + p17 * amf, 1 ; p17 = FEEDBACK

; CARRIER OSCILLATORS

ac1       oscil     kc1eg, ifreq1 + am1, 1
ac2       oscil     kc2eg, ifreq2 + am2, 1
ac3       oscil     kc3eg, ifreq3 + am3, 1

garvbsig  =         garvbsig+p18*(ac1+ac2+ac3)

          outall    (p18 * (ac1 + ac2 + ac3))/297891
          endin

          instr     2
kenv      oscil     p4, 1 / p3, 2              ; p4 = MAX, p3 = NOTE DUR
kven      oscil     p6, 1 / p3, 3              ; p6 = MAX
kvib      oscil     kven, p7, 1                ; p6 = VIB DEPTH, p7 = VIB SPEED
kpen      line      p8, p3, p9                 ; p8,p9 = START/STOP LINE lvl
a1        oscil     kenv, p5 + kpen + kvib, 1  ; p5 = NOTE FREQ
garvbsig  =         garvbsig+a1*.1
          outall    a1/297891
          endin

          instr     99
irvbtime  =         3
asig      reverb    garvbsig, irvbtime
          outall    asig/297891
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
; CHIN ON FOREHEAD, MY CURTAIN REELS
; BLAKE WILLIAMS
f 1 0 4096 10 1
f 2 0 2048 7 0 4 1 750 .7 330 0
f 3 0 2048 7 0 5 1 550 .7 220 0
f 4 0 2048 7 0 5 1 800 .9 500 0
f 5 0 2048 7 0 105 1 700 .9 400 0
f 6 0 2048 7 0 105 1 800 .9 400 0
f 7 0 2048 7 0 105 1 700 .9 400 0
f 8 0 4096 7 0 496 1 3600 0
f 9 0 4096 7 0 1496 1 1600 0 1000 5
f 10 0 2048 7 0 2048 1
f 11 0 256 7 1 156 .3 100 0
f 12 0 256 7 1 56 .3 200 0

i 99 0 24 2

; P1  p2  p3  p4   p5  p6  p7  p8  p9  p10  p11  p12  p13  p14  p15  p16  p17  p18  p19
; inst strt dur  freq  det1 det2 det3 am1  am2  am3  cenv cenv cenv
i 1 0    9   8.00 1 1 2 12.4 4.3 1.7 73 95 95  60 89 85 0 1.5
i 1 2    5   >    . . . <    <   >   <  >  >   <  <  <  > .   1
i 1 2.1  6   .    . . . .    .   .   .  .  .   .  .  .  . .   >
i 1 2.5  5   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 2.8  4   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 3.4  8   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 3.8  2   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 4.2  3   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 4.6  1.5 .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 5.1  5   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 5.63 3.3 .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 5.8  5   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 5.9  4.2 .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 6    1   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 6    1   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 6.5  2   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 6.8  2   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 7.12 2   .    . . . .    .   .   .  .  .   .  .  .  . .   .
i 1 8    5   100  . . . 5    2   3   99 22 200 10 20 10 2 6   .5

f 1 0 4096 10 1
f 2 0 1024 7 0 124 1 500 .9 400 0
f 3 0 1024 7 0 124 1 500 0 400 1

; inst start dur amp  freq  fmamp fmfrq lnlv lnlv
i 2    4     6   5000 10000 5000  10000 0    -1000
i 2    6     8   6000 5000  6000  11    2    -500

; P1  p2  p3  p4   p5  p6  p7  p8  p9  p10  p11  p12  p13  p14  p15  p16  p17  p18  p19
; inst strt dur  freq  det1 det2 det3 am1  am2  am3  cenv cenv cenv
i 1 10    9   20  1 1 2 12.4 4.3 1.7 73 95 95 60 89 85 0 1.5
i 1 12    5   >   . . . <    <   >   <  >  >  <  <  <  > .   1
i 1 12.1  6   .   . . . .    .   .   .  .  .  .  .  .  . .   >
i 1 12.5  5   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 12.8  4   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 13.4  8   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 13.8  2   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 14.2  3   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 14.6  1.5 .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 15.1  5   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 15.63 3.3 .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 15.8  5   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 15.9  4.2 .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 16    1   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 16    1   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 16.5  2   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 16.8  2   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 17.12 2   .   . . . .    .   .   .  .  .  .  .  .  . .   .
i 1 18    5   100 . . . 5    2   3   1  1  5  1  1  10 2 6   .5

e
</CsScore>
</CsoundSynthesizer>
