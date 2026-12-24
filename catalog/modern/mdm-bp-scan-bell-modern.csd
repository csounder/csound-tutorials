<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-scan-bell-modern.csd: Bohlen-Pierce: Scanned Bell
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

turnon 20

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(42, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

gi21@global:i = ftgen(21, 0, 128, 10, 1)                  // Initial Condition/State
gi22@global:i = ftgen(22, 0, 128, -7, 0.5, 128, 1)        // Initial Masses
gi23@global:i = ftgen(23, 0, 16384, -23, "3pierceTorus-128x8") // Spring matrix
gi24@global:i = ftgen(24, 0, 128, -7, 0, 64, 0.3, 64, 0)  // Centering Force
gi25@global:i = ftgen(25, 0, 128, -7, 0.5, 128, 0.1)      // Damping
gi26@global:i = ftgen(26, 0, 128, -7, 0.1, 128, 0.3)      // Initial Velocity
gi27@global:i = ftgen(27, 0, 128, -7, 0, 128, 128)        // Trajectory
instr 1999                                                // the end
  event_i "e", 0, 12
endin

instr 1

  kpan:k = 0.92126                                        // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  vol:k = 0.944882                                        // controller 7, 0 to 1
  vol = port(vol, 0.1)

  frq:i = cpstuni(p4, gpierce)
  amp:i = 17000 * p5 / 127

  condfn:i = 21
  rate:i = 0.01
  velf:i = 26
  masf:i = 22
  spgmtrxf:i = 23
  cntrf:i = 24
  dampf:i = 25
  damp:k = 2
  left:i = 0.5
  right:i = 0.5
  id:i = 2
  a0:a = a(0)

  gate:k = mxadsr:k(0.01, 0.2, 0.58, 1)

  scanu condfn, rate, velf, masf, spgmtrxf, cntrf, dampf, damp, left, right, -0.05, 0.1, 0.1, 0.1, 0, a0, 0, id
  sig:a = scans(amp * gate, frq, 27, id, 4)
  sig = dcblock(sig)
  sig = butterlp(sig, frq * 8 * gate)
  sig = butterlp(sig, frq * 8 * gate)

  sig = sig * vol * gate

  sig = clip(sig, 1, 28000)
  aL:a = sig * sqrt(kpan)
  aR:a = sig * sqrt(1 - kpan)
  outs aL / 32768, aR / 32768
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
  outs aL / 32768, aR / 32768
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 12  // stops after 12 seconds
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
