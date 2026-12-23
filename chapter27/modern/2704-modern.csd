<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2704-modern.csd: Resynthesis with a Glissando
// Magdalena Klapper. From The Csound Book, chapter 27. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2704                                   // additive resynthesis with a glissando
  outall(adsyn(p4, line:k(p5, p3, p6), p7, p8))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  freq1  freq2  speed  file
i 2704  0     .54  2.2  1      1.5    .5     "a3_2.het"
</CsScore>
</CsoundSynthesizer>
