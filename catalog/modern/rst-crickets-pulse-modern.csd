<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-crickets-pulse-modern.csd: Crickets
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gNextChirp@global:k init 0

instr 1
  // Multiple independent cricket voices
  if gNextChirp <= 0 then
  Dur:i = 0.2 + rnd(0.3)
  iPan:i = rnd(1)
  Freq:i = 3500 + rnd(2000)
  PulseRate:i = 50 + rnd(30)
  event "i", 2, 0, Dur, iPan, Freq, PulseRate
  gNextChirp = 0.3 + rnd(0.7)
  endif
  gNextChirp = gNextChirp - (ksmps / sr)

  // Second voice offset
  Trig2:k = metro(2 + rnd(1.5))
  if Trig2 == 1 then
  event "i", 2, 0, 0.15 + rnd(0.25), rnd(1), 4000 + rnd(1500), 60 + rnd(25)
  endif
endin

instr 2
  iPan:i = p4
  Freq:i = p5
  PulseRate:i = p6

  aNoise:a = rand:a(0.3)

  // Pulse train within chirp
  Pulse:k = lfo:k(1, PulseRate)
  Pulse = (Pulse > 0.3 ? 1 : 0)

  // Overall chirp envelope
  Env:k = expseg:k(0.0001, 0.01, 1, p3 - 0.05, 0.8, 0.04, 0.0001)

  // Slight frequency drift
  FreqDrift:k = Freq + lfo(100, 3 + rnd(2))

  Chirp:a = butterbp(aNoise, FreqDrift, 1200)
  Chirp = Chirp * Pulse * Env * 0.4

  aL:a, aR:a pan2 Chirp, iPan
  outs aL * 12, aR * 12
endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
