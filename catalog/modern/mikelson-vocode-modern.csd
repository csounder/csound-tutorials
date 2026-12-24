<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-vocode-modern.csd: Hamlet Vocoder with 21 Bands
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// 21 band vocoder
// coded by hans mikelson 5/30/1998
zakinit 50, 50              // Initialize the zak system

// Disk Input Stereo
instr 3

  amp:i = p4                // Amplitude
  rate:i = p5               // Read rate
  sndin:i = p6              // Sound input file
  outch1:i = p7             // Output channel 1
  outch2:i = p8             // Output channel 2

  in1:a = diskin:a("hamlet.aif", rate) // Read stereo input

  in2:a = in1

  zaw in1, outch1           // Output to audio channel 1
  zaw in2, outch2           // Output to audio channel 2

endin

// Sawtooth (Band Limited Impulse Train)
instr 4

  dur:i = p3                // Duration
  amp:i = p4                // Amplitude
  fqc:i = cpspch(p5)        // Note to frequency
  panl:i = sqrt(p6)         // Pan left
  panr:i = sqrt(1 - p6)     // Pan Right
  outch1:i = p7             // Output Channel 1
  outch2:i = p8             // Output Channel 2

  dclik:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  pulse:a = buzz(1, fqc, sr / 2 / fqc, 1) // Avoid aliasing
  sawdc:a = integ:a(pulse)  // Integrating the pulses makes a saw wave
  axn:a = sawdc - 0.5       // Shift DC offset

  outl:a = dclik * axn * panl // De-click & pan
  outr:a = dclik * axn * panr
  zawm outl, outch1         // Write to output channels
  zawm outr, outch2

endin

// PWM (Band Limited Impulse Train)
instr 5

  dur:i = p3                // Duration
  amp:i = p4                // Amplitude
  ifqc:i = cpspch(p5)       // Note to frequency
  panl:i = sqrt(p6)         // Pan left
  panr:i = sqrt(1 - p6)     // Pan Right
  outch1:i = p7             // Output Channel 1
  outch2:i = p8             // Output Channel 2
  modrate:i = p9
  modepth:i = p10

  dclik:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  klfo:k = oscili:k(modepth, modrate, 1)
  kfqc:k = ifqc * (1 + klfo)

  pulse1:a = buzz(1, ifqc, sr / 2 / ifqc, 1) // Avoid aliasing
  pulse2:a = vdelay(pulse1, 1000 / kfqc / 2, 1000 / ifqc)
  vpw:a = pulse1 - pulse2   // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)
  axn:a = butterhp(pwmdc, 10) // remove DC offset caused by integ

  outl:a = dclik * axn * panl // De-click & pan
  outr:a = dclik * axn * panr
  zawm outl, outch1         // Write to output channels
  zawm outr, outch2

  // outs     aoutl, aoutr

endin

