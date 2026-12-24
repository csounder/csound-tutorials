<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-pink-white-modern.csd: Workbench: White, Pink, White
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  white:a = unirand:a(2.0)

  // Normalize to +/-1.0
  white = white - 1.0

  pink:a = pinkish(white, 1, 0, 0, 1)

  outs (pink * 0dbfs) * p4, (pink * 0dbfs) * p5
endin
</CsInstruments>
<CsScore>
i 1 0  2 1 0
i 1 5  2 0 1
i 1 10 3 1 1

e
</CsScore>
</CsoundSynthesizer>
