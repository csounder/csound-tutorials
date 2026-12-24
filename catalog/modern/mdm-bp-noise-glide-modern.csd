<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-noise-glide-modern.csd: Bohlen-Pierce: Falling Noise
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

gi64@global:i = ftgen(64, 0, 8192, 21, 1) // uniform white noise

// maxalloc 1, 12

turnon 20
instr 1999                        // the end
  event_i "e", 0, 13
endin

instr 1

  vol:k = 0.944882                // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063               // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  res:k = 0.283701                // controller 8, .01 to .8
  res = port(res, 0.1)

  mod:k = 15.5                    // controller 9, 1 to 30
  mod = port(mod, 0.1)

  cps:i = cpstuni(p4, gpierce)

  env:k = madsr:k(0.02, 0.2, 0.9, 2)

  kpan = 0.5                      // controller 10, 1 to 0
  kpan = port(kpan, 0.2)

  amp:i = 0.0916 * p5 / 127
  amp2:i = 0.0305 * p5 / 127

  pch:i = cps                     // Starting Pitch
  pch2:i = pow:i(3, 1 / 13)       // Ending Pitch

  ifn:i = 64                      // Uniform White Noise
  env2:k = expon:k(pch, 6, pch2)  // Pitch Envelope
  env3:k = line:k(amp, 6, amp2)
  osc:a = oscil:a(env3, 440, ifn)
  abp:a = butterbp(osc, env2, env2 * (res + 0.003))
  abp = butterbp(abp, env2, env2 * (res + 0.01))
  osc = balance(abp, osc)
  mgate:k = linsegr:k(0, 0.01, 1, 2, 0)
  sig:a = osc * mgate

  sig = clip(sig, 1, 28000)
  aL:a = sig * kpan
  aR:a = sig * (1 - kpan)
  outs aL, aR
  vincr ga1, aL * 0.34
  vincr ga2, aR * 0.34
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL, aR
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 13  // stops after 13 seconds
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
</CsScore>
</CsoundSynthesizer>