// 21 band vocoder
// derived from pinkston's
instr 10

  amp:i = p4                // amplitude
  sigm:a = zar(p5)          // modulator
  sigc:a = zar(p6)          // carrier
  ipan:i = p7               // pan
  fqc1:i = p8               // low frequency
  fqcf:i = p9               // high frequency
  ibw:i = p10               // bandwidth factor
  step:i = pow:i(p9 / p8, 0.05) // find step-size to go from low to high

  // compute the center frequency for each band.
  fqc2:i = fqc1 * step
  fqc3:i = fqc2 * step
  fqc4:i = fqc3 * step
  fqc5:i = fqc4 * step
  fqc6:i = fqc5 * step
  fqc7:i = fqc6 * step
  fqc8:i = fqc7 * step
  fqc9:i = fqc8 * step
  fqc10:i = fqc9 * step
  fqc11:i = fqc10 * step
  fqc12:i = fqc11 * step
  fqc13:i = fqc12 * step
  fqc14:i = fqc13 * step
  fqc15:i = fqc14 * step
  fqc16:i = fqc15 * step
  fqc17:i = fqc16 * step
  fqc18:i = fqc17 * step
  fqc19:i = fqc18 * step
  fqc20:i = fqc19 * step
  fqc21:i = fqc20 * step

  // Bandpass filter the modulator
  am1:a = butterbp(sigm, fqc1, fqc1 / 20 * ibw)
  am2:a = butterbp(sigm, fqc2, fqc2 / 20 * ibw)
  am3:a = butterbp(sigm, fqc3, fqc3 / 20 * ibw)
  am4:a = butterbp(sigm, fqc4, fqc4 / 20 * ibw)
  am5:a = butterbp(sigm, fqc5, fqc5 / 20 * ibw)
  am6:a = butterbp(sigm, fqc6, fqc6 / 20 * ibw)
  am7:a = butterbp(sigm, fqc7, fqc7 / 20 * ibw)
  am8:a = butterbp(sigm, fqc8, fqc8 / 20 * ibw)
  am9:a = butterbp(sigm, fqc9, fqc9 / 20 * ibw)
  m10:a = butterbp(sigm, fqc10, fqc10 / 20 * ibw)
  m11:a = butterbp(sigm, fqc11, fqc11 / 20 * ibw)
  m12:a = butterbp(sigm, fqc12, fqc12 / 20 * ibw)
  m13:a = butterbp(sigm, fqc13, fqc13 / 20 * ibw)
  m14:a = butterbp(sigm, fqc14, fqc14 / 20 * ibw)
  m15:a = butterbp(sigm, fqc15, fqc15 / 20 * ibw)
  m16:a = butterbp(sigm, fqc16, fqc16 / 20 * ibw)
  m17:a = butterbp(sigm, fqc17, fqc17 / 20 * ibw)
  m18:a = butterbp(sigm, fqc18, fqc18 / 20 * ibw)
  m19:a = butterbp(sigm, fqc19, fqc19 / 20 * ibw)
  m20:a = butterbp(sigm, fqc20, fqc20 / 20 * ibw)
  m21:a = butterbp(sigm, fqc21, fqc21 / 20 * ibw)

  // Bandpass filter the carrier
  ac1:a = butterbp(sigc, fqc1, fqc1 / 20 * ibw)
  ac2:a = butterbp(sigc, fqc2, fqc2 / 20 * ibw)
  ac3:a = butterbp(sigc, fqc3, fqc3 / 20 * ibw)
  ac4:a = butterbp(sigc, fqc4, fqc4 / 20 * ibw)
  ac5:a = butterbp(sigc, fqc5, fqc5 / 20 * ibw)
  ac6:a = butterbp(sigc, fqc6, fqc6 / 20 * ibw)
  ac7:a = butterbp(sigc, fqc7, fqc7 / 20 * ibw)
  ac8:a = butterbp(sigc, fqc8, fqc8 / 20 * ibw)
  ac9:a = butterbp(sigc, fqc9, fqc9 / 20 * ibw)
  c10:a = butterbp(sigc, fqc10, fqc10 / 20 * ibw)
  c11:a = butterbp(sigc, fqc11, fqc11 / 20 * ibw)
  c12:a = butterbp(sigc, fqc12, fqc12 / 20 * ibw)
  c13:a = butterbp(sigc, fqc13, fqc13 / 20 * ibw)
  c14:a = butterbp(sigc, fqc14, fqc14 / 20 * ibw)
  c15:a = butterbp(sigc, fqc15, fqc15 / 20 * ibw)
  c16:a = butterbp(sigc, fqc16, fqc16 / 20 * ibw)
  c17:a = butterbp(sigc, fqc17, fqc17 / 20 * ibw)
  c18:a = butterbp(sigc, fqc18, fqc18 / 20 * ibw)
  c19:a = butterbp(sigc, fqc19, fqc19 / 20 * ibw)
  c20:a = butterbp(sigc, fqc20, fqc20 / 20 * ibw)
  c21:a = butterbp(sigc, fqc21, fqc21 / 20 * ibw)

  // Balance carrier level to modulator level.
  ao1:a = balance(ac1, am1)
  ao2:a = balance(ac2, am2)
  ao3:a = balance(ac3, am3)
  ao4:a = balance(ac4, am4)
  ao5:a = balance(ac5, am5)
  ao6:a = balance(ac6, am6)
  ao7:a = balance(ac7, am7)
  ao8:a = balance(ac8, am8)
  ao9:a = balance(ac9, am9)
  o10:a = balance(c10, m10)
  o11:a = balance(c11, m11)
  o12:a = balance(c12, m12)
  o13:a = balance(c13, m13)
  o14:a = balance(c14, m14)
  o15:a = balance(c15, m15)
  o16:a = balance(c16, m16)
  o17:a = balance(c17, m17)
  o18:a = balance(c18, m18)
  o19:a = balance(c19, m19)
  o20:a = balance(c20, m20)
  o21:a = balance(c21, m21)

  // Add up the carriers and output with panning.
  aout:a = (ao1 + ao2 + ao3 + ao4 + ao5 + ao6 + ao7 + ao8 + ao9 + o10 + o11 + o12 + o13 + o14 + o15 + o16 + o17 + o18 + o19 + o20 + o21) * amp / ibw

  outs aout * sqrt(ipan), aout * sqrt(1 - ipan)

endin

