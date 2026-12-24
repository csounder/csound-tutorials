<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-kopfm-modern.csd: FM with Ratios from the Score
// Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

gmaxamp@global:i = 0.977

instr 1
  // an experiment with FM synthesis

  // p3            =         duration
  // p4            =         carrier amplitude (1 = full-volume)
  // p5            =         carrier frequency (cps)
  // p6            =         ratio of modulating pitch to carrier
  // p7            =         ratio of maximum modulation index to modulating frequency

  mfreq:i = p6 * p5                                       // modulating frequency
  mmax:i = p7 * mfreq                                     // max modulation of carrier freq. (in CPS)

  menv:k = linseg:k(1, p3 / 6, 0, p3 - (p3 / 6), 0)       // modulation envelope
  oenv:k = expseg:k(0.8, p3 / 6, 1, p3 - (p3 / 6), 0.01)  // output envelope

  mod:a = oscil:a(menv * mmax, mfreq, 1)
  aout:a = oscil:a(oenv * p4, p5 + mod, 1)

  outall aout * gmaxamp
endin
</CsInstruments>
<CsScore>
// TEST SCORE FOR FM EXPERIMENTS

// SINE TABLE

// Instr    Time Dur  CarAmp    CarPch    ModRat    MaxMod
// CLANG!!!
i 1 0 5 1 200 1.4 10

// PIANOLIKE
i 1 5 3 1 200 3 2
i 1 8 2 1 500 3 2

// DRUMS
i 1 10    .25 1 80  .6 25
i 1 10.5  .25 1 100 .6 25
i 1 10.75 .25 1 80  .6 25

i 1 11   .5 1 200  .6 25
i 1 11.5 1  1 1000 .6 5
e
</CsScore>
</CsoundSynthesizer>
