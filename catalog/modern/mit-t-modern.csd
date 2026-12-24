<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-t-modern.csd: The Hopping Balrog
// Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 11, 1)

gie0@global:i = 0.00001

instr 1
  // the hopping balrog

  // p3            =         duration (should be at least 20s)
  // p4            =         amplitude
  // p5            =         frequency (cps) (low tones good)

  modcyc:i = 8                          // number of cycles the modulation makes in total duration
  spaccyc:i = 4                         // number of cycles the spatial location makes
  maxhite:i = 10000000000               // maximum height reached by balrog (1 x 10^10)

  kf:k = oscil:k(0.15, modcyc / p3, 1)  // modulation frequency sweep
  mfreq:k = ((kf - 0.85) * p5) + p5

  kmod:k = linseg:k(0, p3, 200)         // index of modulation
  indx:k = kmod * mfreq

  hite:k = expseg:k(1, p3, maxhite)     // height envelope

  kpan:k = oscil:k(0.5, spaccyc / p3, 2) // pan sweeper (cosine)
  lamt:k = kpan + 0.5

  amod:a = oscil:a(indx, mfreq, 1)      // the FM
  afm:a = oscil:a(p4, p5 + amod, 1)

  revb:a = reverb(afm, 1)
  rev:a = revb / 11

  dryamt:k = 1 / hite
  revamt:k = 1 / sqrt(hite)

  sig:a = (afm * dryamt) + (rev * revamt)

  // panning
  lsig:a = sig * lamt
  rsig:a = sig * (1 - lamt)
  outs lsig, rsig
endin
</CsInstruments>
<CsScore>
// TEST SCORE FOR FM EXPERIMENTS

// SINE TABLE

//Instr Time Dur CarAmp CarPch
i 1     0    10  .763   100
// i1  0    40   25000     100
// i1  5    35   25000     200
// i1  10   30   25000     300
e
</CsScore>
</CsoundSynthesizer>
