<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-risset-pad-modern.csd: Bohlen-Pierce: Pad of Clouds
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

turnon 20

prealloc 1, 12
maxalloc 1, 12

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 58, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

// tables for instr 9
gi81@global:i = ftgen(81, 0, 8192, 10, 1)
gi82@global:i = ftgen(82, 0, 8192, 10, 1, 0, 0.6, 0, 0.3, 0, 0.2, 0, 0.1)
gi83@global:i = ftgen(83, 0, 8192, 10, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.1)
gi84@global:i = ftgen(84, 0, 8192, 10, 1, 0.5, 0.2, 0.1, 0.05, 0.02, 0, 0, 0, 0.1, 0, 0.1, 0, 0, 0.1, 0, 0, 0.1, 0, 0, 0.1, 0, 0, 0, 0.1, 0, 0.1)
gi85@global:i = ftgen(85, 0, 8192, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1) // Pulse
gi86@global:i = ftgen(86, 0, 8192, 10, 1, 0, 0.5, 0, 0.333, 0, 0, 0, 0.2, 0, 0.167) // Pulse Wave 1/n odd series 1 point missing
gi87@global:i = ftgen(87, 0, 8192, 10, 0, 0, 0, 0, 0.4, 0.5, 0.6, 0.7, 0.8, 1, 1)
gi88@global:i = ftgen(88, 0, 8192, 10, 1, 1, 1, 1, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7)
gi89@global:i = ftgen(89, 0, 8192, 10, 0, 0, 0, 0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7)
gi90@global:i = ftgen(90, 0, 8192, 10, 1, 0, 1, 0, 0.1, 0, 0.3, 0, 0.5, 0, 0.7)
gi91@global:i = ftgen(91, 0, 8192, 10, 10, 10, 9, 0, 0, 0, 3, 2, 0, 0, 1)
gi92@global:i = ftgen(92, 0, 8192, 10, 10, 0, 0, 0, 5, 0, 0, 0, 0, 0, 3)
gi93@global:i = ftgen(93, 0, 8192, 10, 10, 0, 0, 0, 0, 3, 1)
gi94@global:i = ftgen(94, 0, 8192, 9, 1, 3, 0, 3, 1, 0, 9, 0.333, 180)
gi95@global:i = ftgen(95, 0, 8192, 9, 0.5, -1, 0)
gi96@global:i = ftgen(96, 0, 8192, 9, 1, 3, 0, 3, 1, 0, 6, 1, 0)
instr 1999                                                // the end
  event_i "e", 0, 13
endin

