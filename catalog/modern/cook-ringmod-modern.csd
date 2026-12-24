<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-ringmod-modern.csd: Stereo Ring Modulator
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 7, 0, 2048, 1, 4096, -1, 2048, 0)  // Triangle
Tab3@global:i = ftgen(3, 0, 8193, 10, 1, 1)  // 1st and 2nd harmonics
Tab4@global:i = ftgen(4, 0, 8193, 10, 1, 0, 0, 0, 1)  // 1st and 5th harmonics

instr 1                                  // Ring Modulator

  levl:i = p4                            // Output level
  freq1:i = (p5 < 19 ? cpspch(p5) : p5)  // L start frequency in cpspch or Hz
  freq2:i = (p6 < 19 ? cpspch(p6) : p6)  // L end frequency in cpspch or Hz
  freq3:i = (p7 < 19 ? cpspch(p7) : p7)  // R start frequency in cpspch or Hz
  freq4:i = (p8 < 19 ? cpspch(p8) : p8)  // R end frequency in cpspch or Hz
  depth:i = p9                           // Depth
  wave:i = p10                           // Waveform

  ain:a = soundin("perotin.aif")

  sweep1:k = expon:k(freq1, p3, freq2)
  sweep2:k = expon:k(freq3, p3, freq4)
  osc1:a = oscili:a(1, sweep1, wave, -1)
  osc2:a = oscili:a(1, sweep2, wave, -1)
  outs1 ain * (osc1 * depth + 1 * (1 - depth))
  outs2 ain * (osc2 * depth + 1 * (1 - depth))

endin
</CsInstruments>
<CsScore>
// Freq: >19=Hz <19=Pitch

// L R
//  Strt Leng Levl Freq1 Freq2 Freq1 Freq2 Depth Wave
i 1 0.00 1.47 1.00 75    125   125   75    1.00  1
e
</CsScore>
</CsoundSynthesizer>
