<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-noise-drum-modern.csd: Bohlen-Pierce: Risset's Drum
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

grissin@global:i = ftgen(1111, 0, 512, 9, 1, 1, 0)
grisdr5@global:i = ftgen(2222, 0, 512, 5, 4096, 512, 1)
grisdr6@global:i = ftgen(3333, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
grisdr7@global:i = ftgen(4444, 0, 512, 9, 1, 1, 0)
grisdr8@global:i = ftgen(8888, 0, 512, 5, 256, 512, 1)

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

turnon 20
instr 1999           // the end
  event_i "e", 0, 11
endin

instr 1

  kpan:k = 0.496063  // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  vol:k = 0.944882   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  frq:i = cpstuni(p4, gpierce)

  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 0.2, 0.01)
  i1:i = 0.244
  i2:i = 500
  k3:k = line:k(3, 0.5, 1)
  i4:i = 0.153 * 0.8
  i5:i = 500

  a1:a = randi:a(0.153, 4000)
  a1 = oscil:a(a1, k3, 2222)
  a1 = oscil:a(a1, 3000, 1111)
  a2:a = oscil:a(i1, k3, 2222)
  a2 = oscil:a(a2, frq * 0.01, 3333)
  a3:a = oscil:a(i4, k3, 8888)
  a3 = oscil:a(a3, frq, 4444)

  sig:a = (a1 + a2 + a3) * gate * vol

  sig = clip(sig, 1, 28000)
  aL:a = sig * kpan
  aR:a = sig * (1 - kpan)
  outs aL, aR
  vincr ga1, aL * 0.34
  vincr ga2, aR * 0.34
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.80, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL, aR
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