// 8 Band Vocoder
instr 11

  amp:i = p4                // Amplitude
  sigm:a = zar(p5)          // Modulator
  sigc:a = zar(p6)          // Carrier
  ipan:i = p7               // Pan
  fqmtab:i = p8             // Modular Frequency Table
  fqctab:i = p9             // Carrier Frequency Table
  ibw:i = p10               // Bandwidth factor

  // Compute the center frequency for each band.
  fqm1:i = table:i(0, fqmtab)
  fqm2:i = table:i(1, fqmtab)
  fqm3:i = table:i(2, fqmtab)
  fqm4:i = table:i(3, fqmtab)
  fqm5:i = table:i(4, fqmtab)
  fqm6:i = table:i(5, fqmtab)
  fqm7:i = table:i(6, fqmtab)
  fqm8:i = table:i(7, fqmtab)

  // Compute center frequency for each carrier band.
  // Note that you can rebuild based on different frequencies
  fqc1:i = table:i(0, fqctab)
  fqc2:i = table:i(1, fqctab)
  fqc3:i = table:i(2, fqctab)
  fqc4:i = table:i(3, fqctab)
  fqc5:i = table:i(4, fqctab)
  fqc6:i = table:i(5, fqctab)
  fqc7:i = table:i(6, fqctab)
  fqc8:i = table:i(7, fqctab)

  // Bandpass filter the modulator
  am1:a = butterbp(sigm, fqm1, fqm1 / 20 * ibw)
  am2:a = butterbp(sigm, fqm2, fqm2 / 20 * ibw)
  am3:a = butterbp(sigm, fqm3, fqm3 / 20 * ibw)
  am4:a = butterbp(sigm, fqm4, fqm4 / 20 * ibw)
  am5:a = butterbp(sigm, fqm5, fqm5 / 20 * ibw)
  am6:a = butterbp(sigm, fqm6, fqm6 / 20 * ibw)
  am7:a = butterbp(sigm, fqm7, fqm7 / 20 * ibw)
  am8:a = butterbp(sigm, fqm8, fqm8 / 20 * ibw)

  // Bandpass filter the carrier
  ac1:a = butterbp(sigc, fqc1, fqc1 / 20 * ibw)
  ac2:a = butterbp(sigc, fqc2, fqc2 / 20 * ibw)
  ac3:a = butterbp(sigc, fqc3, fqc3 / 20 * ibw)
  ac4:a = butterbp(sigc, fqc4, fqc4 / 20 * ibw)
  ac5:a = butterbp(sigc, fqc5, fqc5 / 20 * ibw)
  ac6:a = butterbp(sigc, fqc6, fqc6 / 20 * ibw)
  ac7:a = butterbp(sigc, fqc7, fqc7 / 20 * ibw)
  ac8:a = butterbp(sigc, fqc8, fqc8 / 20 * ibw)

  // Balance carrier level to modulator level.
  ao1:a = balance(ac1, am1)
  ao2:a = balance(ac2, am2)
  ao3:a = balance(ac3, am3)
  ao4:a = balance(ac4, am4)
  ao5:a = balance(ac5, am5)
  ao6:a = balance(ac6, am6)
  ao7:a = balance(ac7, am7)
  ao8:a = balance(ac8, am8)

  // Add up the carriers and output with panning.
  aout:a = (ao1 + ao2 + ao3 + ao4 + ao5 + ao6 + ao7 + ao8) * amp / ibw

  outs aout * sqrt(ipan), aout * sqrt(1 - ipan)

endin

// Zak Clear
instr 99

  zacl 0, 50
  zkcl 0, 50

endin
</CsInstruments>
<CsScore>
//  Sta Dur  Amp Rate In Out1 Out2
i 3 0   8.69 1   1    11 1    2

//    Sta  Dur   Amp    Fqc   Pan  Out1  Out2
// I4  0    4.1   10000  7.04  .5   3     4
// I4  0    4.1   10000  7.07  .5   3     4
// I4  0    4.1   10000  8.00  .5   3     4
// I4  0    4.1   10000  8.05  .5   3     4

// I4  4    4.59  10000  6.10  .5   3     4
// I4  4    4.59  10000  7.03  .5   3     4
// I4  4    4.59  10000  8.07  .5   3     4
// I4  4    4.59  10000  9.00  .5   3     4

//  Sta Dur Amp  Fqc  Pan Out1 Out2 ModRate ModDepth
i 5 0   4.1 .305 7.04 .5  3    4    1       .4
i 5 0   4.1 .305 7.07 .8  3    4    1       .4
i 5 0   4.1 .305 8.00 .5  3    4    1       .4
i 5 0   4.1 .305 8.05 .1  3    4    1       .4

i 5 4 4.59 .305 6.10 .5 3 4 1 .4
i 5 4 4.59 .305 7.03 .2 3 4 1 .4
i 5 4 4.59 .305 8.07 .5 3 4 1 .4
i 5 4 4.59 .305 9.00 .9 3 4 1 .4

//   Sta Dur  Amp InM InC Pan LowFqc HiFqc Width
i 10 0   8.69 1.0 1   3   1   100    8000  .5
i 10 0   8.69 1.0 2   4   0   100    8000  .5

//    Sta  Dur
i 99 0 8.69
</CsScore>
</CsoundSynthesizer>
