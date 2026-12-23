<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1306-modern.csd: Granular Synthesis with the Grain Opcode
// Allan S. C. Lee. From The Csound Book, chapter 13. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 8192, 10, 1)  // sine
Hanning@global:i = ftgen(2, 0, 1025, 20, 2, 1)  // envelope of one grain

instr 1306                                   // simple granular with the grain opcode
  amp:i = 0.06
  pitch:i = 220
  density:i = 1000                             // grains per second
  spread:i = 20000                             // each grain is up to this much higher, in Hz
  size:i = 0.05
  outall(grain:a(amp, pitch, density, 0, spread, size, Sine, Hanning, 1))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1306  0     10
</CsScore>
</CsoundSynthesizer>
