<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-many-modern.csd: Bohlen-Pierce: Three Instruments at Once
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

turnon 20

gi2@global:i = sfload("sf_GMbank.sf2")
// sfilist  gi2 ; un-comment: to print out all patches in console
// sfplist  gi2
sfpassign 0, gi2
instr 1999           // the end
  event_i "e", 0, 31
endin

instr 3
  freq:i = cpstuni(p4, gpierce)
  iamp:i = 2 * p5 / 127
  vel:i = p5

  pres:i = 0         // set total number of presets contained in file as maximum value
  pres = 86          // controller 17, 0 to 127

  vol:k = 0.708661   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063  // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  kamp:k = linsegr:k(3, 1, 1, 1, 0)

  a1:a, a2:a sfplay vel, 1, kamp * iamp, freq / 16, 56, 0 // int(ipres), 0
  sig:a = (a1 + a2) * vol
  sig = clip(sig, 1, 20000)

  aL:a = sig * sqrt(kpan)
  aR:a = sig * sqrt(1 - kpan)
  ga1 = ga1 + aL * 0.43
  ga2 = ga2 + aR * 0.43
  outs aL / 32768, aR / 32768
endin

instr 2

  vol:k = 0.708661   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063  // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  kbw:k = 25.6929    // controller 8, 1 to 50
  kbw = port(kbw, 0.08)

  cps:i = cpstuni(p4, gpierce)
  amp:i = 20000 * p5 / 127

  gate:k = madsr:k(0.02, 0.2, 0.9, 0.2)

  krnd:k = rspline:k(0, 1, 1, 8)
  a1:a = rand:a(amp)
  env:k = expsegr:k(10, 1, 3, 1, 0.001)

  af1:a = butterbp(a1, cps, kbw)
  af1 = clip(af1, 2, 30000)
  outs (af1 * (env * krnd)) / 32768, (af1 * (env * (1 - krnd))) / 32768

endin

instr 1
  vol:k = 0.708661   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  flt:k = 4.14961    // controller 9, 1 to 5
  flt = port(flt, 0.06)

  kpan:k = 0.496063  // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  depth:k = 0.496063 // controller 11, 1 to 0
  depth = port(depth, 0.1)

  ndx:k = 1.19685    // controller 13, 1 to 6
  ndx = port(ndx, 0.1)

  amp:i = 2000 * p5 / 127
  frq:i = cpstuni(p4, gpierce)
  gate:k = madsr:k(0.6, 0.21, 0.78, 2)

  jit1:k = jitter(1, 0.3, 0.4)
  jit2:k = jitter(2, 0.3, 0.5)
  sig1:a = foscil(amp * gate, frq + jit1, 1, 2, ndx + 2, 1)
  sig2:a = foscil(amp * gate, frq + jit2, 1, 2, ndx + 4, 1)
  sig3:a = foscil(amp * gate, frq, 1, 1, ndx + 3, 1)

  sig:a = sig1 + sig2 + sig3

  sig = dcblock(sig)
  sig = sig * vol
  sig = butlp(sig, flt * frq * 5 * gate)

  sig = clip(sig, 1, 22000)

  Left:a = sig * sqrt(kpan)
  Right:a = sig * sqrt(1 - kpan)

  Front:k = sqrt(depth)
  Back:k = sqrt(1 - depth)

  ga1 = ga1 + Left * 0.63
  ga2 = ga2 + Right * 0.63

  outs (Left * Front) / 32768, (Right * Front) / 32768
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
i 1999 0 31  // stops after 31 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.66 48 100
i 3 0.6 0.66 55 80
i 3 1.2 0.66 60 90
i 3 1.8 0.66 63 85
i 3 2.4 0.66 67 95
i 3 3   0.66 72 110
i 3 3.6 0.66 70 90
i 3 4.2 1.32 67 80
i 3 5.4 3    48 85
i 3 5.4 3    60 85
i 3 5.4 3    63 85
i 3 5.4 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 17.6 0.66 48 100
i 1 18.2 0.66 55 80
i 1 18.8 0.66 60 90
i 1 19.4 0.66 63 85
i 1 20   0.66 67 95
i 1 20.6 0.66 72 110
i 1 21.2 0.66 70 90
i 1 21.8 1.32 67 80
i 1 23   3    48 85
i 1 23   3    60 85
i 1 23   3    63 85
i 1 23   3    67 85
</CsScore>
</CsoundSynthesizer>
