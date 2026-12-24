<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-flangerx-modern.csd: Flanger with Cross Feedback
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 7, -1, 4096, 1, 4096, -1)  // Tri
Tab3@global:i = ftgen(3, 0, 8193, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, .1)  // Slow and fast sines

instr 1                // Dual Flanger with normal and cross feedback

  levl:i = p4 * 0.5    // Output level
  idelay:i = p5 / 1000 // Delay in ms
  depth:i = p6 / 2000  // LFO depth in ms
  rate1:i = p7         // L LFO rate
  rate2:i = p8         // R LFO rate
  phase:i = p9 / 360   // R LFO phase
  wave:i = p10         // LFO waveform
  fdbk1:i = p11        // L feedback
  fdbk2:i = p12        // R feedback
  xfdbk:i = p13        // X feedback
  dry:i = p14 * 0.707  // Dry output level
  imax:i = depth + idelay + 0.1
  del1:a init 0
  del2:a init 0

  ain:a = soundin("dl_break1.aif")

  sig1:a = ain + xfdbk * del2
  sig2:a = ain + xfdbk * del1
  lfo1:a = oscili:a(depth, rate1, wave)
  lfo1 = lfo1 + depth
  lfo2:a = oscili:a(depth, rate2, wave, phase)
  lfo2 = lfo2 + depth
  flange1:a = flanger(sig1, lfo1 + idelay, fdbk1, imax)
  flange2:a = flanger(sig2, lfo2 + idelay, fdbk2, imax)
  outs1 (flange1 + ain * dry) * levl
  outs2 (flange2 + ain * dry) * levl

endin
</CsInstruments>
<CsScore>
// Depth and delay in ms. LFO Phase in degrees

// LFOs Feedback
//  Strt Leng Levl Delay Depth RateL rateR Phase Wave Fdbk1 Fdbk2 XFdbk Dry
i 1 0.00 1.47 1.00 0.25  3.75  0.68  0.68  090   3    -0.75 -0.75 +0.75 0.00
e
</CsScore>
</CsoundSynthesizer>
