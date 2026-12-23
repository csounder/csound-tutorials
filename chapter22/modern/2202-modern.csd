<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2202-modern.csd: A Pluck and a Global Echo
// Russell Pinkston. From The Csound Book, chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

send@global:a = init(0)                      // the effects send

instr 2202                                   // dry pluck
  gate:k = linseg(p4, 0.1, 0, 1, 0)
  freq:i = cpspch(p5)
  note:a = pluck(gate, freq, freq, 0, 1)
  outall(note)                               // straight out
  send += note                               // add to the send
endin

instr 2203                                   // global echoes
  outch(1, delay(send * p4, p6), 2, delay(send * p5, p7))
  send = 0                                   // clear the send
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   pch
i 2202  0     .1   0.45  7.00
i 2202  0     .    .     7.04
i 2202  1     .    .     7.07
i 2202  1     .    .     8.05
i 2202  1.5   .    .     8.04
i 2202  1.5   .    .     8.00
i 2202  2     .    .     8.10
i 2202  2     .    .     9.02
//ins   strt  dur  fac1  fac2  echo1  echo2
i 2203  0     2.5  .7    .5    .3     .4
</CsScore>
</CsoundSynthesizer>
