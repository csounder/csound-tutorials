<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-flanger2-modern.csd: Stereo Flanger
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 7, -1, 4096, 1, 4096, -1)  // Triangle
Tab3@global:i = ftgen(3, 0, 8193, 10, 1, 0, 0, 0, 0, 0, .14)  // Fast and slow sines

instr 1                // Flanger with stereo outputs

  levl:i = p4 * 0.64   // Output level
  idelay:i = p5 / 1000 // Delay in ms
  depth:i = p6 / 2000  // LFO depth in ms
  rate1:i = p7         // L LFO rate
  rate2:i = p8         // R LFO rate
  phse:i = p9 / 360    // R LFO phase
  wave:i = p10         // LFO waveform
  fdbk1:i = p11        // L feedback
  fdbk2:i = p12        // R feedback
  dry:i = p13 * 0.707  // Dry output level
  imax:i = idelay + depth + 0.1

  ain:a = soundin("dl_break1.aif")

  lfo1:a = oscili:a(depth, rate1, wave)
  lfo1 = lfo1 + depth
  lfo2:a = oscili:a(depth, rate2, wave, phse)
  lfo2 = lfo2 + depth
  flng1:a = flanger(ain, lfo1 + idelay, fdbk1, imax)
  flng2:a = flanger(ain, lfo2 + idelay, fdbk2, imax)
  outs1 (ain * dry + flng1) * levl
  outs2 (ain * dry + flng2) * levl

endin
</CsInstruments>
<CsScore>
// Delay and Depth in ms  Phase in degrees

// LFOs
//  Strt Leng Levl Delay Depth RateL RateR Phase Wave FdbkL FdbkR Dry
i 1 0.00 1.47 0.75 0.50  5.50  1.00  1.00  180   2    -0.75 0.75  0.00
e
</CsScore>
</CsoundSynthesizer>
