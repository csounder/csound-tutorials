<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-fm-simple-modern.csd: FM as a Reference
// Øyvind Brandtsegg. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// FM feedback instrument, regular oscillator
// Oeyvind Brandtsegg 2024

instr 1

  amp:i = ampdbfs(p4)
  cps:i = p5
  modindex_start:i = p6
  modindex_end:i = p7
  modindex:k = line:k(modindex_start, p3, modindex_end)
  fmfq:i = p8

  // FM
  mod:a = oscili:a(modindex * fmfq, fmfq)
  car:a = oscili:a(1, cps + mod)

  // audio out
  outall car * amp
endin
</CsInstruments>
<CsScore>
// score written for this library
//  amplitude (dB), carrier, index from, to, modulator
i 1 0         2.6   -9       400   0     2   400
i 1 2.5       2.6   -9       400   0     5   200
i 1 5         2.6   -9       200   6     0   301
i 1 7.5       2.6   -9       150   1     8   150
i 1 10        2.6   -9       400   0     3   567
i 1 12.5      2.6   -9       100   10    0   100
e
</CsScore>
</CsoundSynthesizer>
