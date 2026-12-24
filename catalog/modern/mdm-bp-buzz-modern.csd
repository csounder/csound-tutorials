<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-buzz-modern.csd: Bohlen-Pierce: FM and Buzz
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7)

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

// maxalloc 1, 12

turnon 20
instr 1999           // the end
  event_i "e", 0, 11
endin

instr 1

  vol:k = 0.944882   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063  // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  idx:k = 2.41732    // controller 8, 1 to 10
  idx = port(idx, 0.2)

  cps:i = cpstuni(p4, gpierce)
  amp:i = 0.183 * p5 / 127

  gate:k = mxadsr:k(0.02, 0.2, 0.9, 0.2)

  kpan = oscil:k(0.5, 1.3, 1)

  a1:a = foscil(amp, cps, 1, 2, 2 * gate, 1)
  a2:a = linenr:a(a1, 0.01, 0.4, 0.1)

  panlfo:k = kpan + 0.5

  a2 = a2 * vol

  a2 = clip(a2, 1, 28000)
  outs a2 * panlfo, a2 * (1 - panlfo)
  vincr ga1, a2 * 0.64
  vincr ga2, a2 * 0.64
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL, aR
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
