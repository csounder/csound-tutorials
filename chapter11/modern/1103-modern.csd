<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1103-modern.csd: Seven Oscillators, Harmonic and Inharmonic
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1103
  amp:i = p4
  freq:i = p5                          // reference frequency

  env:k = linen(amp, 0.1, p3, 0.1)
  // each component has its own relative amplitude and frequency ratio
  sig1:a = poscil(p6, freq * p7, Sine)
  sig2:a = poscil(p8, freq * p9, Sine)
  sig3:a = poscil(p10, freq * p11, Sine)
  sig4:a = poscil(p12, freq * p13, Sine)
  sig5:a = poscil(p14, freq * p15, Sine)
  sig6:a = poscil(p16, freq * p17, Sine)
  sig7:a = poscil(p18, freq * p19, Sine)
  mix:a = (sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7) / 7
  outall(env * mix)
endin
</CsInstruments>
<CsScore>
// harmonic: whole-number ratios
//ins   strt  dur  amp  frq  a1  f1  a2   f2    a3   f3    a4   f4    a5   f5    a6   f6    a7   f7
i 1103  0     2    0.6  280  1   1   .68  2     .79  3     .67  4     .59  5     .82  6     .34  7

// inharmonic: the same amplitudes, new ratios
//ins   strt  dur  amp  frq  a1  f1  a2   f2    a3   f3    a4   f4    a5   f5    a6   f6    a7   f7
i 1103  3     2    0.6  280  1   1   .68  1.35  .79  1.78  .67  2.13  .59  2.55  .82  3.23  .34  3.47
</CsScore>
</CsoundSynthesizer>
