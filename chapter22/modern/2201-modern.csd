<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2201-modern.csd: Two Slapback Echoes
// Russell Pinkston. From The Csound Book, chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2201                                   // pluck with echoes
  gate:k = linseg(p4, 0.1, 0, 1, 0)
  freq:i = cpspch(p5)
  note:a = pluck(gate, freq, freq, 0, 1)
  outch(1, note + delay(note * 0.7, p6))     // two slapback echoes,
  outch(2, note + delay(note * 0.5, p7))     // each one softer
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  pch   echo1  echo2
i 2201  0     .5   0.6  7.00  .3     .4
i 2201  1     .    .    7.07
i 2201  1.5   .    .    8.04
i 2201  2     .    .    8.10
</CsScore>
</CsoundSynthesizer>
