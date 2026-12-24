<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-scan-table-modern.csd: Bohlen-Pierce: Scantable
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(2, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

// tables for instr 1
gi11@global:i = ftgen(11, 0, 128, 7, 0, 128, 0)     // init position
gi12@global:i = ftgen(12, 0, 128, -7, 1, 128, 1)    // masses
gi14@global:i = ftgen(14, 0, 128, -7, 0, 128, 2)    // centering force
gi15@global:i = ftgen(15, 0, 128, -7, 1, 128, 1)    // damping
gi16@global:i = ftgen(16, 0, 128, -7, 0, 128, 0)    // init velocity
gi17@global:i = ftgen(17, 0, 128, -7, 0, 128, 128)  // trajectory

gt51@global:i = ftgen(51, 0, 128, -7, 0, 64, 1, 64, 0) // initial position
gt52@global:i = ftgen(52, 0, 128, -7, 1, 128, 0)    // masses
gt53@global:i = ftgen(53, 0, 128, -7, 0, 64, 100, 64, 0) // stiffness
gt54@global:i = ftgen(54, 0, 128, -7, 1, 128, 1)    // damping
gt55@global:i = ftgen(55, 0, 128, -7, 0, 128, 0)    // initial velocity

turnon 20
instr 1999                                          // the end
  event_i "e", 0, 12
endin

instr 1
  vol:k = 0.737795                                  // controller 7, .1 to 1
  vol = port(vol, 0.1)

  flt:k = 4.14961                                   // controller 9, 1 to 5
  flt = port(flt, 0.06)

  kpan:k = 0.496063                                 // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  frq:i = cpstuni(p4, gpierce)
  amp:i = 10000 * p5 / 127
  gate:k = madsr:k(0.5, 0.3, 0.8618, 1)
  pos:i = 51
  mass:i = 52
  stiff:i = 53
  damp:i = 54
  vel:i = 55
  jit1:k = jitter(frq * 0.02, 0.3, 4)
  jit2:k = jitter(frq * 0.03, 0.3, 7)
  sig1:a = scantable(amp * gate, frq, pos, mass, stiff, damp, vel)
  sig2:a = scantable(amp * gate, frq + jit1, 11, 12, 14, 15, 16)
  sig3:a = scantable(amp * gate, frq + jit2, 16, 15, 14, 12, 11)
  sig:a = sig1 + sig2 + sig3
  sig = dcblock(sig)
  sig = sig * vol
  sig = butlp(sig, flt * frq * 5 * gate)

  sig = clip(sig, 1, 30000)

  aL:a = sig * sqrt(kpan)
  aR:a = sig * sqrt(1 - kpan)
  ga1 = ga1 + aL * 0.63
  ga2 = ga2 + aR * 0.63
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
