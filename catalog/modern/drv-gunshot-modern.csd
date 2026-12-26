<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-gunshot-modern.csd: Gunshot and Echo
// Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.
seed 0

// GunShot.csd
// Written by Rory Walsh, 2016.

// instrument 1 is always on. It waits for channel data to change
// and then acts accordingly.

// very simple implementation of a gunshot...
instr FIRE_GUN
  Dur1:i = 0.020
  k1:k = line:k(10000, Dur1, 100)
  ShellBurst:a = oscil:a(0.25, k1)
  Env1:k = linseg:k(1, Dur1, 1, 0, 0, 1, 0)
  ShellBurst = ShellBurst * Env1

  Dur2:i = 0.030
  k1 = line:k(100, Dur2, 100)
  ExitBurst:a = oscil:a(0.25, k1)
  kEnv2:k = linseg:k(1, Dur2, 1, 0, 0, 1, 0)
  ExitBurst = ExitBurst * kEnv2

  Dur3:i = 0.200  // Noise level, 0 to 1
  Env:a = expon:a(0.4, Dur3, 0.0001)
  aEnv2:a = expon:a(1, 10 * 0.3, 0.0001)
  NoiseBurst:a = noise(1, 0)
  Lowpass:a = butterlp(NoiseBurst, 300)
  LowNoise:a = Lowpass * aEnv2

  NoiseBurst = NoiseBurst * Env

  outs (NoiseBurst + LowNoise) * 0.72, (NoiseBurst + LowNoise) * 0.72
  BurstMix:a = ShellBurst + ExitBurst
  outs BurstMix * 0.72, BurstMix * 0.72

  a1:a = reson(NoiseBurst, 300 + rnd31:i(200, 1, 1), 200)
  a2:a = reson(NoiseBurst, 500 + rnd31:i(200, 1, 1), 400)
  a3:a = reson(NoiseBurst, 700 + rnd31:i(200, 1, 1), 600)
  a4:a = reson(NoiseBurst, 900 + rnd31:i(200, 1, 1), 800)

  a5:a = reson(NoiseBurst, 2200 + rnd31:i(1000, 1, 1), 2200)
  a6:a = reson(NoiseBurst, 2400 + rnd31:i(1000, 1, 1), 2400)
  a7:a = reson(NoiseBurst, 2600 + rnd31:i(1000, 1, 1), 2600)
  a8:a = reson(NoiseBurst, 2800 + rnd31:i(1000, 1, 1), 2800)

  ResonanceMix:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8)
  aBalance:a = balance(ResonanceMix, NoiseBurst)
  outs aBalance * 0.72, aBalance * 0.72
endin
</CsInstruments>
<CsScore>
i "FIRE_GUN" 0   3
i "FIRE_GUN" 2   3
i "FIRE_GUN" 2.4 3
i "FIRE_GUN" 2.8 3
i "FIRE_GUN" 5   3
e 9
</CsScore>
</CsoundSynthesizer>
