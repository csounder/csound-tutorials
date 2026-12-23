<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-20_10_4-modern.csd: FM Clarinet
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab51@global:i = ftgen(51, 0, 1024, 5, .0001, 200, 1, 674, 1, 150, .0001)  // amplitude envelope
Tab52@global:i = ftgen(52, 0, 1024, 5, 1, 1024, .0001)  // index envelope

// accci:     20_10_4.orc
// synthesis: FM(20),
// FM with dynamic spectral evolution (10)
// clarinet settings(3)
// source:    Chowning (1973)
// coded:     jpg 8/92

instr 1                                 // *****************************************************************
  dur:i = p3
  amp:i = p4
  fenv:i = 51                           // clarinet settings:
  fdyn:i = 52                           // amp and index envelope see flow chart
  fq1:i = cpspch(p5) * 3                // N1:N2 is 3:2, imax=5
  if1:i = 1                             // duration ca. .5 sec
  fq2:i = cpspch(p5) * 2
  if2:i = 1
  imax:i = p6
  imin:i = 2

  env:a = oscili:a(amp, 1 / dur, fenv)  // envelope

  dyn:a = oscili:a(fq2 * (imax - imin), 1 / dur, fdyn) // index
  dyn = (fq2 * imin) + dyn              // add minimum value
  mod:a = oscili:a(dyn, fq2, if2)       // modulator

  a1:a = oscili:a(env, fq1 + mod, if1)  // carrier
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 20_10_4.SCO
// coded: jpg 8/92

// GEN functions
// carriers

// envelopes

// score

//     idur iamp   pch imax
i 1 0 .5 .244 8.00 4  // scale by clarinet
i 1 + .  .    8.02 .
i 1 . .  .    8.04 .
i 1 . .  .    8.05 .
i 1 . .  .    8.07 .
i 1 . .  .    8.09 .
i 1 . .  .    8.11 .
i 1 . .  .    9.00 .

e
</CsScore>
</CsoundSynthesizer>
