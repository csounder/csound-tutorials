<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-fm-bell-modern.csd: Bohlen-Pierce: FM Bell
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1, 0, 0, 0, 0, 0, 0, 0, .25, 0, 0, 0, 0, .075, .5)

ga1@global:a init 0
ga2@global:a init 0

gsin@global:i = ftgen(1, 0, 16384, 10, 1)

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

turnon 20
instr 1999           // the end
  event_i "e", 0, 13
endin

instr 1

  vol:k = 0.944882   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063  // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  vib:k init 12.4803 // controller 1, 5 to 100
  vib = port(vol, 0.1)

  cut:k = 4519.69    // controller 8, 2000 to 10000
  cut = port(cut, 0.1)

  res:k = 55.3543    // controller 9, 10 to 100
  res = port(res, 0.1)

  kpan = 0.496063    // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  cps:i = cpstuni(p4, gpierce)
  amp:i = 1.59 * p5 / 127
  vel:i = p5

  gate:k = madsr:k(0.001, 0.01, 0.48, 1)

  sweep2:k = linsegr:k(1000, 2, 1, 2, 0)
  mod1:k = lfo:k(amp * 0.8, sweep2 + 3 + vib, 3)
  mod2:k = oscil:k(amp, 2.6 + vib, 1)
  mod3:k = oscil:k(amp, 3.2 + vib, 1)

  sig1:a = foscil(mod1, cps, 1, 2, 4, 1)
  sig2:a = foscil(mod2, cps * 1.01, 1, 13, 6, 1)
  sig3:a = foscil(mod3, cps * 0.99, 13, 26, 26, 1)

  sig:a = (sig1 + sig2 + sig3) / 3

  sweep:k = linsegr:k(5000, 6, 100, 2, 0)
  flt:a = butbp(sig, 4000 + sweep, 500)

  sig = ((sig * 0.5) + flt) * gate * vol

  sig = clip(sig, 1, 28000)
  aL:a = sig * sqrt(kpan)
  aR:a = sig * sqrt(1 - kpan)
  outs aL, aR
  vincr ga1, aL * 0.44
  vincr ga2, aR * 0.44
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.80, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 28000)
  aR = clip(aR, 1, 28000)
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
