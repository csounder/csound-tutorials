<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-indust2.csd: Industrial Loops, Second Version
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; INDUSTRY
; BY HANS MIKELSON APRIL 1998
; ORCHESTRA

; INDUSTRIAL LOOPS
          instr     2

idur      =         p3
iamp      =         p4*2
ifqc      =         cpspch(p5)
iplstab   =         p6
irattab   =         p7
iratrat   =         p8
ipantab   =         p9
imixtab   =         p10
iloop     =         p11
adel      init      0

kprate    oscil     1, iratrat, irattab                         ; PULSE RATE
kamp      oscil     iamp, kprate, iplstab                       ; AMPLITUDE PULSE
kloop     linseg    0, .005, 1, iloop-.01, 1, .005, 0, p3-iloop-.01, 0 ; GATE IN DELAY LOOP
kpan      oscil     1, 1/idur, ipantab                          ; PANNING
kmix      oscil     1, 1/idur, imixtab                          ; FADING

asig      rand      kamp                                        ; NOISE SOURCE
aflt      butterbp  asig, ifqc, ifqc/4                          ; BAND FILTER
abal      balance   aflt, asig                                  ; BRING LEVEL BACK UP

aout      =         abal*kloop+adel                             ; GATE IN WITH FEEDBACK
adel      delay     aout, iloop                                 ; DELAY

          outs      aout*sqrt(kpan)*kmix, aout*sqrt(1-kpan)*kmix ; Output pan & fade

          endin

; SCIFI LOOPS
          instr     3

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
irattab   =         p6
iratrat   =         p7
ipantab   =         p8
imixtab   =         p9
iloop     =         p10
imodf     =         p11
imodl     =         p12
adel      init      0

krate     oscil     1, iratrat, irattab                         ; PULSE RATE
kloop     linseg    0, .005, 1, iloop-.01, 1, .005, 0, p3-iloop-.01, 0 ; GATE IN DELAY LOOP
kpan      oscil     1, 1/idur, ipantab                          ; PANNING
kmix      oscil     1, 1/idur, imixtab                          ; FADING
kmodl     linseg    0, iloop/2, imodl, iloop/2, imodl/2, .01, 0, .01, 0

; Amp   Fqc      Car   Mod    MAmp    Wave
abal      foscil    iamp, ifqc*krate, 1, imodf, imodl, 1        ; FM SOURCE

aout      =         abal*kloop+adel                             ; GATE IN WITH FEEDBACK
adel      delay     aout, iloop                                 ; DELAY

          outs      aout*sqrt(kpan)*kmix, aout*sqrt(1-kpan)*kmix ; OUTPUT PAN & FADE

          endin
</CsInstruments>
<CsScore>
; SCORE
f 1 0 8192 10 1  ; SINE

; PULSE TABLES
f 10 0 1024 7 0 512 1 512 0
f 11 0 1024 7 0 256 0 256 1 256 0 256 0
f 12 0 1024 7 0 256 0 128 0 128 1 128 0 128 0 256 0
; RATE TABLES
f 20 0 1024 -5 100 512 1000 512 100
f 21 0 1024 -5 10 1024 1000
f 22 0 1024 -5 100 512 10000 512 30
f 23 0 1024 -5 25 1024 62
f 24 0 1024 -7 500 1024 62
f 25 0 1024 -5 5000 1024 1000
f 26 0 1024 -7 50 512 500 512 50
f 27 0 1024 -5 .5 512 2 512 .5
f 28 0 1024 -5 .5 1024 4
f 29 0 1024 -7 .5 250 .5 6 2 250 2 6 1 250 1 6 4 256 .5
; PAN TABLES
f 30 0 1024 7 0 1024 1
f 31 0 1024 7 1 1024 0
f 32 0 1024 7 1 512 0 512 1
f 33 0 1024 -7 .5 1024 .5
; MIX TABLES
f 40 0 1024 5 .01 256 1 512 1 256 .01
f 41 0 1024 5 .01 128 1 768 1 128 .01
f 42 0 1024 5 1 1024 1
; LOOP TABLE
f 50 0 1024 -7 .1 1024 .1
f 51 0 1024 -7 .4 1024 .4

; FILTER FCO TABLE
f 60 0 1024 -7 .01 512 4 512 .01
f 61 0 1024 -5 .1 512 2 512 10
f 62 0 1024 -5 .1 256 2 256 .5 256 10 256 .1
f 63 0 1024 -5 .2 128 2 128 .2 128 3 128 .2 128 4 128 .2 128 5 128 .2

; GENERATE INDUSTRIAL LOOPS
;   Sta Dur Amp  Pitch PulsTab RtTab RtRt PanTab MixTab Loop
i 2 0   0.8 .305 9.00  12      21    2    32     42     50

; GENERATE SCI-FI SOUNDS
;   Sta Dur Amp  Pitch RtTab RtRt PanTab MixTab Loop FMFqc FMAmp
i 3 10  4   .244 8.00  27    1    31     41     .1   2     6
i 3 15  8   .214 7.00  28    4    33     41     .2   2     3
i 3 18  5   .153 8.00  29    3    30     41     .45  .5    4
i 3 24  6   .244 8.05  27    1    31     40     .05  2.53  4
i 3 28  4   .122 9.00  29    2    32     41     .3   1.21  7

; LOOP TABLES
f 50 30 1024 -5 .41 50 .021 206 .45 56 .012 200 .58 56 .43 200 .025 56 .11 200 .32
; GENERATE INDUSTRIAL LOOPS
;    Sta  Dur  Amp   Pitch  PulsTab  RtTab  RtRt  PanTab  MixTab  Loop
; I4  30   32   6000  8.00   12       25     1     31      41      50

; LOOP TABLES
; F51 36 1024 -5 .11 50 .11 206 .15 56 .12 200 .18 56 .13 200 .15 56 .13 200 .12
; GENERATE INDUSTRIAL LOOPS
;    Sta  Dur  Amp   Pitch  PulsTab  RtTab  RtRt  PanTab  MixTab  Loop
; I4  36   12   6000  9.00   12       25     2     31      41      51

; F52 42 1024 -7 .21 50 .21 206 .15 56 .12 200 .028 56 .023 200 .015 56 .0041 200 .052
;    Sta  Dur  Amp   Pitch  PulsTab  RtTab  RtRt  PanTab  MixTab  Loop
; I4  42   32   4000  7.00   10       20     1     31      41      52

; f53 60 1024 -7 .12 512 .15 512 .24
;    Sta  Dur  Amp   Pitch  RtTab  RtRt  PanTab  MixTab  Loop  SoundIn
; I7  60   8    1     1      29     1     31      41      53    13

; GENERATE SCI-FI SOUNDS
;    Sta  Dur  Amp   Pitch  RtTab  RtRt  PanTab  MixTab  Loop  FMFqc FMAmp
; I6  68   4   8000   6.07   50     2     30      41      42    2     6
; I6  70   4   8000   8.00   29     2     31      41      42    2     6
</CsScore>
</CsoundSynthesizer>
