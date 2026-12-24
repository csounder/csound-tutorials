<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-six-strings-modern.csd: Six Strings Listen
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                   // 'Streson' resonator bank
  levl:i = p4 / 10                        // Output level (roughly scaled)
  pitch1:i = (p5 < 20 ? cpspch(p5) : p5)  // Filter 1 freq
  pitch2:i = (p6 < 20 ? cpspch(p6) : p6)  // Filter 2 freq
  pitch3:i = (p7 < 20 ? cpspch(p7) : p7)  // Filter 3 freq
  pitch4:i = (p8 < 20 ? cpspch(p8) : p8)  // Filter 4 freq
  pitch5:i = (p9 < 20 ? cpspch(p9) : p9)  // Filter 5 freq
  pitch6:i = (p10 < 20 ? cpspch(p10) : p10) // Filter 6 freq
  fdbk:i = p11                            // Filter bandwidth
  ain:a = diskin2:a("fox.wav", 1, 0, 1)   // the live input
  res1:a = streson(ain, pitch1, fdbk)
  res2:a = streson(ain, pitch2, fdbk)
  res3:a = streson(ain, pitch3, fdbk)
  res4:a = streson(ain, pitch4, fdbk)
  res5:a = streson(ain, pitch5, fdbk)
  res6:a = streson(ain, pitch6, fdbk)
  aout:a = res1 + res2 + res3 + res4 + res5 + res6
  outall aout * levl
endin
</CsInstruments>
<CsScore>
// Pitches <20.00=cpspch, >20.00=Hz
//  Strt  Leng Levl Ptch1 Ptch2 Ptch3 Ptch4 Ptch5 Ptch6 Feedback
i 1 0.00  4.47 0.66 220   473   1023  1777  2345  3333  0.99
i 1 6.00  .    .    55    56    57    58    59    60    .
i 1 12.00 .    .    07.00 07.07 08.00 08.03 08.07 09.00 .
</CsScore>
</CsoundSynthesizer>
