<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-strings-three-modern.csd: Bohlen-Pierce: Three Strings
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab3@global:i = ftgen(3, 0, 8192, 10, 1, 0, .5, 0, .2, 0, .1, 0, .05)

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(2, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

turnon 20

ga1@global:a init 0
ga2@global:a init 0
instr 1999           // the end
  event_i "e", 0, 40
endin

instr 1
  vol:k = 0.866142   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  flt:k = 3.01575    // controller 9, 1 to 5
  flt = port(flt, 0.06)

  kpan:k = 0.496063  // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  depth:k = 0.496063 // controller 11, 1 to 0
  depth = port(depth, 0.1)

  res:k = 699.606    // controller 13, 50 to 800
  res = port(res, 0.1)

  res2:k = 1349.21   // controller 14, 50 to 800
  res2 = port(res2, 0.1)

  cps:i = cpstuni(p4, gpierce)
  amp:i = 10000 * p5 / 127
  gate:k = madsr:k(0.005, 0.03, 0.8618, 1)

  mod1:k = lfo:k(1, 5, 0)
  mod2:k = lfo:k(1.1, 4, 1)
  mod3:k = lfo:k(1.3, 6, 1)

  sig1:a = pluck(amp * 0.6, cps + mod1, cps, 0, 1)
  sig2:a = pluck(amp, cps + mod2, cps, 1, 1)
  sig3:a = pluck(amp, cps + mod3, cps, 3, 1)

  sig:a = sig1 + sig2 + sig3

  sig = dcblock(sig * gate)

  af1:a = butbp(sig, 5000 + res, 80)
  af2:a = butbp(sig, 2000 + res2, 240)
  af3:a = butbp(sig, 8000, 800)
  af4:a = butbp(sig, 261.625, 100)

  mix:a = (af1 + af2 + af3 + af4) * vol

  sig = clip((sig * 0.7) + mix, 1, 22000)

  Left:a = sig * sqrt(kpan)
  Right:a = sig * sqrt(1 - kpan)

  Front:k = sqrt(depth)
  Back:k = sqrt(1 - depth)

  ga1 = ga1 + Left * 0.43
  ga2 = ga2 + Right * 0.43

  outs (Left * Front + Left * Back) / 99297, (Right * Front + Right * Back) / 99297
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs (aL + aL) / 99297, (aR + aR) / 99297
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
i 1999 0 40  // stops after 40 seconds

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
