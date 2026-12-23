<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2315-modern.csd: A Metallic Reverb
// Eric Lyon. From The Csound Book, chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

send@global:a = init(0)                      // the effects send

instr 2307                                   // speech, p4: how much of it is wet
  voice:a = soundin("speech1.aiff")
  send += voice * p4
  outall(voice * (1 - p4))
endin

instr 2315                                   // metallic reverb, p4 to p9 are resonance frequencies
  one:a = comb(send, p10, 1 / p4)
  two:a = comb(send, p10, 1 / p5)
  one += send
  two += send
  outch(1, (one + comb(one, p10, 1 / p6) + comb(two, p10, 1 / p8)) * 0.1)
  outch(2, (two + comb(one, p10, 1 / p7) + comb(two, p10, 1 / p9)) * 0.1)
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  wet
i 2307  0     8    .36
//ins   strt  dur  res1  res2  res3  res4  res5  res6  rvt
i 2315  0     10   8     13    546   739   1360  2654  2
</CsScore>
</CsoundSynthesizer>
