<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-tanh3-modern.csd: Hyperbolic Distortion on a Sine
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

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
  postg:k = p5 * 0.61                    // postgain/volume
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

// SINE
//  Sta Dur Amp   Pitch Table OutCh
i 2 0.0 .2  10000 7.00  1     1

// DISTORTION
//   Sta Dur Overdrive Gain Shape1 Shape2 Rect InCh OutCh Output
i 11 0   .2  4         .5   0      .1     .5   1    2     1

// ZAK CLEAR
i 99 0 .2
</CsScore>
</CsoundSynthesizer>
