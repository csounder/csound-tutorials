<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1508-modern.csd: One Word, One Voice
// Per Byrne Villez. From The Csound Book, chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Left@global:i    = ftgen(1, 0, 65536, 1, "orword.aif", 0.01, 0, 0)  // a boy says "or"
Right@global:i   = ftgen(2, 0, 65536, 1, "orword.aif", 0, 0, 0)  // the same sample from a different starting point
Sigmoid@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1508                                 // a spoken word as a voice
  size:k = linseg(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 1)
  twist1:k = linseg(1, p3 * 0.4, 1.1, p3 * 0.6, 1)
  twist2:k = linseg(1.05, p3 * 0.4, 1.14, p3 * 0.6, 1.05)
  octaves:k = linseg(0, p3 * 0.9, 0, p3 * 0.01, 2, p3 * 0.09, 3)     // fall apart at the end
  left:a = fof(0.105, p4, twist1, octaves, 0, 0.003, size, size, 170, Left, Sigmoid, p3, 0, 1)
  right:a = fof(0.105, p4, twist2, octaves, 0, 0.003, size, size, 170, Right, Sigmoid, p3, 0, 1)
  outch(1, left, 2, right)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  freq
i 1508  0     10   149
</CsScore>
</CsoundSynthesizer>
