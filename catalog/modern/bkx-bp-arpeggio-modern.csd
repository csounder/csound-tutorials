<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-bp-arpeggio-modern.csd: Bohlen-Pierce: Harmonic Arpeggio
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7)

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

turnon 20

// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

// Initialize MIDI controllers
instr 1999         // the end
  event_i "e", 0, 11
endin

instr 1

  vol:k init 0.5   // controller 73, 0 to 1
  vol = port(vol, 0.01)

  kpan:k init 0.5  // controller 75, 0 to 1
  kpan = port(kpan, 0.01)

  vrb:k init 0.5   // controller 79, 0 to 1

  note:i = cpstuni(p4, gpierce)
  iveloc:i = 1 * p5 / 127

  gate:k = madsr:k(0.02, 0.2, 0.9, 0.2)

  i1:i = 1 * 0.03
  i2:i = 2 * 0.03
  i3:i = 3 * 0.03
  i4:i = 4 * 0.03
  a1:a = oscili:a(1, note, 1)
  a2:a = oscili:a(1, note + i1, 1)
  a3:a = oscili:a(1, note + i2, 1)
  a4:a = oscili:a(1, note + i3, 1)
  a5:a = oscili:a(1, note + i4, 1)
  a6:a = oscili:a(1, note - i1, 1)
  a7:a = oscili:a(1, note - i2, 1)
  a8:a = oscili:a(1, note - i3, 1)
  a9:a = oscili:a(1, note - i4, 1)
  mix:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9) / 9
  sig:a = mix * vol * iveloc * gate

  aL:a, aR:a pan2 sig, kpan

  outs aL * 71, aR * 71

  Lverb:a = aL * vrb
  Rverb:a = aR * vrb
  vincr ga1, Lverb
  vincr ga2, Rverb
endin

instr 20
  denorm ga1, ga2
  aL:a, aR:a reverbsc ga1, ga2, 0.850, 12000, sr, 0.5, 1
  outs aL * 71, aR * 71
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds
// RISSET'S ARPEGGIO SCORE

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
