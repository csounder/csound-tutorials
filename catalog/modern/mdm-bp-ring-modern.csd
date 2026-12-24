<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-ring-modern.csd: Bohlen-Pierce: Ring Modulation
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

gi51@global:i = ftgen(51, 0, 513, 5, 0.01, 512, 1)
gi52@global:i = ftgen(52, 0, 8192, 9, 1, 1, 0)
gi53@global:i = ftgen(53, 0, 512, 9, 0, 42, 1, 172, 1, 84, -1, 172, -1, 42, 0)

// maxalloc 1, 12

turnon 20
instr 1999                                 // the end
  event_i "e", 0, 15
endin

instr 1

  vol:k = 0.944882                         // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063                        // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  i3:i = pow:i(3, 1 / 13)
  range:i = i3 * 6
  frq:k init 1 + (range - (1)) * 64 / 127  // controller 8, 1 to irange
  frq = port(frq, 0.1)

  mod:k = 15.6142                          // controller 9, 1 to 30
  mod = port(mod, 0.1)

  note:i = cpstuni(p4, gpierce)

  env:k = madsr:k(0.02, 0.2, 0.9, 2)

  amp:i = 1 * p5 / 127
  gate:k = linenr:k(mod + 20, 0.01, 4.2, 2)
  k1:k = envlpx:k(mod + 512, 0.01, 0.6, 0.6, 51, 1, 0.01)
  i1:i = pow:i(3, 1 / 13)

  a1:a = oscili:a(k1, note * (1 - i1) + frq, 52)
  a2:a = oscili:a(a1, note * 1.001, 53)

  sig:a = (a1 * a2) * env * amp * vol

  sig = clip(sig, 1, 28000)
  aL:a = sig * kpan
  aR:a = sig * (1 - kpan)
  outs aL / 93623, aR / 93623
  vincr ga1, aL * 0.44
  vincr ga2, aR * 0.44
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL / 93623, aR / 93623
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 15  // stops after 15 seconds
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
