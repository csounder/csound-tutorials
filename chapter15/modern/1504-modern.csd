<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1504-modern.csd: An Analog Filter Sweep
// Per Byrne Villez. From The Csound Book, chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Left@global:i    = ftgen(1, 0, 32768, 1, "analog.aif", 0, 0, 0)  // one cycle of an analog synthesizer
Right@global:i   = ftgen(2, 0, 32768, 1, "analog.aif", 0.001, 0, 0)  // the same sample from a different starting point
Sigmoid@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1504                                 // the formant sweeps like a resonant filter
  sweep1:k = expseg(36, p3 * 0.1, 1.1, p3 * 0.3, 1.3, p3 * 0.6, 36.3)
  sweep2:k = expseg(36.3, p3 * 0.1, 1.3, p3 * 0.3, 1.1, p3 * 0.6, 36)
  left:a = fof(0.75, p4, sweep1, 0, 0, 0.003, 0.02, 0.005, 50, Left, Sigmoid, p3, 0, 1)
  right:a = fof(0.75, p4 * 1.02, sweep2, 0, 0, 0.003, 0.02, 0.005, 50, Right, Sigmoid, p3, 0, 1)
  outch(1, left, 2, right)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  freq
i 1504  0     20   75.5
</CsScore>
</CsoundSynthesizer>
