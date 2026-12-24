<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-strings-nine-modern.csd: Bohlen-Pierce: Nine Strings
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(2, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

ga1@global:a init 0
ga2@global:a init 0

instr 1
  vol:k = 0.708661    // controller 7, 0 to 1
  vol = port(vol, 0.1)

  flt:k = 4.14961     // controller 9, 1 to 5
  flt = port(flt, 0.06)

  kpan:k = 0.496063   // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  depth:k = 0.496063  // controller 11, 1 to 0
  depth = port(depth, 0.1)

  ndx:k = 1.19685     // controller 13, 1 to 6
  ndx = port(ndx, 0.1)

  cps:i = cpstuni(p4, gpierce)
  amp:i = 0.854 * p5 / 127
  gate:k = madsr:k(0.001, 0.03, 0.8618, 1)

  jit1:k = jitter(1.0, 0.3, 0.9)
  jit2:k = jitter(1.7, 0.4, 1.5)
  jit3:k = jitter(1.6, 0.5, 0.7)
  jit4:k = jitter(1.4, 0.3, 2.9)
  jit5:k = jitter(1.5, 0.4, 0.6)
  jit6:k = jitter(1.8, 0.5, 0.9)
  jit7:k = jitter(1.3, 0.2, 3.7)
  jit8:k = jitter(1.2, 0.3, 0.7)

  a1:a = pluck(amp, cps, cps, 0, 1)
  a2:a = pluck(amp, cps * 1.01 + jit1, cps, 0, 1)
  a3:a = pluck(amp, cps * 0.989 + jit2, cps, 0, 1)
  a4:a = pluck(amp, cps * 0.993 + jit3, cps, 0, 1)
  a5:a = pluck(amp, cps * 1.02 + jit4, cps, 0, 1)
  a6:a = pluck(amp, cps * 1.01 + jit5, cps, 0, 1)
  a7:a = pluck(amp, cps * 0.998 + jit6, cps, 0, 1)
  a8:a = pluck(amp, cps * 0.987 + jit7, cps, 0, 1)
  a9:a = pluck(amp, cps * 1.04 + jit8, cps, 0, 1)

  mix:a = a1 + (a2 * 0.78) + (a3 * 0.67) + a4 + (a5 * 0.79) + (a6 * 0.83) + a7 + (a8 * 0.6) + (a9 * 0.57)

  sig:a = dcblock(mix)
  sig = sig * vol * gate

  sig = butlp(sig, limit:k(flt * cps * 8, 20, 18000))

  sig = clip(sig, 1, 30000)

  Left:a = sig * sqrt(kpan)
  Right:a = sig * sqrt(1 - kpan)

  Front:k = sqrt(depth)
  Back:k = sqrt(1 - depth)

  ga1 = ga1 + Left * 0.83
  ga2 = ga2 + Right * 0.83

  outs Left, Right
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL, aR
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
