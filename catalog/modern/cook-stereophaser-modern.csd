<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-stereophaser-modern.csd: Stereo Phaser from Notch Filters
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, -5, 50, 8192, 14500)  // Exponential curve
Tab2@global:i = ftgen(2, 0, 8193, -7, 0, 4096, 1, 4096, 0)  // Triangle
Tab3@global:i = ftgen(3, 0, 8193, 19, 1, 1, 0, 1)  // Sine
Tab4@global:i = ftgen(4, 0, 8193, -7, 0, 8192, 1)  // Ramp

instr 1                                // Pseudo 6-Stage Stereo Phaser using notch filters

  levl:i = p4 * 1.18                   // Output level
  ratel:i = p5                         // L LFO rate
  rater:i = p6                         // R LFO rate
  iph:i = p7 / 360                     // R LFO phase in degrees
  wave:i = p8                          // LFO waveform
  iq:i = p9                            // Q

  ain:a = soundin("hamlet.aif")

  lfol:k = oscili:k(0.40, ratel, wave) // l LFO
  lfor:k = oscili:k(0.40, rater, wave, iph) // r LFO
  lfo1:k = table:k(lfol + 0.40, 1, 1)  // Convert to exponential
  lfo2:k = table:k(lfol + 0.50, 1, 1)  // Convert to exponential
  lfo3:k = table:k(lfol + 0.60, 1, 1)  // Convert to exponential
  lfo4:k = table:k(lfor + 0.40, 1, 1)  // Convert to exponential
  lfo5:k = table:k(lfor + 0.50, 1, 1)  // Convert to exponential
  lfo6:k = table:k(lfor + 0.60, 1, 1)  // Convert to exponential
  anl:a = pareq(ain, lfo1, 0, iq, 0)   // L Notch 1
  anl = pareq(anl, lfo2, 0, iq, 0)     // L Notch 2
  anl = pareq(anl, lfo3, 0, iq, 0)     // L Notch 3
  anr:a = pareq(ain, lfo4, 0, iq, 0)   // R Notch 1
  anr = pareq(anr, lfo5, 0, iq, 0)     // R Notch 2
  anr = pareq(anr, lfo6, 0, iq, 0)     // R Notch 3
  outs anl * levl, anr * levl          // Level and output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl RateL RateR Phase Wave Q
i 1 0.00 1.47 1.00 0.68  0.68  090   2    0.71
e
</CsScore>
</CsoundSynthesizer>
