<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-adsr-140-modern.csd: An Envelope Like the Moogerfooger
// Steven Yi. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode adsr140_calc_coef(num_samps:k, ratio:k):k

  xout exp(-log((1.0 + ratio) / ratio) / num_samps)

endop

// Gated, Re-triggerable ADSR modeled after the Doepfer A-140
opcode adsr140(gate:a, aretrig:a, attack:k, decay:k, sustain:k, krelease:k):a

  state:k init 0           // 0 = attack, 1 = decay, 2 = sustain
  lasttrig:k init -1
  val:k init 0.0
  sig:a init 0
  indx:k = 0

  attack_base:k init 0
  decay_base:k init 0
  release_base:k init 0

  attack_samps:k init 0
  decay_samps:k init 0
  release_samps:k init 0

  attack_coef:k init 0
  decay_coef:k init 0
  sustain_coef:k init 0

  last_attack:k init -1
  last_decay:k init -1
  last_release:k init -1

  if (last_attack != attack) then
  last_attack = attack
  attack_samps = attack * sr
  attack_coef = adsr140_calc_coef(attack_samps, 0.3)
  attack_base = (1.0 + 0.3) * (1 - attack_coef)
  endif

  if (last_decay != decay) then
  last_decay = decay
  decay_samps = decay * sr
  decay_coef = adsr140_calc_coef(decay_samps, 0.0001)
  decay_base = (sustain - 0.0001) * (1.0 - decay_coef)
  endif

  if (last_release != krelease) then
  last_release = krelease
  release_samps = krelease * sr
  release_coef:k = adsr140_calc_coef(release_samps, 0.0001)
  release_base = -0.0001 * (1.0 - release_coef)
  endif

  while (indx < ksmps) do
  if (gate[indx] > 0) then
  kretrig:k = aretrig[indx]
  if (kretrig > 0 && lasttrig <= 0) then
  state = 0
  endif
  lasttrig = kretrig

  if (state == 0) then
  val = attack_base + (val * attack_coef)
  if (val >= 1.0) then
  val = 1.0
  state = 1
  endif
  sig[indx] = val

  elseif (state == 1) then
  val = decay_base + (val * decay_coef)
  if (val <= sustain) then
  val = sustain
  state = 2
  endif
  sig[indx] = val

  else
  sig[indx] = sustain
  endif

  else                     // in a release state
  state = 0
  if (val == 0.0) then
  sig[indx] = 0
  else
  // releasing
  val = release_base + (val * release_coef)
  if (val <= 0.0) then
  val = 0.0
  endif
  sig[indx] = val
  endif

  endif

  indx += 1
  od

  xout sig

endop

instr 1
  pch:i = cps2pch(p4, 12)
  amp:i = ampdbfs(p5)

  mod:k = linseg:k(0.0, p3 * 0.5, 1.0, p3 * 0.5, 0.0)

  gate:a = lfo(1.0, 6 + (mod * 12))
  retrig:a init 0

  // aenv adsr140 agate, aretrig, 0.04, 0.04, 0.9, 0.15
  env:a = adsr140(gate, retrig, 0.04, 0.3, 0.9, 0.15)

  aout:a = vco2(amp, pch)

  aout = moogladder(aout, 500 * (1 + mod * env * 4), 0.6)
  // aout lpf18 aout, 400 * (1 + kmod * aenv), .8, 0.4

  aout = aout * env * mod  // * 0.5

  outs aout * 2.8, aout * 2.8
endin

instr 2
  pch:i = cps2pch(p4, 12)
  amp:i = ampdbfs(p5)

  mod:k = linseg:k(0.0, p3 * 0.5, 1.0, p3 * 0.5, 0.0)

  gate:a = lfo(1.0, 2.0)
  // aretrig = lfo(1.0, 0.8 + kmod)
  retrig:a = lfo(1.0, 4.0 + 8.0 * mod)

  env:a = adsr140(gate, retrig, 0.04, 0.3, 0.25, 0.15)

  aout:a = vco2(amp, pch)

  aout = moogladder(aout, 500 * (1 + mod * env * 4), 0.6)
  // aout lpf18 aout, 400 * (1 + kmod * aenv), .8, 0.4

  aout = aout * env * mod  // * 0.5

  outs aout * 2.8, aout * 2.8
endin
</CsInstruments>
<CsScore>
i 1 0   10  8.00 -12
i 1 0.2 9.8 8.04 -12
i 1 0.4 9.6 8.07 -12

i 1 6.0 10  9.00 -12
i 1 6.2 9.8 9.03 -12
i 1 6.4 9.6 9.08 -12

i 2 18 20 10.00 -12
i 2 19 19 10.02 -12
i 2 20 18 10.04 -12
</CsScore>
</CsoundSynthesizer>
