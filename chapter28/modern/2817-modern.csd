<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2817-modern.csd: Backward and Forward at Once
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2817                                   // cross-synthesizer
  pvbufread line:k(0, p3, 2.26), "hellorcb.pvx"
  outall(pvcross(line:k(2.26, p3, 0), 1, "hellorcb.pvx", 1, 0) * 0.61)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2817  0     5
</CsScore>
</CsoundSynthesizer>
