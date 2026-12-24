<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-bpfmclar-modern.csd: An FM Clarinet in Pure Tuning
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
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

gji_12@global:i = ftgen(22, 0, 32, -2, 12, 2, 256, 60, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 7 / 5, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2)

turnon 20
instr 1999           // the end
  event_i "e", 0, 12
endin

instr 1

  vol:k = 0.944882   // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063  // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  iveloc:i = 0.7 * p5 / 127
  note:i = cpstuni(p4, gji_12)

  gate:k = linenr:k(iveloc, 0, 1, 1)
  env:k = linsegr:k(0, 0.1, 1, 2 - 0.3, 1, 0.2, 0)
  ramp:k = linsegr:k(0, 2 / 2, 4, 2 / 2, 0)
  k1:k = ramp * (0.8 - 1 / 0.8) / 2
  k2a:k = ramp * (0.8 + 1 / 0.8) / 2
  k2b:k = 200 * k2a
  k3a:k = table:k(k1 * 2, 111, 0, 0, 0)
  k3b:k = k3a * (-1 / 2)
  a1:a = oscil:a(k2b, note * 2, 333)
  a2:a = oscil:a(k1, note * 2, 333)
  a3:a = env * 0.232 * exp(a2 + k3b)
  sig:a = oscil:a(a3, note + a1, 1)

  sig = sig * gate * vol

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
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL, aR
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
