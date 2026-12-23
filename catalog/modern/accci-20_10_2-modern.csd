<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-20_10_2-modern.csd: FM Wood Drum
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab31@global:i = ftgen(31, 0, 512, 7, 1, 64, 0, 448, 0)  // index envelope
Tab51@global:i = ftgen(51, 0, 513, 5, .8, 113, 1, 10, 1, 390, .0001)  // amplitude envelope

// accci:     20_10_2.orc
// synthesis: FM(20),
// FM with dynamic spectral evolution (10)
// wood-drum settings(2)
// source:    Chowning(1973)
// coded:     jpg 8/92

instr 1                                 // *****************************************************************
  dur:i = p3
  amp:i = p4
  fenv:i = 51                           // wood drum settings:
  fdyn:i = 31                           // amp and index envelopes see flow chart
  fq1:i = cpspch(p5) * 16               // N1:N2 is 80:55 = 16:11, imax=25
  if1:i = 1                             // duration = .2 sec
  fq2:i = cpspch(p5) * 11
  if2:i = 1
  imax:i = 25

  env:a = oscili:a(amp, 1 / dur, fenv)  // envelope

  dyn:a = oscili:a(fq2 * imax, 1 / dur, fdyn) // dynamic
  mod:a = oscili:a(dyn, fq2, if2)       // modulator

  a1:a = oscili:a(env, fq1 + mod, if1)  // carrier
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 20_10_2.SCO
// coded: jpg 8/92

// GEN functions
// carriers
// envelopes

// score
//     idur  iamp   pch
i 1 0 .2 .244 3.00  // scale in wood drum...
i 1 + .  .    3.02
i 1 . .  .    3.04
i 1 . .  .    3.05
i 1 . .  .    3.07
i 1 . .  .    3.09
i 1 . .  .    3.11
i 1 . .  .    4.00
s
i 1 2 .2 .244 2.00  // an octave lower
i 1 + .  .    2.02
i 1 . .  .    2.04
i 1 . .  .    2.05
i 1 . .  .    2.07
i 1 . .  .    2.09
i 1 . .  .    2.11
i 1 . .  .    3.00
e
</CsScore>
</CsoundSynthesizer>
