<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 302.csd: FOF with a Moving Mouse
; Michael Berry. From The Csound Book, CD-ROM chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     302
; kx, ky  xyin      .01, 0, 500, 0, 300 ; WITH A MOUSE, ON YOUR OWN COMPUTER
kx        linseg    0, 2, 500, 2, 100, 2, 100, 3, 400, 1, 250 ; HERE THE "MOUSE" FOLLOWS A PATH
ky        linseg    0, 4, 0, 2, 60, 2, 150, 1.5, 240, .5, 0
asig      fof       .5, p4, p5+kx, ky*.02, 40, .003, .02, .007, 200, 1, 2, p3
          outall    asig*.6
          endin
</CsInstruments>
<CsScore>
f1   0  4097  10 1           ; sine wave
f2   0  1025  5 .0001 1024 1 ; attack of a formant

; ins  strt  dur  freq  form
i 302  0     10   300   650
</CsScore>
</CsoundSynthesizer>
