<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-ring-bell-modern.csd: Bohlen-Pierce: Risset's Bell
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

gi12@global:i = ftgen(12, 0, 512, 9, 1, 1, 0)
gi14@global:i = ftgen(14, 0, 513, 5, 1, 512, 0.00195)

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

turnon 20
instr 1999           // the end
  event_i "e", 0, 11
endin

instr 1

  kpan:k = 0.496063  // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  vol:k = 0.944882   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  frq:i = cpstuni(p4, gpierce)
  amp:i = 20000 * p5 / 127

  gate:k = linenr:k(amp, 0, 0.4, 0.01)

  k1:k = oscil:k(1, 0.1, 14)
  sig1:a = oscili:a(k1, frq, 12)
  sig2:a = oscili:a(sig1 * 0.93, frq + (sig1 * 13), 12)

  sig:a = sig1 + sig2

  sig = sig * vol * gate

  sig = clip(sig, 1, 28000)
  aL:a = sig * kpan
  aR:a = sig * (1 - kpan)
  outs aL / 57488, aR / 57488
  vincr ga1, aL * 0.14
  vincr ga2, aR * 0.14
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.80, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL / 57488, aR / 57488
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds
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
