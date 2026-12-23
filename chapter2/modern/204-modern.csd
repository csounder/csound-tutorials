<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 204-modern.csd: Phasing Partials: Dividing the Pitch by 21
// Jon Christopher Nelson. From The Csound Book, chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
HighPartials@global:i = ftgen(13, 0, 8192, 9, 21, 1, 0, 22, 1, 0, 25, 1, 0, 27, 1, 0, 31, 1, 0, 33, 1, 0, 34, 1, 0, 35, 1, 0)  // partials 21, 22, 25, 27, 31, 33, 34, 35

instr 204
  amp:i = p4
  freq:i = cpspch(p5)
  table:i = p6

  env:k = linseg(0, 0.05, amp, p3 - 0.1, amp * 0.8, 0.05, 0)
  sig:a = poscil(env, freq / 21, table)      // 21 is the lowest partial in the table
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  pch   fun
i 204  0     3    0.6  8.09  13
i 204  4     .    .    8.07  13
i 204  8     .    .    8.05  13
i 204  12    .    .    8.03  13
</CsScore>
</CsoundSynthesizer>
