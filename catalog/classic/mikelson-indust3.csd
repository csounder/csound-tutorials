<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-indust3.csd: Factory, the Machines Change Speed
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

          outs      aout*sqrt(kpan)*kmix, aout*sqrt(1-kpan)*kmix ; OUTPUT PAN & FADE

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

; INDUSTRIAL LOOPS
          instr     4

idur      =         p3
iamp      =         p4*2
ifqc      =         cpspch(p5)
iplstab   =         p6
irattab   =         p7
iratrat   =         p8
ipantab   =         p9
imixtab   =         p10
ilptab    =         p11

kpan      oscil     1, 1/idur, ipantab                          ; PANNING
kmix      oscil     1, 1/idur, imixtab                          ; FADING
kloop     oscil     1, 1/idur, ilptab                           ; LOOPING
; kfc           expseg         .1, idur/2, 4, idur/2, .1          ; FQC CENTER

loop1:
kprate    oscil     1, iratrat/kloop, irattab                   ; PULSE RATE
kamp      oscil     iamp, kprate, iplstab                       ; AMPLITUDE PULSE

asig      rand      kamp                                        ; NOISE SOURCE
; aflt          butterbp       asig, ifqc*kfc, ifqc*kfc/4         ; BAND FILTER
aflt      butterbp  asig, ifqc, ifqc/4                          ; BAND FILTER
aout      balance   aflt, asig                                  ; BRING LEVEL BACK UP

; WHEN THE TIME RUNS OUT REINITIALIZE
          timout    0, i(kloop), cont1
          reinit    loop1
cont1:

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
; FM TABLES
f 70 0 1024 -7 .5 250 .5 106 2 150 2 106 1 150 1 6 4 256 .5
; PAN TABLES
f 30 0 1024 7 0 1024 1
f 31 0 1024 7 1 1024 0
f 32 0 1024 7 1 512 0 512 1
f 33 0 1024 -7 .5 1024 .5
f 34 0 1024 -7 0 512 1 512 0
; MIX TABLES
f 40 0 1024 5 .01 256 1 512 1 256 .01
f 41 0 1024 5 .01 128 1 768 1 128 .01
f 42 0 1024 5 1 1024 1
; LOOP TABLE
f 50 0 1024 -7 .1 1024 .1
f 51 0 1024 -7 .4 1024 .4
f 52 0 1024 -7 .5 1024 .1
; FILTER FCO TABLE
f 60 0 1024 -7 .01 512 4 512 .01
f 61 0 1024 -5 .1 512 2 512 10
f 62 0 1024 -5 .1 256 2 256 .5 256 10 256 .1
f 63 0 1024 -5 .2 128 2 128 .2 128 3 128 .2 128 4 128 .2 128 5 128 .2
; FM AMP TABLE
f 80 0 1024 -7 1 512 4 512 1

; LOOP TABLES
; F50 30 1024 -5 .41 50 .021 206 .45 56 .012 200 .58 56 .43 200 .025 56 .11 200 .32
; GENERATE INDUSTRIAL LOOPS
;   Sta Dur Amp  Pitch PulsTab RtTab RtRt PanTab MixTab Loop
i 4 0   32  .183 8.00  12      25    1    31     41     50

; LOOP TABLES
; F51 36 1024 -5 .11 50 .11 206 .15 56 .12 200 .18 56 .13 200 .15 56 .13 200 .12
; GENERATE INDUSTRIAL LOOPS
;   Sta Dur Amp  Pitch PulsTab RtTab RtRt PanTab MixTab Loop
i 4 6   12  .183 9.00  12      25    2    31     41     51

; F52 42 1024 -7 .21 50 .21 206 .15 56 .12 200 .028 56 .023 200 .015 56 .0041 200 .052
;   Sta Dur Amp  Pitch PulsTab RtTab RtRt PanTab MixTab Loop
i 4 12  32  .122 7.00  10      20    1    31     41     52
</CsScore>
</CsoundSynthesizer>
