<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3102.csd: NLFILT: The Nonlinear Filter
; New in this edition, for chapter 31 of The Csound Book. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3102              ; NOISE BURSTS IN A NONLINEAR FILTER
ka        =         p4
kb        =         p5
kd        =         p6                ; AMOUNT OF NONLINEARITY
kC        =         p7
kL        =         p8                ; DELAY IN SAMPLES
kburst    linseg    1, .1, 0, 1, 0   ; A TENTH OF A SECOND OF NOISE
ain       rand      kburst
aout      nlfilt    ain, ka, kb, kd, kC, kL
aout      dcblock2  aout
kenv      linseg    0, .02, 1, p3-.12, 1, .1, 0
          outall    aout*kenv*p9
          endin
</CsInstruments>
<CsScore>
; THE DELAY L SETS THE PITCH. A LONGER ONE SOUNDS LOWER.
; ins   strt  dur  a    b    d   C     L    gain
i 3102  0     2    0    0    .7  1.15  60   .5
i 3102  2.2   2    0    0    .9  1     130  .5
i 3102  4.4   2    .35  -.3  .7  .7    200  .5
i 3102  6.6   2    0    0    .9  1.15  200  .5
</CsScore>
</CsoundSynthesizer>
