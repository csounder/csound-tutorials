<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-wobble-kill-modern.csd: The Sound that Kills
// Brian Redfern. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

instr 1

  amp:k = p4
  freq:k = 880
  kc1:k = p5
  kc2:k = p6
  vdepth:k = 0.005
  vrate:k = 6

  sig:a = fmbell(amp, freq, kc1, kc2, vdepth, vrate, 1, 1, 1, 1, 1, p7)
  env:k = linen:k(1, p3 / 2, p3, p3 / 4)
  outs (env * sig) * 0.31, (env * sig) * 0.31
endin

instr 2
  spb:i = p3                   // Seconds-per-beat. Must specify "1" in score
  p3 = spb * p4                // Reset the duration
  dur:i = p3                   // Duration
  amp:i = p5 * 10              // Amplitude

  pch:i = cpspch(p6)           // Pitch
  division:i = 1 / (p7 * spb)  // Division of Wobble

  // Oscillators
  a1:a = vco2(amp, pch * 1.005, 0)
  a2:a = vco2(amp, pch * 0.495, 10)
  a1 = a1 * a2 + a1

  // Wobble envelope shape
  itable:i = ftgenonce(0, 0, 8192, -7, 0, 4096, 1, 4096, 0)

  // LFO for wobble sound
  klfo:k = oscil:k(1, division, itable)

  // Filter
  base:i = pch
  mod:i = base * 9
  a1 = moogladder(a1, base + mod * klfo, 0.6)

  // Output
  outall a1 * 0.31
endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0  2 .2 .5 5 16
i 1 4  . .  .  4 14
i 1 6  . .  .  5 18
i 1 10 . .  .  6 17

i 2 0  1 2 0.504 7.04 2
i 2 2  1 2 0.504 7.04 0.333333
i 2 4  1 2 0.603 7.04 2
i 2 6  1 2 0.604 7.03 0.666667
i 2 10 1 2 0.602 7.04
e
</CsScore>
</CsoundSynthesizer>
