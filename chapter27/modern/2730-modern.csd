<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2730-modern.csd: A Freeze-Frame
// Magdalena Klapper. From The Csound Book, chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2730                                   // LPC-additive freeze-frame
  residue:k, rms:k, error:k, pitch:k lpread p5, p6
  outall(adsyn(rms / 32768, 1 + error, 1, p7) * p4)
endin
</CsInstruments>
<CsScore>
// BREAKING GLASS (2730)
//ins   strt  dur   gain  time  analysis       partials
i 2730  0     2.12  45    .3    "glass_1.lpc"  "glass_1.het"

// GONG (2731)
//ins   strt  dur   gain  time  analysis       partials
i 2730  2.52  5.4   57    1     "gong1_1.lpc"  "gong1_1.het"
</CsScore>
</CsoundSynthesizer>
