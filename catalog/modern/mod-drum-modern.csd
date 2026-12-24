<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-drum-modern.csd: A Kick from the Browser
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr Kick
  iOctave:i = p5
  Amplitude:i = p4
  Duration:i = p3
  StartTime:i = p2
  OscAmpEnv:a = expsegr:a(0.000100, 0.010000, 1.000000, 0.500000, 0.000100, 0.900000, 0.000100)
  RandAmpEnv:a = expsegr:a(0.000100, 0.001000, 0.500000, 0.002000, 0.040000, 0.500000, 0.000100, 0.010000, 0.000100)
  OscOctEnv:a = linsegr:a(9.200000, 0.050000, iOctave, 0.500000, iOctave, 0.050000, iOctave)
  FreqFromOct0:a = cpsoct:a(OscOctEnv)
  FiltCutoffEnv:a = expsegr:a(20000.000000, 0.300000, 200.000000, 0.900000, 20.000000, 0.500000, 20.000000)
  Osc0:a = oscili:a(OscAmpEnv, FreqFromOct0)
  Rand0:a = rand:a(RandAmpEnv, 2.000000)
  SigMix:a = Osc0 * 0.350000 + Rand0
  Filt0:a = mvclpf3:a(SigMix, FiltCutoffEnv, 0.000000)
  Maths9:a = Filt0 * Amplitude
  outs Maths9 * 5, Maths9 * 5
endin
</CsInstruments>
<CsScore>
t 0 60

i "Kick" 0.000000 0.125000 0.500000 6.273083
i "Kick" 0.250000 0.125000 0.169541 6.025758
i "Kick" 0.375000 0.125000 0.265359 6.299560
i "Kick" 0.500000 0.125000 0.338136 6.156609
i "Kick" 0.750000 0.125000 0.107444 6.010960
i "Kick" 0.875000 0.125000 0.189788 6.502128
i "Kick" 1.250000 0.125000 0.359605 6.290485
i "Kick" 1.375000 0.125000 0.253425 6.694606
i "Kick" 1.750000 0.125000 0.281007 6.072183
i "Kick" 2.250000 0.125000 0.437406 6.517318
i "Kick" 2.500000 0.125000 0.301804 6.185603
i "Kick" 2.625000 0.125000 0.303654 6.217183
i "Kick" 3.000000 0.125000 0.500000 6.328006
i "Kick" 3.125000 0.125000 0.120511 6.111028
i "Kick" 3.250000 0.125000 0.354486 6.277189
i "Kick" 3.500000 0.125000 0.250104 6.001258
</CsScore>
</CsoundSynthesizer>
