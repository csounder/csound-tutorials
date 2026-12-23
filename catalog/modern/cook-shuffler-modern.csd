<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-shuffler-modern.csd: Loop Shuffler
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "dl_break4.aif", 0, 4, 0)  // Sample
Tab2@global:i = ftgen(2, 0, 8193, -7, 0, 8192, 1)  // Index ramp
Tab3@global:i = ftgen(3, 0, 8193, -7, 0, 296, 1, 7600, 1, 296, 0)  // Envelope trapezoid

instr 1                                // Divides Sample1 into equal slices then replays in random order
  setksmps 1

  levl:i = p4 * 0.95                   // Output level
  rate:i = p5                          // Rate
  step:i = p6 / 2                      // Number of slices
  leng:i = ftsr(1) / ftlen(1)          // Sample1 length
  iseed:i = rnd(1)                     // Generate random seed value

  krnd:k = randh:k(step, rate, iseed)  // Generate random steps
  krnd = int(krnd + step) / step * 2   // Quantise steps
  ramp:k = oscili:k(1 / rate, rate, 2) // Generate index ramp
  env:k = oscili:k(1, rate, 3)         // Generate envelope
  ind:k = (krnd + ramp) * leng         // Calculate and scale index
  samp:a = table3:a(ind, 1, 1, 0, 1)   // Index drumloop2.aif
  outall samp * env * levl             // Level, envelope and output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Rate Steps
i 1 0.00 2.00 1.00 3.71 21.0
i 1 2.00 .    .    45.7 1000
e
</CsScore>
</CsoundSynthesizer>
