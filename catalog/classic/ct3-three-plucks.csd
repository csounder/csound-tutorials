<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-three-plucks.csd: Three Methods of pluck
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
a1        pluck     p4, p5, p5, 0, 1, 0, 0   ; p4=AMP, p5=FREQ
          outall    a1
          endin

          instr     2
a1        pluck     p4, p5, p5, 0, 2, p6, 0  ; p4=AMP, p5=FREQ p6=SMOOTHFAC
          outall    a1
          endin

          instr     3
a1        pluck     p4, p5, p5, 0, 3, p6, 0  ; p4=AMP, p5=FREQ, p6=GRAINFAC
          outall    a1
          endin
</CsInstruments>
<CsScore>
; miller test pluck score #1 - 11pm 3.22
; lotsa plucks here!

i 1 0 .0928798 .842 80
s
i 1 .1   .1 .211 160
i 1 .6   .1 .281 240
i 1 1.1  .1 .351 320
i 1 1.6  .1 .491 400
i 1 2.10 .1 .421 480
i 1 2.60 .1 .562 560

i 2 3  5 .14  1000 5
i 2 5  6 .211 2000 4
i 2 7  7 .281 3000 3
i 2 9  8 .351 4000 2
i 2 11 2 .491 5000 1
i 2 13 3 .421 6000 6
i 2 15 5 .562 7000 7

i 3 17 .5  .14  80  .1
i 3 19 .6  .211 90  .2
i 3 21 .7  .281 100 .3
i 3 23 .8  .351 110 .4
i 3 25 .9  .491 120 .5
i 3 27 1   .421 130 .6
i 3 29 1.1 .562 140 .7
e
</CsScore>
</CsoundSynthesizer>
