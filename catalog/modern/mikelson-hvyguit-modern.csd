<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-hvyguit-modern.csd: Heavy Guitar
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 11, 20)

// heavy guitar by hans mikelson
zakinit 50, 50

// plucked instrument
instr 1

  dur:i = p3                              // duration
  amp:i = p4                              // amplitude
  pch:i = cpspch(p5)                      // pitch
  tab1:i = p6
  ioutch:i = p7                           // out channel

  sig:a = pluck(amp, pch, pch, tab1, 1)   // generate a plucked tone
  zawm sig, ioutch                        // mix to the ZAK channel

endin

// distortion
instr 10

  dur:i = p3
  pregn:k = p4 / 1000                     // pregain/overdrive
  postg:k = p5 * 20000                    // postgain/volume
  ka1:k = (p6 - 0.5) / 8000               // shape 1 0=flat
  ka2:k = (p7 - 0.5) / 8000               // shape 2
  iinch:i = p8                            // input channel
  ioutch:i = p9                           // output channel
  outlvl:i = p10                          // output level

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // declick envelope

  sig:a = zar(iinch)

  ax1:a = sig * (pregn + ka1)             // precalculate a few values to save time
  ax2:a = -sig * (pregn + ka2)
  ax3:a = sig * pregn

  aout:a = (exp(ax1) - exp(ax2)) / (exp(ax3) + exp(-ax3)) * postg // modified tanh distortion

  zaw aout * dclick, ioutch               // output the result
  outs (aout * dclick * outlvl) / 32768, (aout * dclick * outlvl) / 32768 // output the result

endin

// wah-wah
instr 16

  rate:i = p4                             // auto wah rate
  depth:i = p5                            // low pass depth
  low:i = p6                              // minimum frequency
  fmix:i = p7 / 1000                      // formant mix
  tab1:i = p8                             // wave form table
  zin:i = p9                              // input channel

  osc1:k = oscil:k(0.5, rate, tab1, 0.25) // oscilator
  osc2:k = osc1 + 0.5                     // rescale for 0-1
  osc3:k = osc2                           // formant depth 0-1

  lopass:k = depth * osc2 + low           // low pass filter range
  form1:k = 430 * osc2 + 300              // formant 1 range
  amp1:k = ampdb(-2 * osc3 + 59) * fmix   // formant 1 level
  form2:k = 220 * osc2 + 870              // formant 2 range
  amp2:k = ampdb(-14 * osc3 + 55) * fmix  // formant 2 level
  form3:k = 200 * osc2 + 2240             // formant 3 range
  amp3:k = ampdb(-15 * osc3 + 32) * fmix  // formant 3 level

  sig:a = zar(zin)                        // read input channel

  filt:a = butterlp(sig, lopass)          // low pass filter

  res1:a = reson(filt, form1, form1 / 8)  // compute some formants
  res2:a = reson(filt, form2, form1 / 8)  // to add character to the
  res3:a = reson(filt, form3, form1 / 8)  // sound

  resbal1:a = balance(res1, filt)         // adjust formant levels
  resbal2:a = balance(res2, filt)
  resbal3:a = balance(res3, filt)

  aout:a = filt + amp1 * resbal1 + amp2 * resbal2 + amp3 * resbal3

  outs aout / 32768, aout / 32768

endin

// clear ZAK
instr 99
  zacl 0, 50
  zkcl 0, 50
endin
</CsInstruments>
<CsScore>
// HEAVY GUITAR BY HANS MIKELSON

// PLUCK
//  Sta Dur Amp   Pitch Table OutCh
i 1 0   .4  10000 7.00  0     1
i 1 0   .4  10000 7.07  .     .
// i1   0    .4  10000  8.05   .      .

// DISTORTION
//   Sta Dur PreGain PostGain Shape1 Shape2 InCh OutCh Output
i 10 0   .4  1       .5       .01    0      1    2     .5

// AUTO-WAH
//   Sta Dur Rate Depth MinFqc FmntMix WaveShape InCh
i 16 0   .4  1.25 4000  200    .5      1         2

// ZAK CLEAR
i 99 0 .4
</CsScore>
</CsoundSynthesizer>
