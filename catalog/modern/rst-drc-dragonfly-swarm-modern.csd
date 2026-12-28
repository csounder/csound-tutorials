<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-dragonfly-swarm-modern.csd: Dr.C: A Swarm of Dragonflies
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gSine@global:i = ftgen(0, 0, 4096, 10, 1)
gRvbL@global:a init 0
gRvbR@global:a init 0
gClose@global:k init 0

instr 5
  // conductor: swarm density and closeness grow over 163 seconds
  kP:k = limit:k(timeinsts() / 163, 0, 1)
  gClose = pow(kP, 1.3)
  Rate:k = 0.3 + 7 * pow(kP, 2.5)
  if metro(Rate) == 1 then
  Note:k = int(random:k(76, 94))
  Dur:k = random:k(4, 7)
  Amp:k = 0.14 * (1 - 0.65 * kP)
  schedulek(4, 0, Dur, Note, Amp)
  endif
endin

instr 4
  // one dragonfly of the swarm: noisy gated wings, distance set by gkClose
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Env:k = linsegr(0, 0.5, 1, 0.5, 0.8, 0.5, 0)
  Dart:k = randomi:k(-0.1, 0.1, 4)
  Rate:k = 28 + randomi:k(-10, 14, 7)
  Wing:k = oscili:k(1, Rate, gSine)
  Gate:k = limit:k((Wing - 0.2) * 4, 0, 1)
  Drop:k = limit:k(randomi:k(-0.5, 1.5, 11) * 4, 0, 1)
  kFl:k = 0.03 + 0.97 * Gate * Drop
  Body:a = butterlp(vco2(1, Freq * (1 + Dart)), Freq * 1.5) * 0.08
  Band:k = 3500 + randomi:k(-1800, 3000, 5)
  Air:a = butterbp(rand(1), Band, Band * 0.7) * 2.2
  Sig:a = tanh((Body + Air) * kFl * Env) * Amp * 1.5
  // far voices are duller, near voices bright
  Sig = butterlp(Sig, 2500 + 9000 * gClose)
  iPan:i = random:i(0.1, 0.9)
  kPan:k = limit:k(iPan + 0.25 * oscili:k(1, random:i(0.05, 0.2), gSine), 0.02, 0.98)
  Dry:k = 0.08 + 0.92 * pow(gClose, 2)
  Send:k = 0.8 * (1 - 0.8 * gClose)
  gRvbL += Sig * Send * sqrt(1 - kPan)
  gRvbR += Sig * Send * sqrt(kPan)
  outs (Sig * Dry * sqrt(1 - kPan)) * 16, (Sig * Dry * sqrt(kPan)) * 16
endin

instr 6
  // thunderous explosion: lowpassed noise burst plus falling sub sine
  Env:k = expseg(0.0001, 0.01, 1, 1.5, 0.4, 10, 0.0001)
  Cut:k = expseg(9000, 0.05, 3000, 3, 200, 9, 60)
  Noi:a = butterlp(butterlp(rand(1), Cut), Cut)
  kF:k = expseg(90, 0.05, 60, 2, 32, 10, 24)
  Sub:a = oscili(1, kF, gSine)
  Boom:a = dcblock2(tanh((Noi * 3 + Sub * 1.5) * Env * 1.5)) * 0.8
  gRvbL += Boom * 0.5
  gRvbR += Boom * 0.5
  outs Boom * 16, Boom * 16
endin

instr 99
  WetL:a, WetR:a reverbsc gRvbL, gRvbR, 0.93, 8000
  outs (WetL * 0.45) * 16, (WetR * 0.45) * 16
  gRvbL = 0
  gRvbR = 0
endin
</CsInstruments>
<CsScore>
i 99 0 36
i 5  0 36
</CsScore>
</CsoundSynthesizer>
