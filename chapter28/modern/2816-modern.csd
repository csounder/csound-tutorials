<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2816-modern.csd: Cross-Synthesis: PVBUFREAD and PVCROSS
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2816                                   // cross-synthesis: pvbufread
  amp:k = line(0, p3, 1)
  pvbufread line:k(0, p3, 2.28), "hellorcb.pvx"
  outall(pvcross(line:k(0, p3, 1), 1, "violin.pvx", amp, 1 - amp) * 0.76)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2816  0     10
</CsScore>
</CsoundSynthesizer>
