<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-19fractxt2.csd: Chaotic Oscillators: Lorenz, Rossler and a Planet
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; AN ASSORTMENT OF CHAOTIC, FRACTAL AND RELATED INSTRUMENTS
; CODED BY HANS MIKELSON  MARCH 27, 1997
; 1. THE LORENZ ATTRACTOR
; 2. THE ROSSLER ATTRACTOR
; 3. PLANET ORBITING IN A BINARY STAR SYSTEM

; THIS INSTRUMENT IS BASED ON THE LORENZ EQUATIONS ONE OF THE
; FIRST CHAOTIC SYSTEMS DISCOVERED.  I USE IT HERE AS AN
; OSCILLATOR.  AH CAN BE USED TO CHANGE THE PITCH.  SCALE
; WILL CHANGE THE VOLUME.

          instr     1

ax        init      p5
ay        init      p6
az        init      p7
as        init      p8
ar        init      p9
ab        init      p10
ah        init      p11
ipanl     init      p12
ipanr     init      1-ipanl

kampenv   linseg    0, .01, p4, p3-.02, p4, .01, 0  ; Amplitude Envelope

axnew     =         ax+ah*as*(ay-ax)
aynew     =         ay+ah*(-ax*az+ar*ax-ay)
aznew     =         az+ah*(ax*ay-ab*az)

ax        =         axnew
ay        =         aynew
az        =         aznew

          outs      ax*kampenv*ipanl, ay*kampenv*ipanr
          endin

          instr     2                               ; ROSSLER'S ATTRACTOR

ax        init      0
ay        init      0
az        init      0
ih        init      p5
aa        init      .375
ib        init      p6
ic        init      p7
ipanl     init      p8
ipanr     init      1-ipanl

; AMPLITUDE ENVELOPE
kampenv   linseg    0, .01, p4, p3-.02, p4, .01, 0

aa        oscil     1/7, .5, 1
aa        =         .3+aa

axnew     =         ax+ih*(-ay-az)
aynew     =         ay+ih*(ax+aa*ay)
aznew     =         az+ih*(ib+ax*az-ic*az)

ax        =         axnew
ay        =         aynew
az        =         aznew

          outs      kampenv*ax*ipanl, kampenv*ay*ipanr

          endin

; THIS SIMULATES A PLANET ORBITING IN A MULTIPLE STAR SYSTEM
          instr     3

kampenv   linseg    0, .01, p4, p3-.02, p4, .01, 0

; PLANET POSITION (X, Y, Z) & VELOCITY (VX, VY, VZ)
kx        init      0
ky        init      .1
kz        init      0
kvx       init      .5
kvy       init      .6
kvz       init      -.1
ih        init      p5
ipanl     init      p9
ipanr     init      1-ipanl

; STAR 1 MASS & X, Y, Z
imass1    init      p6
is1x      init      0
is1y      init      0
is1z      init      p8

; STAR 2 MASS & X, Y, Z
imass2    init      p7
is2x      init      0
is2y      init      0
is2z      init      -p8

; CALCULATE DISTANCE TO STAR 1
kdx       =         is1x-kx
kdy       =         is1y-ky
kdz       =         is1z-kz
ksqradius =         kdx*kdx+kdy*kdy+kdz*kdz+1
kradius   =         sqrt(ksqradius)

; DETERMINE ACCELERATION DUE TO STAR 1 (AX, AY, AZ)
kax       =         imass1/ksqradius*kdx/kradius
kay       =         imass1/ksqradius*kdy/kradius
kaz       =         imass1/ksqradius*kdz/kradius

; CALCULATE DISTANCE TO STAR 2
kdx       =         is2x-kx
kdy       =         is2y-ky
kdz       =         is2z-kz
ksqradius =         kdx*kdx+kdy*kdy+kdz*kdz+1
kradius   =         sqrt(ksqradius)

; DETERMINE ACCELERATION DUE TO STAR 2 (AX, AY, AZ)
kax       =         kax+imass2/ksqradius*kdx/kradius
kay       =         kay+imass2/ksqradius*kdy/kradius
kaz       =         kaz+imass2/ksqradius*kdz/kradius

; UPDATE THE VELOCITY
kvx       =         kvx+ih*kax
kvy       =         kvy+ih*kay
kvz       =         kvz+ih*kaz

; UPDATE THE POSITION
kx        =         kx+ih*kvx
ky        =         ky+ih*kvy
kz        =         kz+ih*kvz

aoutx     =         kx*kampenv*ipanl
aouty     =         ky*kampenv*ipanr
          outs      aoutx, aouty

          endin
</CsInstruments>
<CsScore>
; An assortment of chaotic, fractal and related instruments
;  coded by hans mikelson  september 20, 1997
; 1. THE LORENZ ATTRACTOR
; 2. THE ROSSLER ATTRACTOR
; 3. planet orbiting in a binary star system

f 1 0 8192 10 1

t 0 400