instr 1

  g811@global:k init 20                                   // density - min - 10, max - 4000
  g811 = 324.173                                          // controller 8, 10 to 4000
  g811 = port(g811, 0.07)

  g813@global:k init 81                                   // ftable - min 81, max - 96
  g813 = 81.1181                                          // controller 9, 81 to 96
  g813 = port(g813, 0.06)

  // k1 - k10   min = .1   max = 6

  k1:k init 0.1
  k2:k init 0.5
  k3:k init 1
  k4:k init 1.5
  k5:k init 2
  k6:k init 2.5
  k7:k init 3
  k8:k init 3.5
  k9:k init 4
  k10:k init 4.5
  kpan:k init 0.5

  vol:k = 0.944882                                        // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan = 0.496063                                         // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  amp:i = 1.4 * p5 / 127

  frq:i = cpstuni(p4, gpierce)

  gate:k = linsegr:k(1, 0.61, 1, 0.3, 0.85, 2.2, 0.02)

  rise:i = 0.7
  env1:k = expseg:k(0.01, rise, amp * 1200, 8 + i(g811) - rise, 0.01)
  k1 = randi:k(frq * 0.05, 1, 0.2 / (p2 + i(g811)))
  k2 = randi:k(frq * 0.25, 0.1, 0.3 / (p2 + i(g811)))
  a1:a = oscili:a(env1, frq + k1 + k2, i(g813))
  env11:k = expseg:k(0.01, rise, amp * 0.83 * 1200, 8 + i(g811) - rise, 0.01)
  g811 = randi:k(frq * 0.05 * 1.154, 1, 0.2 / (p2 + 8 + i(g811)))
  k12:k = randi:k(frq * 0.25 * 1.154, 0.1, 0.3 / (p2 + 8 + i(g811)))
  a11:a = oscili:a(env11, frq * 1.154 + g811 + k12, i(g813))
  env21:k = expseg:k(0.01, rise, amp * 0.33 * 1200, 8 + i(g811) - rise, 0.01)
  k21:k = randi:k(frq * 0.051 * 0.417, 1, 0.2 / (p2 + 8 + i(g811)))
  k22:k = randi:k(frq * 0.25 * 1.417, 0.1, 0.3 / (p2 + 8 + i(g811)))
  a21:a = oscili:a(env21, frq * 1.417 + k21 + k22, i(g813))
  env31:k = expseg:k(0.01, rise, amp * 0.67 * 1200, 8 + i(g811) - rise, 0.01)
  k31:k = randi:k(frq * 0.05 * 1.604, 1, 0.2 / (p2 + 8 + i(g811)))
  k32:k = randi:k(frq * 0.25 * 1.604, 0.1, 0.3 / (p2 + 8 + i(g811)))
  a31:a = oscili:a(env31, frq * 1.604 + k31 + k32, i(g813))
  env41:k = expseg:k(0.01, rise, amp * 1200, 8 + i(g811) - rise, 0.01)
  k41:k = randi:k(frq * 0.05 * 2.521, 1, 0.2 / (p2 + 8 + i(g811)))
  k42:k = randi:k(frq * 0.25 * 2.521, 0.1, 0.3 / (p2 + i(g811)))
  a41:a = oscili:a(env41, frq * 2.521 + k41 + k42, i(g813))
  env51:k = expseg:k(0.01, rise, amp * 0.33 * 1200, 8 + i(g811) - rise, 0.01)
  k51:k = randi:k(frq * 0.05 * 2.792, 1, 0.2 / (p2 + 8 + i(g811)))
  k52:k = randi:k(frq * 0.25 * 2.792, 0.1, 0.3 / (p2 + 8 + i(g811)))
  a51:a = oscili:a(env51, frq * 2.792 + k51 + k52, i(g813))
  env61:k = expseg:k(0.01, rise, amp * 0.33 * 1200, 8 + i(g811) - rise, 0.01)
  k61:k = randi:k(frq * 0.05 * 3.383, 1, 0.2 / (p2 + 8 + i(g811)))
  k62:k = randi:k(frq * 0.25 * 3.383, 0.1, 0.3 / (p2 + 8 + i(g811)))
  a61:a = oscili:a(env61, frq * 3.383 + k61 + k62, i(g813))
  a1 = a1 + a11 + a21 + a31 + a41 + a51 + a61
  a3:a = multitap(a1, 0.1 + i(k1), 0.5, 0.1 + i(k2), 0.5, 0.1 + i(k3), 0.5, 0.1 + i(k4), 0.5, 0.1 + i(k5), 0.5, 0.1 + i(k6), 0.5, 0.1 + i(k7), 0.5, 0.1 + i(k8), 0.5, 0.1 + i(k9), 0.5, 0.1 + i(k10), 0.5)

  sig:a = (a1 + a3) * gate * vol

  sig = clip(sig, 1, 28000)
  aL:a = sig * kpan
  aR:a = sig * (1 - kpan)
  outs aL / 10240, aR / 10240
  vincr ga1, aL * 0.64
  vincr ga2, aR * 0.64
endin

instr 20
  denorm ga1, ga2
  k12:k init 0.57                                         // reverb send min .1, max 1
  al:a, ar:a reverbsc ga1, ga2, k12, 12000, sr, 0.2, 0
  sigld:a = dcblock(al)
  sigrd:a = dcblock(ar)
  sigl:a = clip(sigld, 2, 30000)
  sigr:a = clip(sigrd, 2, 30000)
  outs sigl / 10240, sigr / 10240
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
