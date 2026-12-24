<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-fof-modern.csd: Bohlen-Pierce: Voice
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // Sine
Tab32@global:i = ftgen(32, 0, 1024, 19, .5, .5, 270, .5)  // Rising sigmoid
Tab11@global:i = ftgen(11, 0, 1024, -7, 600, 256, 400, 256, 250, 256, 400, 256, 350)
Tab12@global:i = ftgen(12, 0, 1024, -7, 1040, 256, 1620, 256, 1750, 256, 750, 256, 600)
Tab13@global:i = ftgen(13, 0, 1024, -7, 2250, 256, 2400, 256, 2600, 256, 2400, 256, 2400)
Tab14@global:i = ftgen(14, 0, 1024, -7, 2450, 256, 2800, 256, 3050, 256, 2600, 256, 2675)
Tab15@global:i = ftgen(15, 0, 1024, -7, 2750, 256, 3100, 256, 3340, 256, 2900, 256, 2950)
Tab21@global:i = ftgen(21, 0, 1024, -7, 60, 256, 40, 256, 60, 256, 40, 256, 40)
Tab22@global:i = ftgen(22, 0, 1024, -7, 70, 256, 80, 256, 90, 256, 80, 256, 80)
Tab23@global:i = ftgen(23, 0, 1024, -7, 110, 256, 100, 256, 100, 256, 100, 256, 100)
Tab24@global:i = ftgen(24, 0, 1024, -7, 120, 256, 120, 256, 120, 256, 120, 256, 120)
Tab25@global:i = ftgen(25, 0, 1024, -7, 130, 256, 120, 256, 120, 256, 120, 256, 120)

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(2, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

maxalloc 1, 6

turnon 20
instr 1999          // the end
  event_i "e", 0, 11
endin

instr 1
  vol:k = 0.737795  // controller 7, .1 to 1
  vol = port(vol, 0.1)

  flt:k = 3         // controller 9, 1 to 5
  flt = port(flt, 0.06)

  kpan:k = 0.496063 // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  frq:i = cpstuni(p4, gpierce)
  amp:i = 2000 * p5 / 127

  ivibr:i = 4       // Vibrato rate
  vibd:i = 10       // Vibrato depth
  rate:i = 0.5      // Random vowel rate
  det:i = 0.5       // Detune
  leng:i = 10

  gate:k = madsr:k(0.02, 0.2, 0.9, 0.2)

  iseed:i = rnd(1)
  k1:k = randi:k(0.5, rate, iseed)
  k1 = k1 + 0.5
  k2:k = linseg:k(0, 10, vibd, 10, vibd, 10, vibd * 0.3)
  k3:k = oscil:k(k2, ivibr, 1)
  k1f:k = table:k(k1, 11, 1)
  k2f:k = table:k(k1, 12, 1)
  k3f:k = table:k(k1, 13, 1)
  k4f:k = table:k(k1, 14, 1)
  k5f:k = table:k(k1, 15, 1)
  k1b:k = table:k(k1, 21, 1)
  k2b:k = table:k(k1, 22, 1)
  k3b:k = table:k(k1, 23, 1)
  k4b:k = table:k(k1, 24, 1)
  k5b:k = table:k(k1, 25, 1)

  kpitch:k = frq + k3 + det

  a1:a = fof(1.0, kpitch, k1f, 0, k1b, 0.003, 0.02, 0.007, 1000, 1, 32, leng)
  a2:a = fof(0.7, kpitch, k2f, 0, k2b, 0.003, 0.02, 0.007, 1000, 1, 32, leng)
  a3:a = fof(0.5, kpitch, k3f, 0, k3b, 0.003, 0.02, 0.007, 1000, 1, 32, leng)
  a4:a = fof(0.4, kpitch, k4f, 0, k4b, 0.003, 0.02, 0.007, 1000, 1, 32, leng)
  a5:a = fof(0.3, kpitch, k5f, 0, k5b, 0.003, 0.02, 0.007, 1000, 1, 32, leng)
  mix:a = a1 + a2 + a3 + a4 + a5
  sig:a = dcblock(mix)
  sig = sig * vol * gate * amp
  sig = clip(sig, 1, 20000)

  aL:a = sig * sqrt(kpan)
  aR:a = sig * sqrt(1 - kpan)
  ga1 = ga1 + aL * 0.53
  ga2 = ga2 + aR * 0.53
  outs aL / 32768, aR / 32768
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL / 32768, aR / 32768
  ga1 = 0
  ga2 = 0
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
