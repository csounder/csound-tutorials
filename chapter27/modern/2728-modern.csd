<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2728-modern.csd: LPC and Additive Cross-Synthesis
// Magdalena Klapper. From The Csound Book, chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2728                                   // LPC-additive cross-synthesizer
  residue:k, rms:k, error:k, pitch:k lpread line:k(0, p3, p5), p6
  outall(adsyn(rms / 32768, 1 + error, 0.1, p7) * p4)
endin
</CsInstruments>
<CsScore>
// THE VOICE, CONTROLLED BY THE GLASS (2728)
//ins   strt  dur   gain  srcdur  analysis       partials
i 2728  0     2.7   11    2.12    "glass_1.lpc"  "a3_1.het"

// THE GLASS, CONTROLLED BY THE VOICE (2729)
//ins   strt  dur   gain  srcdur  analysis       partials
i 2728  3.1   21.2  12    .27     "a3_1.lpc"     "glass_1.het"
</CsScore>
</CsoundSynthesizer>
