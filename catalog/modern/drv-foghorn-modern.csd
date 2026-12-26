<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-foghorn-modern.csd: Foghorn across the Bay
// Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// Rory Walsh 2017

instr FOGHORN_SYNTH
  Env:k = madsr:k(0.05, 0, 1, 0.5)
  k1:k = linsegr:k(5, 0.05, 0, 0.5, 0.001)
  kFc:k init 132  // Carrier frequency, 50 to 300
  Index:k init 2  // Modulation index, 0 to 8
  Mod:a = oscil:a((k1 + Index) * kFc, kFc * (abs(jitter(0.01, 1, 2)) + 2))
  Out2:a = oscili:a(Env, Mod + (kFc / 2))
  Out1:a = oscili:a(Env, Mod + (kFc))
  Mix1:a = Out1 + Out2
  aClip:a = clip(Mix1 * 10, 0.5, 1)
  Flt1:a = butterbp(Mix1, 2000, 3000)
  aL:a, aR:a reverbsc aClip, aClip, 0.9, 200
  aL = aL * Env
  aR = aR * Env
  outs ((Flt1 + aL) * 0.5) * 0.61, ((Flt1 + aR) * 0.5) * 0.61
endin
</CsInstruments>
<CsScore>
i "FOGHORN_SYNTH" 0  2
i "FOGHORN_SYNTH" 5  3.5
i "FOGHORN_SYNTH" 12 2
e 18
</CsScore>
</CsoundSynthesizer>
