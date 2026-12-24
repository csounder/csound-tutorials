<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-testtone-modern.csd: Test Sweep
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 7, 0, 2048, 1, 4096, -1, 2048, 0)  // Triangle
Tab3@global:i = ftgen(3, 0, 257, 7, 1, 128, 1, 0, -1, 128, -1)  // Square

instr 1                    // Sine/Triangle/Square Sweep Oscillator

  levl:i = ampdb(90 + p4)  // Level in dB (0dB = Peak-.3dB)
  freq1:i = p5             // Sweep start
  freq2:i = p6             // Sweep end
  imode:i = p7             // Sweep mode: 0=Exp, 1=Lin
  wave:i = p8              // Waveform

  if imode == 1 goto lin
  sweep:a = expseg:a(freq1, p3, freq2)
  goto osc
lin:
  sweep = linseg:a(freq1, p3, freq2)
  goto osc
osc:
  aosc:a = oscil3:a(levl, sweep, wave)
  outall aosc / 46811

endin
</CsInstruments>
<CsScore>
// 0dB=Maximum Level
// Sweep: 0=Exp 1=Lin

//  Strt Leng dB Freq1 Freq2 Sweep Wave
i 1 0.00 1.00 0  20    20000 0     1
e
</CsScore>
</CsoundSynthesizer>
