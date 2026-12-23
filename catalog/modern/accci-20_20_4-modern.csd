<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-20_20_4-modern.csd: Two Carriers for a Fixed Formant
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab31@global:i = ftgen(31, 0, 513, 7, 0, 85, 1, 85, .75, 258, .59, 85, 0)  // amplitude & index envelope

// accci:     20_20_4.orc
// synthesis: FM(20),
// double-carrier FM, dynamic spectral evolution (20)
// synthesizing a formant region (1)
// source:    Chowning(1973)
// notes:     I am using the brass settings of 20_10_3.ORC
// coded:     jpg 10/93

instr 1                                                 // *****************************************************************
  dur:i = p3
  amp:i = p4 / 2
  fenv:i = 31                                           // brass settings:
  fdyn:i = 31                                           // amp and index envelope as 20_10_3
  fq1:i = p5
  fqmod:i = p5
  max1:i = p6
  max2:i = p7
  imin:i = 2
  form:i = 2100                                         // fixed formant region at about 2100 Hz
  fq2:i = int((form / fq1) + 0.5) * fq1                 // make formant p5 dependent

  env:k = oscili:k(amp, 1 / dur, fenv)                  // envelope

  dyn:k = oscili:k(fq2 * (max2 - imin), 1 / dur, fdyn)  // index
  dyn = (fq2 * imin) + dyn                              // add minimum value
  mod:a = oscili:a(dyn, fqmod, 1)                       // modulator

  a1:a = oscili:a(env, fq1 + mod, 1)                    // carrier 1
  a2:a = oscili:a(env * 2, fq2 + (mod * (max2 / max1)), 1) // carrier 2
  outall a1 + a2

endin
</CsInstruments>
<CsScore>
// ACCCI: 20_20_4.SCO
// coded: jpg 8/92

// GEN functions
// carriers

// envelopes

// score

//     idur iamp   ifq1 imax1 imax2
i 1 0 1 .244 300 3 1.5
i 1 2 1 .    200 . .
i 1 4 1 .    400 . .
e
</CsScore>
</CsoundSynthesizer>
