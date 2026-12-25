<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-bp-random-timbre-modern.csd: Bohlen-Pierce: A New Timbre on Each Key
// Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, .5, .333, .25, .2, .125, .0625, .03, .01, .005)
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, 0, .6, 0, .3, 0, .2)
Tab3@global:i = ftgen(3, 0, 2048, 10, 0, 0, 0, 1, 1, 1)
Tab4@global:i = ftgen(4, 0, 2048, 10, 1, .5, .2, .1, .05, .02)
Tab5@global:i = ftgen(5, 0, 2048, 10, 1, 0, .2, 0, .1)
Tab6@global:i = ftgen(6, 0, 2048, 10, 1, 1)
Tab7@global:i = ftgen(7, 0, 2048, 10, 0, 0, 1, 0, 1, 1)
Tab8@global:i = ftgen(8, 0, 2048, 10, 0, 0, 0, 1, 1, 1)
Tab9@global:i = ftgen(9, 0, 2048, 10, 0, 1, 0, .5, .4)
Tab10@global:i = ftgen(10, 0, 2048, 10, 1, 0, 0, 0, 0, .3, .1)

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

turnon 20

// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

// Initialize MIDI controllers
instr 1999        // the end
  event_i "e", 0, 11
endin

instr 1
  vol:k = 0.5     // controller 73, 0 to 1
  vol = port(vol, 0.1)

  vrb:k init 0.5  // controller 75, 0 to 1

  cps:i = cpstuni(p4, gpierce)
  amp:i = 10000 * p5 / 127

  gate:k = madsr:k(0.02, 0.2, 0.9, 0.2)

  note:i = cpstuni(p4, gpierce)
  iveloc:i = 1 * p5 / 127

  ifn:i = rnd(9.5) + 1
  ipan:i = rnd(1.1) * 0.9
  atk:i = rnd(0.02) + 0.003

  a1:a = oscili:a(1, cps, ifn)
  a2:a = oscili:a(1, cps * 1.0017, ifn)
  a3:a = oscili:a(1, cps * 1.003, ifn)
  a4:a = oscili:a(1, cps * 1.00441, ifn)
  mix:a = (a1 + a2 + a3 + a4) / 4
  sig:a = mix * iveloc * vol * gate

  aL:a, aR:a pan2 sig, ipan

  outs aL * 1.6, aR * 1.6
  Lverb:a = aL * vrb
  Rverb:a = aR * vrb
  vincr ga1, Lverb
  vincr ga2, Rverb
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  outs aL * 1.6, aR * 1.6
  clear ga1, ga2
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
