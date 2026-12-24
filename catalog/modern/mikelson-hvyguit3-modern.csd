<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-hvyguit3-modern.csd: Heavy Guitar, with Riff
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 11, 20)

// Modified Hyperbolic Distortion
// Coded by Hans Mikelson October 1998
zakinit 50, 50

// plucked instrument
instr 1

  dur:i = p3                              // Duration
  amp:i = p4                              // Amplitude
  pch:i = cpspch(p5)                      // Pitch
  tab1:i = p6
  ioutch:i = p7                           // Out Channel

  sig:a = pluck(amp, pch, pch, tab1, 1)   // Generate a plucked tone
  zawm sig, ioutch                        // Mix to the Zak channel

endin

// sine wave
instr 2

  dur:i = p3                              // Duration
  amp:i = p4                              // Amplitude
  fqc:i = cpspch(p5)                      // Pitch
  tab1:i = p6
  ioutch:i = p7                           // Out Channel

  sig:a = oscil:a(amp, fqc, tab1)         // Generate a plucked tone
  zawm sig, ioutch                        // Mix to the Zak channel

endin

// distortion
instr 10

  dur:i = p3
  pregn:k = p4 / 1000                     // Pregain/Overdrive
  postg:k = p5 * 20000                    // Postgain/Volume
  ka1:k = (p6 - 0.5) / 8000               // Shape 1 0=flat
  ka2:k = (p7 - 0.5) / 8000               // Shape 2
  iinch:i = p8                            // Input Channel
  ioutch:i = p9                           // Output Channel
  outlvl:i = p10                          // Output Level

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // DeClick Envelope

  sig:a = zar(iinch)

  ax1:a = sig * (pregn + ka1)             // Precalculate a few values to save time
  ax2:a = -sig * (pregn + ka2)
  ax3:a = sig * pregn

  aout:a = (exp(ax1) - exp(ax2)) / (exp(ax3) + exp(-ax3)) * postg // modified tanh distortion

  zaw aout * dclick, ioutch               // Output the result
  outs (aout * dclick * outlvl) / 32768, (aout * dclick * outlvl) / 32768 // Output the result

endin

// distortion 2
instr 11

  dur:i = p3
  pregn:k = p4 / 8000                     // Pregain/Overdrive
  postg:k = p5 * 20000                    // Postgain/Volume
  ka1:k = p6 / 8000                       // Shape 1 0=flat
  ka2:k = p7 / 8000                       // Shape 2
  rect:i = p8                             // Rectification
  iinch:i = p9                            // Input Channel
  ioutch:i = p10                          // Output Channel
  outlvl:i = p11                          // Output Level

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // DeClick Envelope

  sig:a = zar(iinch)
  krms:k = rms(sig, 10)
  sig = sig + rect * krms

  offs1:k = rect * krms * (p4 / 1000 + (p6 - 0.5) / 8000)
  offs2:k = -rect * krms * (p4 / 1000 + (p7 - 0.5) / 8000)
  offs3:k = rect * krms * p4 / 1000
  offs:k = (exp(offs1) - exp(offs2)) / (exp(offs3) + exp(-offs3))

  ax1:a = sig * (pregn + ka1)             // Precalculate a few values to save time
  ax2:a = -sig * (pregn + ka2)
  ax3:a = sig * pregn

  aout:a = ((exp(ax1) - exp(ax2)) / (exp(ax3) + exp(-ax3)) - offs) * postg // modified tanh distortion

  zaw aout * dclick, ioutch               // Output the result
  outs (aout * dclick * outlvl) / 32768, (aout * dclick * outlvl) / 32768 // Output the result

endin

// distortion 3
instr 12

  dur:i = p3
  pregn:k = p4                            // Pregain/Overdrive
  postg:k = p5                            // Postgain/Volume
  ka1:k = p6                              // Shape 1 0=flat
  ka2:k = p7                              // Shape 2
  iinch:i = p8                            // Input Channel
  ioutch:i = p9                           // Output Channel
  outlvl:i = p10                          // Output Level

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // DeClick Envelope

  sig:a = zar(iinch)

  aout:a = distort1(sig, pregn, postg, ka1, ka2) // modified tanh distortion

  zaw aout * dclick, ioutch               // Output the result
  outs (aout * dclick * outlvl) / 32768, (aout * dclick * outlvl) / 32768 // Output the result

endin

