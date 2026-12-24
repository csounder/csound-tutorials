<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-fm-modern.csd: Bohlen-Pierce: FM Pad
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
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

turnon 20
instr 1999            // the end
  event_i "e", 0, 13
endin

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

  amp:i = 0.061 * p5 / 127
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

  outs Left * Front + Left * Back, Right * Front + Right * Back
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL + aL, aR + aR
  ga1 = 0
  ga2 = 0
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
