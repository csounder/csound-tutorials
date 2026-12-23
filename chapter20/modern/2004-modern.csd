<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2004-modern.csd: A Pitched Pulse Train
// R. Erik Spjut. From The Csound Book, chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 16384, 10, 1)  // sine

instr 2004                                   // pitched pulse train
  // as many harmonics as there is room for below half the sampling rate
  harmonics:i = int(sr / max(p4, p5) / 2) - 1
  env:a = linseg(0, 0.05, 0.9, p3 - 0.1, 0.9, 0.05, 0, 1, 0)
  freq:a = expon(p4, p3, p5)
  outall(buzz(1, freq, harmonics, Sine, -1) * env)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  from  to
i 2004  0     6    10    20
i 2004  6     6    20    40
i 2004  12    6    40    80
i 2004  18    6    80    160
i 2004  24    6    160   320
i 2004  30    6    320   640
</CsScore>
</CsoundSynthesizer>
