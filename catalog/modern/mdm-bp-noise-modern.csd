<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-noise-modern.csd: Bohlen-Pierce: Tuned Noise
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

instr 1

  vol:k = 0.944882   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063  // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  kbw:k = 25.6929    // controller 8, 1 to 50
  kbw = port(kbw, 0.08)

  cps:i = cpstuni(p4, gpierce)
  amp:i = 1.34 * p5 / 127

  gate:k = madsr:k(0.02, 0.2, 0.9, 0.2)

  krnd:k = rspline:k(0, 1, 1, 8)
  a1:a = rand:a(amp)
  env:k = expsegr:k(10, 1, 3, 1, 0.001)

  af1:a = butterbp(a1, cps, kbw)
  af1 = clip(af1, 2, 30000)
  outs af1 * (env * krnd), af1 * (env * (1 - krnd))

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
