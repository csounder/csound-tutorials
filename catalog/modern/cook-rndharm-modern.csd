<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-rndharm-modern.csd: Melody of Random Harmonics
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 1024, 5, 1, 1024, .001)  // Exponential decay
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 1024, 0)  // Linear decay
Tab4@global:i = ftgen(4, 0, 1024, 20, 2)  // Hanning
Tab5@global:i = ftgen(5, 0, 1024, 20, 6)  // Gaussian
Tab6@global:i = ftgen(6, 0, 1024, 7, 0, 12, 1, 1000, 1, 12, 0)  // Level

instr 1                                // Random Harmonic Sequence Generator

  levl:i = p4                          // Output level
  ipitch:i = cpspch(p5)                // Pitch
  rate:i = p6                          // Rate
  tabl:i = p7                          // Envelope shape
  det:i = p8                           // Detune

  iseed:i = rnd(1)                     // Generate random seed value
  krnd:k = randh:k(16, rate, iseed)    // Generate random steps
  krnd = int(krnd + 17)                // Quantise steps
  kscale:k = (32 - krnd) / 32          // Reduce level of high harmonics
  env:k = oscil:k(kscale, rate, tabl)  // Generate envelope table
  osc:a = oscil:a(env, ipitch * krnd + det, 1) // Generate pitches
  outall osc * levl                    // Level and output

endin
</CsInstruments>
<CsScore>
// Envelope shapes

//  Strt Leng Levl Pitch Rate Shape Detune
i 1 0.00 4.00 0.25 10.00 8.00 4     0.00
i 1 .    .    .    10.00 12.0 .     ~
i 1 .    .    .    10.00 16.0 .     ~
i 1 .    .    .    10.00 24.0 .     ~
i 1 .    .    .    10.00 32.0 .     ~
i 1 .    .    .    10.00 48.0 .     2.00
e
</CsScore>
</CsoundSynthesizer>
