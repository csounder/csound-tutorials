<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1503-modern.csd: A Tambura that Plays Its Pattern
// Per Byrne Villez. From The Csound Book, chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Left@global:i    = ftgen(1, 0, 32768, 1, "tambura.aif", 0, 0, 0)  // a short tambura loop
Right@global:i   = ftgen(2, 0, 32768, 1, "tambura.aif", .01, 0, 0)  // the same sample from a different starting point
Sigmoid@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1503                                 // tambura
  pitch:i = p4
  // the string settles onto its pitch and then sinks a little
  string:k = linseg(pitch - 2, p3 * 0.02, pitch - 3, p3 * 0.02, pitch, p3 * 0.96, pitch - 4)
  // the grains start 1 second long and shrink to half a second
  size:k = linseg(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5)
  env:k = linseg(0.24, p3 * 0.02, 0.24, p3 * 0.02, 0.192, p3 * 0.76, 0.0048, p3 * 0.2, 0)

  // the formants twist slowly, a little differently on each side
  twist1:k = linseg(1, p3 * 0.7, 1.2, p3 * 0.2, 1.1, p3 * 0.1, 1)
  twist2:k = linseg(1, p3 * 0.7, 1.21, p3 * 0.2, 1.12, p3 * 0.1, 1)
  left:a = fof(env, string, twist1, 0, 0, 0.003, size, size, 200, Left, Sigmoid, p3, 0, 1)
  right:a = fof(env, string, twist2, 0, 0, 0.003, size, size, 200, Right, Sigmoid, p3, 0, 1)
  outch(1, left, 2, right)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur   freq
i 1503  0     10    123.47
i 1503  .6    7     185
i 1503  1.2   17    183
i 1503  1.8   10    123.47
i 1503  6     7     185.47
i 1503  6.1   8.9   164.81
i 1503  6.2   8.8   162
i 1503  6.3   10.7  123.47
</CsScore>
</CsoundSynthesizer>
