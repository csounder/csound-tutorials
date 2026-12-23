<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-20_10_3-modern.csd: FM Brass
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab31@global:i = ftgen(31, 0, 513, 7, 0, 80, 1, 80, .85, 290, .8, 63, 0)  // amplitude & index envelope

// accci:     20_10_3.orc
// synthesis: FM(20),
// FM with dynamic spectral evolution (10)
// brass settings(3)
// coded:     jpg 8/92

instr 1                                 // *****************************************************************
  dur:i = p3
  amp:i = p4
  fenv:i = 31                           // brass settings:
  fdyn:i = 31                           // amp and index envelope see flow chart
  fq1:i = cpspch(p5)                    // N1:N2 is 1:1, imax=5
  if1:i = 1                             // duration ca. .6 sec
  fq2:i = cpspch(p5)
  if2:i = 1
  imax:i = 5

  env:a = oscili:a(amp, 1 / dur, fenv)  // envelope

  dyn:a = oscili:a(fq2 * imax, 1 / dur, fdyn) // dynamic
  mod:a = oscili:a(dyn, fq2, if2)       // modulator

  a1:a = oscili:a(env, fq1 + mod, if1)  // carrier
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 20_10_3.SCO
// coded: jpg 8/92

// GEN functions
// carriers

// envelopes

// score

//     idur  iamp   pch
i 1 0 .6 .61 8.00  // scale in brass...
i 1 + .  .   8.02
i 1 . .  .   8.04
i 1 . .  .   8.05
i 1 . .  .   8.07
i 1 . .  .   8.09
i 1 . .  .   8.11
i 1 . .  .   9.00

e
</CsScore>
</CsoundSynthesizer>
