<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-reverb-dice-modern.csd: A Room that Changes Its Size
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.12.5_randomverb

gsig1@global:a init 0
gsig2@global:a init 0

instr 1

  a1:a, a2:a diskin2 "drums_loop.aif", 1, 0, 1

  outs a1 * 0.77, a2 * 0.77

  vincr gsig1, a1
  vincr gsig2, a2

endin

instr 2                         // reverb

  size:k = randomi:k(0, 1, 2)
  filt:k = randomi:k(100, (sr) / 2, 10)

  aL:a, aR:a reverbsc gsig1, gsig2, size, filt

  kpan:k = randomi:k(0, 1, 10)  // random pan
  a1:a, a2:a pan2 (aL + aR) * 0.7, kpan

  outs a1 * 0.77, a2 * 0.77

  clear gsig1, gsig2

endin
</CsInstruments>
<CsScore>
i 1 0 36
i 2 0 36
</CsScore>
</CsoundSynthesizer>
