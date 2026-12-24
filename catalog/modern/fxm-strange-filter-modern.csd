<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-strange-filter-modern.csd: A Filter That Is Not Linear
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // unfiltered noise

  sig:a = rand:a(0.7)
  outs sig, sig

endin

instr 2  // filtered noise

  ka:k = p4
  kb:k = p5
  kd:k = p6
  kC:k = p7
  kL:k = p8
  sig:a = rand:a(0.3)
  filt:a = nlfilt(sig, ka, kb, kd, kC, kL)
  sig = clip(filt, 2, 0.9)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 2  // unfiltersd

//         a    b    d    C    L
i 2 2 2 0    0    0.8  0.5  20  // non-linear effect
i 2 + 2 .4   0.2  0.7  0.11 200  // low=paas with non-linear
i 2 + 2 0.35 -0.3 0.95 0.1  200  // high-pass with non-linear
i 2 + 2 0.7  -0.2 0.9  0.2  20  // high-pass with non-linear

e
</CsScore>
</CsoundSynthesizer>
