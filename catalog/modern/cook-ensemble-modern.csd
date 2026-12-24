<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-ensemble-modern.csd: String Ensemble Chorus
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 19, 1, 1, 0, 1)  // Unipolar sine

instr 1            // Dual 3-Phase BBD Ensemble.

  levl:i = p4 / 2  // Output level
  depth:i = p5 / 1000 // Depth factor
  rate1:i = p6     // LFO1 rate
  rate2:i = p7     // LFO2 rate
  rate3:i = p8     // LFO3 rate
  rate4:i = p9     // LFO4 rate
  imin:i = 1 / kr  // Minimum delay

  ain:a = soundin("marimba.aif")

  depth1:i = depth * (1 / rate1)
  depth2:i = depth * (1 / rate2)
  depth3:i = depth * (1 / rate3)
  depth4:i = depth * (1 / rate4)
  lfo1a:a = oscil:a(depth1, rate1, 1)
  lfo1b:a = oscil:a(depth1, rate1, 1, 0.3333)
  lfo1c:a = oscil:a(depth1, rate1, 1, 0.6667)
  lfo2a:a = oscil:a(depth2, rate2, 1)
  lfo2b:a = oscil:a(depth2, rate2, 1, 0.3333)
  lfo2c:a = oscil:a(depth2, rate2, 1, 0.6667)
  lfo3a:a = oscil:a(depth3, rate3, 1)
  lfo3b:a = oscil:a(depth3, rate3, 1, 0.3333)
  lfo3c:a = oscil:a(depth3, rate3, 1, 0.6667)
  lfo4a:a = oscil:a(depth4, rate4, 1)
  lfo4b:a = oscil:a(depth4, rate4, 1, 0.3333)
  lfo4c:a = oscil:a(depth4, rate4, 1, 0.6667)
  ax:a delayr 1
  bbd1:a = deltapi(lfo1a + lfo2a + imin)
  bbd2:a = deltapi(lfo1b + lfo2b + imin)
  bbd3:a = deltapi(lfo1c + lfo2c + imin)
  bbd4:a = deltapi(lfo3a + lfo4a + imin)
  bbd5:a = deltapi(lfo3b + lfo4b + imin)
  bbd6:a = deltapi(lfo3c + lfo4c + imin)
  delayw ain
  outs1 (bbd1 + bbd2 + bbd3) * levl
  outs2 (bbd4 + bbd5 + bbd6) * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Depth Rate1 Rate2 Rate3 Rate4
i 1 0.00 1.47 1.00 2.50  0.72  13.2  0.81  14.7
e
</CsScore>
</CsoundSynthesizer>
