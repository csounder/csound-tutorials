<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-slicer-modern.csd: Slice and Repeat Time Stretch
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "dl_break3.aif", 0, 4, 0)  // drumloop2.aif
Tab2@global:i = ftgen(2, 0, 8193, -7, 0, 8192, 1)  // Index ramp
Tab3@global:i = ftgen(3, 0, 8193, -7, 0, 96, 1, 8000, 1, 96, 0)  // Envelope trapezoid

instr 1                                 // Advances through Sample by repeating slices
  setksmps 1

  levl:i = p4 * 0.93                    // Output level
  rate:i = p5                           // Slicing rate
  shift:i = p6                          // Distance traversed through Sample1
  istep:i = rate * p3                   // Number of steps
  leng:i = ftsr(1) / ftlen(1)           // Sample1 length

  kstep:k = oscili:k(istep, 1 / p3, 2)  // Generate ramp at 1/p3
  kstep = (int(kstep)) / (istep - 1)    // Quantise ramp
  ramp:k = oscili:k(1 / rate, rate, 2)  // Generate ramp at irate
  env:k = oscili:k(1, rate, 3)          // Generate envelope
  ind:k = (kstep * shift + ramp) * leng // Calculate and scale index
  samp:a = table3:a(ind, 1, 1, 0, 1)    // drumloop2 indexing
  aout:a = samp * env * levl            // Calculate and scale output
  outall aout                           // Output

endin
</CsInstruments>
<CsScore>
//Strt Leng Levl Rate Traversed: 1=100%
i 1    0.00 4.00 1.00 12.0       1.00
e
</CsScore>
</CsoundSynthesizer>
