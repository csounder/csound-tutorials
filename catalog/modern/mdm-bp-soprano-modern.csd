<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-soprano-modern.csd: Bohlen-Pierce: Chowning's Soprano
// Richard Boulanger and John Chowning. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)
Tab4@global:i = ftgen(4, 0, 512, -7, 3000, 71, 3000, 168, 2300, 100, 2100, 71, 2000, 102, 2000)
Tab5@global:i = ftgen(5, 0, 512, -7, .025, 71, .02, 102, .025, 71, .05, 268, .06)
Tab6@global:i = ftgen(6, 0, 512, -7, .25, 71, .25, 102, .08, .05, 339, .05)
Tab7@global:i = ftgen(7, 0, 512, -7, 5, 71, 2.3, 102, 1.5, 237, 2.5, 102, 2.3)
Tab8@global:i = ftgen(8, 0, 512, -7, 5, 512, 6.5)

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

// maxalloc 1, 12

turnon 20
instr 1999           // the end
  event_i "e", 0, 13
endin

instr 1

  vol:k = 0.950394   // controller 7, .1 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063  // controller 10, 1 to 0
  kpan = port(kpan, 0.1)

  note:i = cpstuni(p4, gpierce)
  iveloc:i = 10000 * p5 / 127

  gate:k = madsr:k(0.02, 0.2, 0.9, 0.2)

  i7:i = note
  i2:i = 7000
  i2 = (i2 / i7) + 0.5
  i2 = int(i2)
  i3:i = 0.04
  i4:i = 0.25
  i5:i = 5 * 0.4
  i6:i = 5
  i8:i = i5 / i4
  i9:i = exp(1.5 * log(7000 / 32767))
  i10:i = 0.00311 * log(i7)
  i11:i = sqrt(7000 / 32767)
  i12:i = (1 - i3) * i11
  i13:i = i4 * i7
  i14:i = i9 * i3
  a1:a = linenr:a(i12, 0.1, 1, 0.08)
  a2:a = oscil:a(i13, i7, 3)
  a8:a = i7 + a2
  a4:a = linenr:a(i10, 0.6, 2, 0.1)
  a4 = oscil:a(a4, i6, 3)
  a5:a = randi:a(i10, 15)
  a6:a = linsegr:a(0.03, 0.07, 0.03, 0.03, 0, 1 - 0.1, 0)
  a6 = a4 + a5 + a6 + 1.
  a1 = oscili:a(a1, (a8 + a2) * a6, 3)
  a7:a = (a2 * i8) + i2
  a3:a = linsegr:a(0, 0.07, 0.1, 0.03, 1., 2 - 0.18, 1, 0.02, 0.1, 0.06, 0)
  a3 = a3 * (i9 * i3)
  a3 = oscili:a(a3, a7 * a6, 3)
  sig:a = (a1 + a3) * iveloc * vol * gate
  sig = clip(sig, 1, 28000)
  aL:a = sig * kpan
  aR:a = sig * (1 - kpan)
  outs aL / 32768, aR / 32768
  vincr ga1, aL * 0.64
  vincr ga2, aR * 0.64
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL / 32768, aR / 32768
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 13  // stops after 13 seconds

// end of score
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
