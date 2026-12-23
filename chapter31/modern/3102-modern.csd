<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3102-modern.csd: NLFILT: The Nonlinear Filter
// New in this edition, for chapter 31 of The Csound Book. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 3102                                   // noise bursts in a nonlinear filter
  burst:a = rand:a(linseg:k(1, 0.1, 0, 1, 0))  // a tenth of a second of noise
  env:k = linseg(0, 0.02, 1, p3 - 0.12, 1, 0.1, 0)
  outall(dcblock2(nlfilt(burst, p4, p5, p6, p7, p8)) * env * p9)
endin
</CsInstruments>
<CsScore>
// THE DELAY L SETS THE PITCH. A LONGER ONE SOUNDS LOWER.
//ins   strt  dur  a    b    d   C     L    gain
i 3102  0     2    0    0    .7  1.15  60   .5
i 3102  2.2   2    0    0    .9  1     130  .5
i 3102  4.4   2    .35  -.3  .7  .7    200  .5
i 3102  6.6   2    0    0    .9  1.15  200  .5
</CsScore>
</CsoundSynthesizer>
