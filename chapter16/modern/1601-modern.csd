<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1601-modern.csd: Filtered White Noise
// John ffitch. From The Csound Book, chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1601                                   // filtered noise with a declicking envelope
  band:k = line(p5, p3, p6)
  env:a = linseg(0, p3 * 0.01, 1, p3 * 0.8, 0.6, p3 * 0.1, 0)
  outall(butterbp(rand:a(p4), 333, band) * env)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  band1  band2
i 1601  0     7    0.9  0      666
</CsScore>
</CsoundSynthesizer>
