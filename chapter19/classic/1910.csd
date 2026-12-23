<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1910.csd: A Planet Between Two Stars
; Hans Mikelson. From The Csound Book, chapter 19. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1910
          setksmps  1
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
; ONE STEP EVERY TEN SAMPLES, AS ON THE CD-ROM (ksmps = 10)
          if (timeinstk()-1) % 10 != 0 kgoto play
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
play:
aoutx     =         kx*kampenv*ipanl
aouty     =         ky*kampenv*ipanr
          outch     1, aoutx, 2, aouty
          endin
</CsInstruments>
<CsScore>
t 0 400
; ins   strt  dur  amp    h    mass1  mass2  separation  pan
i 1910  0     16   0.09   .2   .5     .6     2           .7
i 1910  12    48   0.165  .15  .4     .34    1.1         .5
i 1910  36    4    0.15   .3   .5     .5     1           .2
i 1910  +     .    0.165  .3   .5     .48    1.2         <
i 1910  .     .    0.18   .3   .5     .46    1.4         <
i 1910  .     .    0.195  .3   .5     .44    1.6         <
i 1910  .     8    0.18   .3   .5     .42    1.8         .8
s
; ins   strt  dur  amp    h    mass1  mass2  separation  pan
i 1910  0     8    0.18   .04  .5     .6     2           .5
i 1910  +     .    0.18   <    .5     .6     2           .5
i 1910  .     .    0.21   <    .5     .6     2           .5
i 1910  .     .    0.21   .16  .5     .6     2           .5
</CsScore>
</CsoundSynthesizer>
