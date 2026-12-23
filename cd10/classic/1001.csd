<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1001.csd: Vectorial Synthesis with Four Sounds
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 10. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1001              ; THE JOYSTICK MOVES BETWEEN FOUR SOUNDS
kx        oscili    .5, p5, 1         ; THE PATH OF THE JOYSTICK
ky        oscili    .5, p6, 1, .25
kx        =         kx+.5             ; FROM 0 (LEFT) TO 1 (RIGHT)
ky        =         ky+.5             ; FROM 0 (BOTTOM) TO 1 (TOP)
kenv      linseg    0, .3, .2, p3-.8, .2, .5, 0
ifreq     =         cpspch(p4)
a1        oscili    kenv, ifreq, 1    ; A: LOWER LEFT
a2        oscili    kenv, ifreq*1.002, 2 ; B: LOWER RIGHT
a3        oscili    kenv, ifreq*.998, 3 ; C: UPPER LEFT
a4        oscili    kenv, ifreq*1.001, 4 ; D: UPPER RIGHT
aout      =         a1*(1-kx)*(1-ky)+a2*kx*(1-ky)+a3*(1-kx)*ky+a4*kx*ky
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                   ; A: sine wave
f2   0  8192  10 1 .5 .33 .25 .2 .17 .14 .125 .11 .1 ; B: sawtooth
f3   0  8192  10 1 0 .33 0 .2 0 .14 0 .11            ; C: square
f4   0  8192  10 0 0 0 0 0 0 0 1 0 0 .7 0 .5         ; D: high partials

; ins   strt  dur  pch   xspeed  yspeed
i 1001  0     12   7.00  .2      .13
i 1001  0     12   7.07  .2      .13
i 1001  0     12   8.03  .2      .13
</CsScore>
</CsoundSynthesizer>
