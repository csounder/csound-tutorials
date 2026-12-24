<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-string-bank-modern.csd: Sixteen Strings Listen
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                       // 'Streson' resonator bank
  levl:i = p4 / 10                            // Output level (roughly scaled)
  pitch1:i = (p5 < 20 ? cpspch(p5) : p5)      // Filter 1 freq
  pitch2:i = (p6 < 20 ? cpspch(p6) : p6)      // Filter 2 freq
  pitch3:i = (p7 < 20 ? cpspch(p7) : p7)      // Filter 3 freq
  pitch4:i = (p8 < 20 ? cpspch(p8) : p8)      // Filter 4 freq
  pitch5:i = (p9 < 20 ? cpspch(p9) : p9)      // Filter 5 freq
  pitch6:i = (p10 < 20 ? cpspch(p10) : p10)   // Filter 6 freq
  pitch7:i = (p11 < 20 ? cpspch(p11) : p11)   // Filter 7 freq
  pitch8:i = (p12 < 20 ? cpspch(p12) : p12)   // Filter 8 freq
  pitch9:i = (p13 < 20 ? cpspch(p13) : p13)   // Filter 9 freq
  pitch10:i = (p14 < 20 ? cpspch(p14) : p14)  // Filter 10 freq
  pitch11:i = (p15 < 20 ? cpspch(p15) : p15)  // Filter 11 freq
  pitch12:i = (p16 < 20 ? cpspch(p16) : p16)  // Filter 12 freq
  fdbk:i = p17                                // Filter bandwidth
  ain:a = diskin2:a("fox.wav", 1, 0, 1)       // the live input
  res1:a = streson(ain * 0.5, pitch1, fdbk)
  res2:a = streson(ain * 0.5, pitch2, fdbk)
  res3:a = streson(ain * 0.5, pitch3, fdbk)
  res4:a = streson(ain * 0.5, pitch4, fdbk)
  res5:a = streson(ain * 0.5, pitch5, fdbk)
  res6:a = streson(ain * 0.5, pitch6, fdbk)
  res7:a = streson(ain * 0.5, pitch7, fdbk)
  res8:a = streson(ain * 0.5, pitch8, fdbk)
  res9:a = streson(ain * 0.5, pitch9, fdbk)
  res10:a = streson(ain * 0.5, pitch10, fdbk)
  res11:a = streson(ain * 0.5, pitch11, fdbk)
  res12:a = streson(ain * 0.5, pitch12, fdbk)
  aout:a = res1 + res2 + res3 + res4 + res5 + res6 + res7 + res8 + res9 + res10 + res11 + res12
  outall aout * levl
endin
</CsInstruments>
<CsScore>
// Pitches <20.00=cpspch, >20.00=Hz
//  Strt Leng Levl Ptch1 Ptch2 Ptch3 Ptch4 Ptch5 Ptch6 Ptch7 Ptch8 Ptch9 Ptch10 Ptch11 Ptch12 Feedback
i 1 0.00 40.0 0.70 87.31 110   138.6 155.6 174.6 220   277.2 329.6 740   880    2489   3520   .999
</CsScore>
</CsoundSynthesizer>
