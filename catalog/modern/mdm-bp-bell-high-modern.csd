<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-bell-high-modern.csd: Bohlen-Pierce: High Bell
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

ga1@global:a init 0
ga2@global:a init 0

gsin@global:i = ftgen(1, 0, 16384, 10, 1)

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

turnon 20
instr 1999           // the end
  event_i "e", 0, 13
endin

instr 1

  vol:k = 0.944882   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063  // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  pch:i = cpstuni(p4, gpierce)
  ifm:i = p4
  iveloc:i = 0.8 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 2, 0.01)

  ia:i = 1
  sqa:i = sqrt(ia)

  goto r1

  if ifm > 60 && ifm < 66 igoto r1
  if ifm > 66 && ifm < 72 igoto r2
  if ifm > 72 && ifm < 78 igoto r3
  if ifm > 78 && ifm < 84 igoto r4
  if ifm > 54 && ifm < 60 igoto r5
  if ifm > 48 && ifm < 54 igoto r6
  if ifm > 84 && ifm < 96 igoto r7

r1:
  fmt1:i = 175
  ia1:i = 0.40
  i1:i = 0.1
  fmt2:i = 350
  ia2:i = 0.800
  i2:i = 0.5
  fmt3:i = 2800
  ia3:i = 0.150
  i3:i = 1.6
  igoto numcrunch
r2:
  fmt1 = 262
  ia1 = 0.400
  i1 = 0.1
  fmt2 = 524
  ia2 = 0.800
  i2 = 0.1
  fmt3 = 2700
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch
r3:
  fmt1 = 392
  ia1 = 0.800
  i1 = 0.1
  fmt2 = 784
  ia2 = 0.400
  i2 = 0.1
  fmt3 = 2500
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch
r4:
  fmt1 = 523
  ia1 = 0.800
  i1 = 0.1
  fmt2 = 950
  ia2 = 0.200
  i2 = 0.1
  fmt3 = 2450
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch
r5:
  fmt1 = 784
  ia1 = 0.800
  i1 = 0.0
  fmt2 = 1568
  ia2 = 0.100
  i2 = 0.0
  fmt3 = 2400
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch
r6:
  fmt1 = 1046
  ia1 = 0.800
  i1 = 0.0
  fmt2 = 2092
  ia2 = 0.100
  i2 = 0.0
  fmt3 = 2350
  ia3 = 0.100
  i3 = 1.5
  igoto numcrunch
r7:
  fmt1 = 1568
  ia1 = 0.800
  i1 = 0.0
  fmt2 = 3136
  ia2 = 0.000
  i2 = 0.0
  fmt3 = 4500
  ia3 = 0.100
  i3 = 1.0
numcrunch:
  inj:i = fmt1 / pch
  fc1:i = (inj - int(inj) > 0.5 ? int(inj + 1) : int(inj))
  inj = fmt2 / pch
  fc2:i = (inj - int(inj) > 0.5 ? int(inj + 1) : int(inj))
  inj = fmt3 / pch
  fc3:i = (inj - int(inj) > 0.5 ? int(inj + 1) : int(inj))
  itf:i = 6.28
  amp:i = 3.63
  am:a = oscil:a(1, itf * pch, 1)
  a1:a = oscil:a(amp * ia1, itf * fc1 + pch * am * i1, 1)
  a2:a = oscil:a(amp * ia2, itf * fc2 + pch * am * i2, 1)
  a3:a = oscil:a(amp * ia3, itf * fc3 + pch * am * i3, 1)
  a1 = a1 * sqa
  a2 = a2 * ia * sqa
  a3 = a3 * ia * ia
  sig:a = (a1 + a2 + a3) * gate * vol
  sig = buthp(sig, 500)

  sig = clip(sig, 1, 28000)
  aL:a = sig * sqrt(kpan)
  aR:a = sig * sqrt(1 - kpan)
  outs aL, aR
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
  outs aL, aR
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
