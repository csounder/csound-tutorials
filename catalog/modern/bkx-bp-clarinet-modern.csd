<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-bp-clarinet-modern.csd: Bohlen-Pierce: FM Clarinet
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab111@global:i = ftgen(111, 0, 8192, -12, 8)  // BESSEL FUNCTION TABLE
Tab333@global:i = ftgen(333, 0, 8192, 9, 1, 1, 90)  // COSINE WAVE TABLE

ga1@global:a init 0
ga2@global:a init 0

gsin@global:i = ftgen(1, 0, 16384, 10, 1)

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision

gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

turnon 20
// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

// Initialize MIDI controllers
instr 1999         // the end
  event_i "e", 0, 12
endin

instr 1
  vol:k init 0.5   // controller 21, 0 to 1
  vol = port(vol, 0.01)
  kpan:k init 0.5  // controller 22, 0 to 1
  kpan = port(kpan, 0.01)
  vrb:k init 0.5   // controller 23, 0 to 1
  vrb = port(vrb, 0.01)

  iveloc:i = 0.5 * p5 / 127
  // inote  cpstmid  giji_12
  note:i = cpstuni(p4, gpierce)

  gate:k = linenr:k(iveloc, 0, 1, 1)
  env:k = linsegr:k(0, 0.1, 1, 2 - 0.3, 1, 0.2, 0)
  ramp:k = linsegr:k(0, 2 / 2, 1, 2 / 2, 0)
  k1:k = ramp * (0.8 - 1 / 0.8) / 2
  k2a:k = ramp * (0.8 + 1 / 0.8) / 2
  // k2b            =         200 * k2a
  k2b:k = k2a
  k3a:k = table:k(k1 * 2, 111, 0, 0, 0)
  k3b:k = k3a * (-1 / 2)
  a1:a = oscil:a(k2b, note * 2, 333)
  a2:a = oscil:a(k1, note * 2, 333)
  a3:a = env * exp(a2 + k3b)
  sig:a = oscil:a(a3, note + a1, 1)
  sig = sig * vol * iveloc

  aL:a, aR:a pan2 sig, kpan

  outs aL * 65, aR * 65

  Lverb:a = aL * vrb
  Rverb:a = aR * vrb
  vincr ga1, Lverb
  vincr ga2, Rverb
endin

instr 20
  denorm ga1, ga2
  aL:a, aR:a reverbsc ga1, ga2, 0.850, 12000, sr, 0.5, 1
  outs aL * 65, aR * 65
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
