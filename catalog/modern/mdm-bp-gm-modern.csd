<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-gm-modern.csd: Bohlen-Pierce: Any Instrument
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(2, 0, 32, -2, 13, 3, 261.625565, 61, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

gi2@global:i = sfload("sf_GMbank.sf2")
// sfilist  gi2 ; un-comment: to print out all patches in console
// sfplist  gi2
sfpassign 0, gi2

turnon 20
instr 1999           // the end
  event_i "e", 0, 12
endin

instr 1
  freq:i = cpstuni(p4, gpierce)
  iamp:i = 2 * p5 / 127
  vel:i = p5

  pres:i = 0         // set total number of presets contained in file as maximum value
  pres = 86          // controller 8, 0 to 127

  vol:k = 0.708661   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063  // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  kamp:k = linsegr:k(1, 1, 1, 1, 0)

  a1:a, a2:a sfplay vel, 1, kamp * iamp, freq / 16, int(pres), 0
  sig:a = (a1 + a2) * vol
  sig = clip(sig, 1, 20000)

  aL:a = sig * sqrt(kpan)
  aR:a = sig * sqrt(1 - kpan)
  ga1 = ga1 + aL * 0.43
  ga2 = ga2 + aR * 0.43
  outs aL / 38551, aR / 38551
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL / 38551, aR / 38551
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
