<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-korg-35-pair-modern.csd: Two Korg 35 Filters
// Steven Yi. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode k35_lpf(ain:a, cutoff:k, kQ0:k, nonlinear:k, saturation:k):a
  kQ:k = kQ0
  kz1:k init 0
  kz2:k init 0
  kz3:k init 0
  kv1:k init 0
  kv2:k init 0
  kv3:k init 0
  aout:a init 0
  kg:k init 0
  kG:k init 0
  kK:k init 0
  lastcut:k init -1
  lastQ:k init -1
  S35:k init 0
  alpha:k init -1
  lpf2_beta:k init -1
  hpf1_beta:k init -1
  indx:k = 0
  kQ = limit(kQ, 1.0, 10.0)
  kcf:k = cutoff
  if (lastcut != kcf) then
  // pre-warp the cutoff- these are bilinear-transform filters
  kwd:k = 2 * 3.14159265 * kcf
  iT:i = 1 / sr
  kwa:k = (2 / iT) * tan(kwd * iT / 2)
  kg = kwa * iT / 2
  kG = kg / (1 + kg)
  endif
  if (lastQ != kQ) then
  kK = 0.01 + ((2.0 - 0.01) * (kQ / 10.0))
  endif
  if ((lastcut != kcf) || (lastQ != kQ)) then
  lpf2_beta = (kK - (kK * kG)) / (1.0 + kg)
  hpf1_beta = -1.0 / (1.0 + kg)
  alpha = 1.0 / (1.0 - (kK * kG) + (kK * kG * kG))
  endif
  lastcut = kcf
  lastQ = kQ
  while (indx < ksmps) do
  sig:k = ain[indx]
  // ; lpf1
  kv1 = (sig - kz1) * kG
  lp1:k = kv1 + kz1
  kz1 = lp1 + kv1
  ku:k = alpha * (lp1 + S35)
  if (nonlinear == 1) then
  ku = tanh(ku * saturation)
  endif
  // ; lpf2
  kv2 = (ku - kz2) * kG
  lp2:k = kv2 + kz2
  kz2 = lp2 + kv2
  ky:k = kK * lp2
  // ; hpf1
  kv3 = (ky - kz3) * kG
  lp3:k = kv3 + kz3
  kz3 = lp3 + kv3
  hp1:k = ky - lp3
  S35 = (lpf2_beta * kz2) + (hpf1_beta * kz3)
  kout:k = (kK > 0) ? (ky / kK) : ky
  aout[indx] = kout
  indx += 1
  od
  xout aout
endop
opcode k35_hpf(ain:a, cutoff:k, kQ0:k, nonlinear:k, saturation:k):a
  kQ:k = kQ0
  kz1:k init 0
  kz2:k init 0
  kz3:k init 0
  kv1:k init 0
  kv2:k init 0
  kv3:k init 0
  aout:a init 0
  kg:k init 0
  kG:k init 0
  kK:k init 0
  lastcut:k init -1
  lastQ:k init -1
  S35:k init 0
  alpha:k init -1
  hpf2_beta:k init -1
  lpf1_beta:k init -1
  indx:k = 0
  kQ = limit(kQ, 1.0, 10.0)
  kcf:k = cutoff
  if (lastcut != kcf) then
  // pre-warp the cutoff- these are bilinear-transform filters
  kwd:k = 2 * 3.14159265 * kcf
  iT:i = 1 / sr
  kwa:k = (2 / iT) * tan(kwd * iT / 2)
  kg = kwa * iT / 2
  kG = kg / (1 + kg)
  endif
  if (lastQ != kQ) then
  kK = 0.01 + ((2.0 - 0.01) * (kQ / 10.0))
  endif
  if ((lastcut != kcf) || (lastQ != kQ)) then
  hpf2_beta = -kG / (1.0 + kg)
  lpf1_beta = 1.0 / (1.0 + kg)
  alpha = 1.0 / (1.0 - (kK * kG) + (kK * kG * kG))
  endif
  lastcut = kcf
  lastQ = kQ
  while (indx < ksmps) do
  sig:k = ain[indx]
  // ; hpf1
  kv1 = (sig - kz1) * kG
  lp1:k = kv1 + kz1
  kz1 = lp1 + kv1
  ky1:k = sig - lp1
  ku:k = alpha * (ky1 + S35)
  ky:k = kK * ku
  if (nonlinear == 1) then
  ky = tanh(ky * saturation)
  endif
  // ; hpf2
  kv2 = (ky - kz2) * kG
  lp2:k = kv2 + kz2
  kz2 = lp2 + kv2
  hp2:k = ky - lp2
  // ; lpf1
  kv3 = (hp2 - kz3) * kG
  lp3:k = kv3 + kz3
  kz3 = lp3 + kv3
  S35 = (hpf2_beta * kz2) + (lpf1_beta * kz3)
  kout:k = (kK > 0) ? (ky / kK) : ky
  aout[indx] = kout
  indx += 1
  od
  xout aout
endop

instr 1
  Low:k init 1800                                // Low-pass cutoff, 60 to 14000
  LowQ:k init 6                                  // Low-pass resonance, 1 to 10
  High:k init 120                                // High-pass cutoff, 20 to 4000
  HighQ:k init 3                                 // High-pass resonance, 1 to 10
  Sat:k init 2                                   // Drive, 1 to 8
  ain:a = diskin2:a("808loopMono.wav", 1, 0, 1)  // the live input
  a1:a = k35_lpf(ain, Low, LowQ, 1, Sat)
  ahp:a = k35_hpf(a1, High, HighQ, 1, Sat)
  aout:a = ahp * 0.35
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
