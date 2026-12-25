<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-morsi-jazzy-modern.csd: Jazzy
// Mo Morsi. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

zakinit 30, 30

gKickDrum2Sine@global:i = ftgen(0, 0, 1024, 10, 1)
gSnare4Sine@global:i = ftgen(0, 0, 65536, 10, 1)

// KickDrum
instr 2
  amp:i = p4
  frq:i = p5
  res:i = p6
  k1:k = expon:k(frq, 0.2, frq / 1.01)
  k2:k = expon:k(res, 0.2, res / 2)
  a1:a = oscil:a(amp, k1, gKickDrum2Sine)
  a2:a = reson(a1, k2, 50000)
  a3:a = butterlp(a2 + a1, k1, 1)
  a4:a = butterlp(a3, k1, 1)
  a5:a = butterlp(a4, 2500, 1)
  a6:a = butterhp(a5, 30)
  a7:a = butterhp(a6, 30)
  a8:a = linseg:a(0, 0.01, 1, 0.09, 0.2, 0.12, 0)
  outs (a7 * a8) * 0.084, (a7 * a8) * 0.084
endin

// ClosedHighHat
instr 3
  amp:i = p4
  frq:i = p5
  p3 = 0.1
  env:a = expon:a(10, p3, 0.001)
  sig:a = noise(env * amp, 0)
  sig = butterhp(sig, frq)
  outs sig * 0.084, sig * 0.084
endin

// SnareDrum
instr 4
  amp:i = p4
  cps0:i = p5
  cps1:i = 2.0 * cps0
  cps:k = port(cps0, 0.007, cps1)
  cpsx:k = cps * 1.5
  fmd:k = port(0.0, 0.01, 0.7)
  env1:a = expon:a(1.0, 0.03, 0.5)
  kenv2:k = port(1.0, 0.008, 0.0)
  aenv2:a = interp(kenv2)
  env3:a = expon:a(1.0, 0.025, 0.5)
  a_:a = oscili:a(1.0, cps, gSnare4Sine)
  a1:a = oscili:a(1.0, cps * (1.0 + a_ * fmd), gSnare4Sine)
  a_ = oscili:a(1.0, cpsx, gSnare4Sine)
  a2:a = oscili:a(1.0, cpsx * (1.0 + a_ * fmd), gSnare4Sine)
  a3:a = unirand:a(2.0)
  a3 = a3 - 1.0
  a3 = butterbp(a3, 6000, 8000)
  a3 = a3 * aenv2
  a0:a = a1 + a2 * env3 + a3 * 1.0
  a0 = a0 * env1
  outs (a0 * amp) * 0.084, (a0 * amp) * 0.084
endin

// ManualPluck
instr 5
  pch:i = p4
  env:a = linsegr:a(0, 0.005, p5, p3 - 0.105, p5, 0.1, 0)
  pick:i = 0.4
  sig:a = wgpluck2(0.98, 1, cpspch(pch), pick, 0.6)
  sig = sig * env
  zawm sig, 0
endin

// RCW::Effects::Filter
instr 6
  sig:a = zar(0)
  aout:a = butterlp(sig, 200)
  outs aout * 0.084, aout * 0.084
  zacl 0, 0
endin
</CsInstruments>
<CsScore>
{20 COUNT1
i 2 [0.0 + 2.9 * $COUNT1] 0.5 1.0 45 100
}
{20 COUNT2
i 2 [1.44 + 2.9 * $COUNT2] 0.5 1.0 45 100
}
{20 COUNT3
i 2 [2.52 + 2.9 * $COUNT3] 0.5 1.0 45 100
}
{20 COUNT4
i 3 [0.36 + 2.9 * $COUNT4] 0.4 1.0 7000
}
{20 COUNT5
i 3 [1.08 + 2.9 * $COUNT5] 0.4 1.0 7000
}
{20 COUNT6
i 3 [1.8 + 2.9 * $COUNT6] 0.4 1.0 7000
}
{20 COUNT7
i 4 [0.72 + 2.9 * $COUNT7] 0.4 1.0 147
}
{20 COUNT8
i 4 [1.35 + 2.9 * $COUNT8] 0.4 1.0 147
}
{20 COUNT9
i 4 [2.16 + 2.9 * $COUNT9] 0.4 1.0 147
}
{10 COUNT11
i 5 [11.6 + 6.1 * $COUNT11]  0.5  5.02 1.0
i 5 [12.1 + 6.1 * $COUNT11]  0.5  5.07 1.0
i 5 [12.6 + 6.1 * $COUNT11]  1.35 6.0  1.0
i 5 [13.95 + 6.1 * $COUNT11] 0.5  5.07 1.0
i 5 [14.45 + 6.1 * $COUNT11] 0.5  5.02 1.0
i 5 [14.95 + 6.1 * $COUNT11] 0.5  5.07 1.0
i 5 [15.45 + 6.1 * $COUNT11] 0.5  6.0  1.0
i 5 [15.95 + 6.1 * $COUNT11] 0.5  5.07 1.0
i 5 [16.45 + 6.1 * $COUNT11] 1.25 5.04 1.0
}
i 6 0.0 78.7
</CsScore>
</CsoundSynthesizer>
