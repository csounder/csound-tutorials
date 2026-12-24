<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-lorenz-modern.csd: Bohlen-Pierce: Lorenz FM
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

gsin@global:i = ftgen(8, 0, 8192, 10, 1)

turnon 20
instr 1999            // the end
  event_i "e", 0, 13
endin

instr 1
  vol:k = 0.950394    // controller 7, .1 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063   // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  cps:i = cpstuni(p4, gpierce)
  amp:i = 10000 * p5 / 127

  gate:k = madsr:k(0.02, 0.2, 0.9, 0.2)

  mod:k init 9.6378   // controller 14, 0 to 24
  ksv:k init 3.33465  // controller 15, .1 to 8
  krv:k init 9.55906  // controller 16, 2 to 10
  kbv:k init 0.470157 // controller 17, .1 to 1.667

  ax:a, ay:a, az:a lorenz ksv, krv, kbv, 0.01, 0.6, 0.6, 0.6, 1
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)

  matk:i = 0.001      // controller 9, .001 to 14
  mdec:i = 0.433638   // controller 11, .001 to 1
  msus:i = 0.976378   // controller 12, 0 to 1
  mrel:i = 1.91181    // controller 13, .1 to 4

  env:k = madsr:k(matk, mdec, msus, mrel)
  afm:a = foscil(env * amp, cps + kx, 1, 1 + kz, mod * ky, gsin)

  sig:a = clip(afm * vol, 0, 30000)
  aL:a = sig * kpan
  aR:a = sig * (1 - kpan)
  outs aL / 32768, aR / 32768
  vincr ga1, aL * 0.4
  vincr ga2, aR * 0.4
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL / 32768, aR / 32768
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