; ROSSLER ATTRACTOR
;   START DUR AMP    FREQ B   C   PAN
i 2 0     1   .061   .04  4   4   1
i 2 +     1   <      .06  4   4   <
i 2 .     1   <      .08  4   4   <
i 2 .     1   <      .10  4   4   <
i 2 .     1   <      .12  4   4   <
i 2 .     1   <      .14  4   4   <
i 2 .     1   <      .16  4   4   <
i 2 .     1   .168   .18  4   4   0
i 2 .     1   .061   .14  4   4   1
i 2 .     1   .0763  .16  4   4   <
i 2 .     1   .0916  .18  4   4   <
i 2 .     1   .107   .20  4   4   <
i 2 .     1   .122   .22  4   4   <
i 2 .     1   .137   .24  4   4   <
i 2 .     1   .153   .26  4   4   <
i 2 .     1   .168   .28  4   4   0
i 2 .     1   .0916  .26  4.0 4   .8
i 2 .     1   .0854  .30  4.0 4   .1
i 2 .     1   .0793  .26  3.8 4   .9
i 2 .     1   .0732  .32  4.0 4   .6
i 2 .     1   .0671  .26  3.6 4   .2
i 2 .     1   .061   .30  4.0 3.8 .8
i 2 .     1   .0549  .26  3.4 4   .3
i 2 .     1   .0488  .32  4.0 4   .4
i 2 .     1   .0427  .26  3.2 4   .9
i 2 .     1   .0366  .30  4.0 4   .1
i 2 .     1   .104   .26  3.8 4   1
i 2 .     1   .0977  .20  3.7 4   <
i 2 .     1   .0916  .26  3.6 4   <
i 2 .     1   .0854  .20  3.5 4   <
i 2 .     1   .0793  .26  3.4 4   0
i 2 .     1   .0732  .20  3.2 3.8 <
i 2 .     1   .061   .26  3.1 3.6 <
i 2 .     1   .0488  .20  3.0 4   <
i 2 .     1   .0366  .26  2.9 4   1
i 2 .     1   .0244  .20  3.0 3.9 <
i 2 .     1   .0183  .20  3.0 3.8 <
i 2 .     1   .0122  .20  3.0 3.7 <
i 2 .     1   .0061  .20  3.0 3.6 <
i 2 .     1   .00305 .20  3.0 3.5 .5

; PLANETARY ORBIT IN A BINARY STAR SYSTEM
;   START DUR AMP   H   MASS1 MASS2 SEPARATION PAN
i 3 16    16  .0305 .2  .5    .6    2          .7
i 3 28    48  .0763 .15 .4    .34   1.1        .5
i 3 52    4   .061  .3  .5    .5    1          .2
i 3 +     .   .0763 .3  .5    .48   1.2        <
i 3 .     .   .0916 .3  .5    .46   1.4        <
i 3 .     .   .107  .3  .5    .44   1.6        <
i 3 .     8   .0916 .3  .5    .42   1.8        .8

;   START DUR AMP    X   Y  Z  S  R  B     H    PAN
i 1 80    1.5 .0153  .6  .6 .6 32 28 2.667 .01  1
i 1 +     .   .0107  .6  .6 .6 30 28 2.667 .01  <
i 1 .     .   .0122  .6  .6 .6 28 28 2.667 .01  <
i 1 .     .   .00763 .6  .6 .6 26 28 2.667 .01  .5
i 1 .     .   .00916 .6  .6 .6 24 28 2.667 .01  <
i 1 .     .   .00458 .6  .6 .6 22 28 2.667 .01  <
i 1 .     .   .0122  .6  .6 .6 20 28 2.667 .01  <
i 1 .     .   .0061  .6  .6 .6 24 28 2.667 .01  .8
i 1 96    1.5 .0153  .6  .6 .6 32 28 2.667 .01  .2
i 1 +     .   .0107  .6  .6 .6 30 27 2.667 .01  <
i 1 .     .   .0122  .6  .6 .6 28 26 2.667 .01  <
i 1 .     .   .00763 .6  .6 .6 26 25 2.667 .01  .5
i 1 .     .   .00916 .6  .6 .6 24 24 2.667 .01  <
i 1 .     .   .00458 .6  .6 .6 22 23 2.667 .01  <
i 1 .     .   .0122  .6  .6 .6 20 22 2.667 .01  <
i 1 .     .   .0061  .6  .6 .6 24 21 2.667 .01  .1
i 2 106   1   .061   .04 4  4  0
i 2 +     1   .0763  .06 4  4  <
i 2 .     1   .0916  .08 4  4  <
i 2 .     1   .107   .10 4  4  <
i 2 .     1   .122   .12 4  4  <
i 2 .     1   .137   .14 4  4  <
i 2 .     1   .153   .16 4  4  <
i 2 .     1   .168   .18 4  4  1
i 1 114   1.5 .0153  .6  .6 .6 30 21 2.66  .01  1
i 1 +     .   .0107  .6  .6 .6 30 21 2.64  .01  .6
i 1 .     .   .0122  .6  .6 .6 30 21 2.62  .01  0
i 1 .     .   .00763 .6  .6 .6 30 21 2.60  .01  .8
i 1 .     .   .00916 .6  .6 .6 30 21 2.58  .01  .3
i 1 .     .   .00458 .6  .6 .6 30 21 2.56  .01  .5
i 1 .     .   .0122  .6  .6 .6 30 21 2.54  .01  1
i 1 .     .   .0061  .6  .6 .6 30 21 2.52  .01  .2
i 2 126   1   .061   .14 4  4  1
i 2 +     1   <      .16 4  4  <
i 2 .     1   <      .18 4  4  <
i 2 .     1   <      .20 4  4  <
i 2 .     1   <      .22 4  4  <
i 2 .     1   <      .24 4  4  <
i 2 .     1   <      .26 4  4  <
i 2 .     1   .122   .28 4  4  0
i 3 130   8   .0916  .04 .5 .6 2  .5
i 3 +     .   .0916  <   .5 .6 2  .5
i 3 .     .   .0916  <   .5 .6 2  .5
i 3 .     .   .0916  .16 .5 .6 2  .5
i 1 150   1   .0153  .6  .6 .6 30 21 2.52  .002 0
i 1 +     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   .0366  .6  .6 .6 30 21 2.30  .012 1
i 1 164   1   .0244  .6  .6 .6 30 21 2.00  .012 1
i 1 +     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   .061   .6  .6 .6 30 21 2.30  .002 0
</CsScore>
</CsoundSynthesizer>
