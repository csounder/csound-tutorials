<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-tanh1-modern.csd: Hyperbolic Distortion
// Hans Mikelson. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// modified hyperbolic distortion
// coded by hans mikelson december 1998
zakinit 50, 50

// plucked instrument
instr 1

  dur:i = p3                             // Duration
  amp:i = p4                             // Amplitude
  pch:i = cpspch(p5)                     // Pitch
  tab1:i = p6
  ioutch:i = p7                          // Out Channel

  sig:a = pluck(amp, pch, pch, tab1, 1)  // Generate a plucked tone
  zawm sig, ioutch                       // Mix to the Zak channel

endin

// sine wave
instr 2

  dur:i = p3                             // Duration
  amp:i = p4                             // Amplitude
  fqc:i = cpspch(p5)                     // Pitch
  tab1:i = p6
  ioutch:i = p7                          // Out Channel

  sig:a = oscil:a(amp, fqc, tab1)        // Generate a plucked tone
  zawm sig, ioutch                       // Mix to the Zak channel

endin

// tanh distortion
instr 11

  dur:i = p3
  pregn:k = p4 / 8000                    // Pregain/Overdrive
  postg:k = p5 * 0.61                    // Postgain/Volume
  ka1:k = p6 / 8000                      // Shape 1 0=flat
  ka2:k = p7 / 8000                      // Shape 2
  rect:i = p8                            // Rectification
  iinch:i = p9                           // Input Channel
  ioutch:i = p10                         // Output Channel
  outlvl:i = p11                         // Output Level

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // DeClick Envelope

  sig:a = zar(iinch)
  krms:k = rms(sig, 10)
  sig = sig + rect * krms

  offs1:k = rect * krms * (p4 / 1000 + (p6 - 0.5) / 8000)
  offs2:k = -rect * krms * (p4 / 1000 + (p7 - 0.5) / 8000)
  offs3:k = rect * krms * p4 / 1000
  offs:k = (exp(offs1) - exp(offs2)) / (exp(offs3) + exp(-offs3))

  ax1:a = sig * (pregn + ka1)            // Precalculate a few values to save time
  ax2:a = -sig * (pregn + ka2)
  ax3:a = sig * pregn

  aout:a = ((exp(ax1) - exp(ax2)) / (exp(ax3) + exp(-ax3)) - offs) * postg // modified tanh distortion

  zaw aout * dclick, ioutch              // Output the result
  outs aout * dclick * outlvl, aout * dclick * outlvl // Output the result

endin

// Clear Zak
instr 99
  zacl 0, 50
  zkcl 0, 50
endin
</CsInstruments>
<CsScore>
// MODIFIED HYPERBOLIC TANGENT DISTORTION
// CODED BY HANS MIKELSON DECEMBER 1998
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