// Wah-Wah
instr 16

  rate:i = p4                             // Auto Wah Rate
  depth:i = p5                            // Low Pass Depth
  low:i = p6                              // Minimum Frequency
  fmix:i = p7 / 1000                      // Formant Mix
  tab1:i = p8                             // Wave form table
  zin:i = p9                              // Input Channel

  osc1:k = oscil:k(0.5, rate, tab1, 0.25) // Oscilator
  osc2:k = osc1 + 0.5                     // Rescale for 0-1
  osc3:k = osc2                           // Formant Depth 0-1

  lopass:k = depth * osc2 + low           // Low pass filter range
  form1:k = 430 * osc2 + 300              // Formant 1 range
  amp1:k = ampdb(-2 * osc3 + 59) * fmix   // Formant 1 level
  form2:k = 220 * osc2 + 870              // Formant 2 range
  amp2:k = ampdb(-14 * osc3 + 55) * fmix  // Formant 2 level
  form3:k = 200 * osc2 + 2240             // Formant 3 range
  amp3:k = ampdb(-15 * osc3 + 32) * fmix  // Formant 3 level

  sig:a = zar(zin)                        // Read input channel

  filt:a = butterlp(sig, lopass)          // Low pass filter

  res1:a = reson(filt, form1, form1 / 8)  // Compute some formants
  res2:a = reson(filt, form2, form1 / 8)  // to add character to the
  res3:a = reson(filt, form3, form1 / 8)  // sound

  resbal1:a = balance(res1, filt)         // Adjust formant levels
  resbal2:a = balance(res2, filt)
  resbal3:a = balance(res3, filt)

  aout:a = filt + amp1 * resbal1 + amp2 * resbal2 + amp3 * resbal3

  outs aout / 32768, aout / 32768

endin

// Clear Zak
instr 99
  zacl 0, 50
  zkcl 0, 50
endin
</CsInstruments>
<CsScore>
// MODIFIED HYPERBOLIC TANGENT DISTORTION
// CODED BY HANS MIKELSON OCTOBER 1998

// SINE
//     Sta  Dur  Amp    Pitch  Table  OutCh
// i2   0    1    25000  7.00   1      1

// PLUCK
//  Sta Dur Amp   Pitch Table OutCh
i 1 0   1   15000 7.00  0     1
i 1 0   1   15000 7.07  0     1
i 1 1   1   15000 8.00  0     1
i 1 1   .25 15000 7.05  0     1
i 1 +   .25 15000 7.07  0     1
i 1 .   .25 15000 7.10  0     1
i 1 .   .25 15000 8.00  0     1
i 1 2   1   15000 6.00  0     1
i 1 2   1   15000 7.00  0     1

// DISTORTION
//   Sta Dur Overdrive Gain Shape1 Shape2 Rect InCh OutCh Output
i 11 0   3   2         .5   .2     0      0    1    2     1

// PLUCK
//  Sta Dur Amp   Pitch Table OutCh
i 1 3   1   15000 7.00  0     1
i 1 3   1   15000 7.07  0     1
i 1 4   1   15000 8.00  0     1
i 1 4   .25 15000 7.05  0     1
i 1 +   .25 15000 7.07  0     1
i 1 .   .25 15000 7.10  0     1
i 1 .   .25 15000 8.00  0     1
i 1 5   1   15000 6.00  0     1
i 1 5   1   15000 7.00  0     1

// DISTORTION
//   Sta Dur Overdrive Gain Shape1 Shape2 Rect InCh OutCh Output
i 11 3   3   .5        1    0      0      0    1    2     1

// PLUCK
//  Sta Dur Amp   Pitch Table OutCh
i 1 6   1   15000 7.00  0     1
i 1 6   1   15000 7.07  0     1
i 1 7   1   15000 8.00  0     1
i 1 7   .25 15000 7.05  0     1
i 1 +   .25 15000 7.07  0     1
i 1 .   .25 15000 7.10  0     1
i 1 .   .25 15000 8.00  0     1
i 1 8   1   15000 6.00  0     1
i 1 8   1   15000 7.00  0     1

// DISTORTION
//   Sta Dur Overdrive Gain Shape1 Shape2 Rect InCh OutCh Output
i 11 6   3   4         .5   0      .2     .5   1    2     1

// ZAK CLEAR
i 99 0 9
</CsScore>
</CsoundSynthesizer>
