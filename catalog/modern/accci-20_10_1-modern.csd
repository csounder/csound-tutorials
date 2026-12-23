<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-20_10_1-modern.csd: FM Bell, ACCCI Version
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab51@global:i = ftgen(51, 0, 513, 5, 1, 513, .0001)
Tab52@global:i = ftgen(52, 0, 513, 5, 1, 513, .001)

// accci:     20_10_1.orc
// synthesis: FM(20),
// FM with dynamic spectral evolution (10)
// bell settings(1)
// source:    Chowning (1973)
// coded:     jpg 8/92

instr 1                                 // *****************************************************************
  dur:i = p3
  amp:i = p4
  fenv:i = 51                           // bell settings:
  fdyn:i = 52                           // amp and index envelopes are exponential
  fq1:i = cpspch(p5) * 5                // decreasing, N1:N2 is 5:7, imax=10
  if1:i = 1                             // duration = 15 sec
  fq2:i = cpspch(p5) * 7
  if2:i = 1
  imax:i = 10

  env:a = oscili:a(amp, 1 / dur, fenv)  // envelope

  dyn:a = oscili:a(fq2 * imax, 1 / dur, fdyn) // dynamic
  mod:a = oscili:a(dyn, fq2, if2)       // modulator

  a1:a = oscili:a(env, fq1 + mod, if1)  // carrier
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 20_10_1.SCO
// coded: jpg 8/92

// GEN functions
// carrier

// envelopes

// score

//        idur iamp  ifq1
i 1 0 15 .244 5.07
e
</CsScore>
</CsoundSynthesizer>
