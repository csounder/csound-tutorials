<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-tanh2-modern.csd: Hyperbolic Distortion on Chords
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 11, 20)

// modified hyperbolic distortion
// coded by hans mikelson december 1998
zakinit 50, 50

// plucked instrument
instr 1

  dur:i = p3                             // duration
  amp:i = p4                             // amplitude
  pch:i = cpspch(p5)                     // pitch
  tab1:i = p6
  ioutch:i = p7                          // out channel

  sig:a = pluck(amp, pch, pch, tab1, 1)  // generate a plucked tone
  zawm sig, ioutch                       // mix to the ZAK channel

endin

// sine wave
instr 2

  dur:i = p3                             // duration
  amp:i = p4                             // amplitude
  fqc:i = cpspch(p5)                     // pitch
  tab1:i = p6
  ioutch:i = p7                          // out channel

  sig:a = oscil:a(amp, fqc, tab1)        // generate a plucked tone
  zawm sig, ioutch                       // mix to the ZAK channel

endin

// tanh distortion
instr 11

  dur:i = p3
  pregn:k = p4 / 8000                    // pregain/overdrive
  postg:k = p5 * 1.83                    // postgain/volume
  ka1:k = p6 / 8000                      // shape 1 0=flat
  ka2:k = p7 / 8000                      // shape 2
  rect:i = p8                            // rectification
  iinch:i = p9                           // input channel
  ioutch:i = p10                         // output channel
  outlvl:i = p11                         // output level

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // declick envelope

  sig:a = zar(iinch)
  krms:k = rms(sig, 10)
  sig = sig + rect * krms

  offs1:k = rect * krms * (p4 / 1000 + (p6 - 0.5) / 8000)
  offs2:k = -rect * krms * (p4 / 1000 + (p7 - 0.5) / 8000)
  offs3:k = rect * krms * p4 / 1000
  offs:k = (exp(offs1) - exp(offs2)) / (exp(offs3) + exp(-offs3))

  ax1:a = sig * (pregn + ka1)            // precalculate a few values to save time
  ax2:a = -sig * (pregn + ka2)
  ax3:a = sig * pregn

  aout:a = ((exp(ax1) - exp(ax2)) / (exp(ax3) + exp(-ax3)) - offs) * postg // modified tanh distortion

  zaw aout * dclick, ioutch              // output the result
  outs aout * dclick * outlvl, aout * dclick * outlvl // output the result

endin

// clear ZAK
instr 99
  zacl 0, 50
  zkcl 0, 50
endin
</CsInstruments>
<CsScore>
// MODIFIED HYPERBOLIC TANGENT DISTORTION
// CODED BY HANS MIKELSON OCTOBER 1998

// PLUCK
//  Sta  Dur Amp   Pitch Table OutCh
i 1 0.0  .18 10000 6.00  0     1
i 1 0.0  .   .     7.07  .     .
i 1 0.2  .   .     6.00  .     .
i 1 0.2  .   .     7.07  .     .
i 1 1.6  .   .     6.00  .     .
i 1 1.6  .   .     7.07  .     .
i 1 1.8  .   .     6.00  .     .
i 1 1.8  .   .     7.07  .     .
i 1 3.2  .   .     6.00  .     .
i 1 3.2  .   .     7.07  .     .
i 1 3.4  .   .     6.00  .     .
i 1 3.4  .   .     7.07  .     .
i 1 4.8  .   .     6.00  .     .
i 1 4.8  .   .     7.07  .     .
i 1 5.0  .   .     6.00  .     .
i 1 5.0  .   .     7.07  .     .
i 1 6.4  .   .     6.00  .     .
i 1 6.4  .   .     7.07  .     .
i 1 6.6  .   .     6.00  .     .
i 1 6.6  .   .     7.07  .     .
i 1 8.0  .   .     6.00  .     .
i 1 8.0  .   .     7.07  .     .
i 1 8.2  .   .     6.00  .     .
i 1 8.2  .   .     7.07  .     .
i 1 9.6  .   .     6.00  .     .
i 1 9.6  .   .     7.07  .     .
i 1 9.8  .   .     6.00  .     .
i 1 9.8  .   .     7.07  .     .
i 1 11.2 .   .     6.00  .     .
i 1 11.2 .   .     7.07  .     .
i 1 11.4 .   .     6.00  .     .
i 1 11.4 .   .     7.07  .     .
i 1 12.8 .   .     6.00  .     .
i 1 12.8 .   .     7.07  .     .
i 1 13.0 .   .     6.00  .     .
i 1 13.0 .   .     7.07  .     .
i 1 14.4 .   .     6.00  .     .
i 1 14.4 .   .     7.07  .     .
i 1 14.6 .   .     6.00  .     .
i 1 14.6 .   .     7.07  .     .

// DISTORTION
//   Sta Dur  Overdrive Gain Shape1 Shape2 Rect InCh OutCh Output
i 11 0   16.0 4         .2   0      0      0    1    2     1

// PLUCK
//  Sta  Dur Amp   Pitch Table OutCh
i 1 3.2  .2  10000 7.00  0     3
i 1 +    .   <     7.07  .     .
i 1 .    .   <     8.05  .     .
i 1 .    .   <     6.03  .     .
i 1 .    .   <     7.03  .     .
i 1 .    .   <     7.07  .     .
i 1 .    .   <     6.07  .     .
i 1 .    .   20000 7.10  .     .
i 1 6.4  .2  10000 7.00  0     3
i 1 +    .   <     7.07  .     .
i 1 .    .   <     8.05  .     .
i 1 .    .   <     6.03  .     .
i 1 .    .   <     7.03  .     .
i 1 .    .   <     7.07  .     .
i 1 .    .   <     6.07  .     .
i 1 .    .   20000 7.10  .     .
i 1 9.6  .2  10000 7.00  0     3
i 1 +    .   <     7.09  .     .
i 1 .    .   <     8.07  .     .
i 1 .    .   <     6.03  .     .
i 1 .    .   <     7.05  .     .
i 1 .    .   <     7.10  .     .
i 1 .    .   <     6.06  .     .
i 1 .    .   20000 7.10  .     .
i 1 12.8 .2  10000 7.00  0     3
i 1 +    .   <     7.09  .     .
i 1 .    .   <     8.07  .     .
i 1 .    .   <     6.03  .     .
i 1 .    .   <     7.05  .     .
i 1 .    .   <     7.10  .     .
i 1 .    .   <     6.06  .     .
i 1 .    .   20000 7.10  .     .

// DISTORTION
//   Sta Dur  Overdrive Gain Shape1 Shape2 Rect InCh OutCh Output
i 11 3.2 12.8 2         .2   0      0      0    3    4     1

// ZAK CLEAR
i 99 0 16
</CsScore>
</CsoundSynthesizer>
