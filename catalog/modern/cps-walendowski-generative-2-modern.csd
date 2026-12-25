<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-walendowski-generative-2-modern.csd: Generative II
// Szymon Walendowski. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ksmps = 64

// change for a different piece
seed 0

// reverb buffers
gdelayL@global:a, gdelayR@global:a, gmixL@global:a, gmixR@global:a, gRvbSendR@global:a, gRvbSendL@global:a init 0

// note arrays
giArr1@global:i[] = fillarray:i(130.81, 146.83, 164.81, 220.00, 246.94)
giArr2@global:i[] = fillarray:i(261.63, 293.66, 329.63, 440.00, 493.88)
giArr3@global:i[] = fillarray:i(523.25, 587.33, 659.25, 880.00, 987.77)

// waves
gTri@global:i = ftgen(0, 0, 2^10, 10, 1, 0, -1 / 9, 0, 1 / 25, 0, -1 / 49, 0, 1 / 81)
gSine@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1   // notes
  Volume:k = chnget:k("globalVolume")
  env:k = linen:k(0.2, p3 / 2, p3, p3 / 2)
  sig:a = buzz(env, p4, env * 30, gSine)
  outs (sig * p5 * Volume * 0.2) * 11, (sig * (1 - p5) * Volume * 0.2) * 11
  gRvbSendL = gRvbSendL + (sig * 0.2)
  gRvbSendR = gRvbSendR + (sig * 0.2)
endin

instr 2   // scheduler

  rampdur1:i = 1 + rnd(4)
  rampdur2:i = 1 + rnd(2)
  rampdur3:i = 1 + rnd(2)
  randpitch1:i = floor(rnd(4.9))
  randpitch2:i = floor(rnd(4.9))
  randpitch3:i = floor(rnd(4.9))

  schedule(1, 0, rampdur1, giArr1[randpitch1], 0.4)
  schedule(1, 0, rampdur2, giArr2[randpitch2], rnd(0.9))
  schedule(1, 0, rampdur3, giArr3[randpitch3], rnd(0.9))

  grest@global:i = random:i(5, 10)
  gpercdur@global:i = random:i(2, grest / 2)
  chance:i = random:i(0, 100)
  if (chance < 55) then
  schedule(3, rampdur1, gpercdur)
  endif
  if (chance > 65) then
  schedule(4, rampdur1, gpercdur, giArr1[randpitch1])
  endif
  schedule(2, grest, 0.1)

endin

instr 3   // percussive

  rate:k = rspline:k(2, 15, 0.5, 2)
  amp:k = linen:k(1, gpercdur / 3, gpercdur, gpercdur * rnd(0.6))
  env:k = lfo:k(0.2, rate, 5)
  kpan:k = rspline:k(0, 1, 1, 2)

  anoise:a = noise(env * amp, 0.99 * 1 - amp)
  noisef:a = lowpass2(anoise, 8000 * 1 - amp, 0)
  sig:a = comb(noisef, 1, 0.2, -0.2)

  outl:a = sig * 0.1
  outr:a = sig * (1 - kpan) * 0.1

  gmixL = gmixL + outl * 0.4
  gmixR = gmixR + outr * 0.4
  gRvbSendL = gRvbSendL + outl
  gRvbSendR = gRvbSendR + outr

endin

instr 4   // bass
  env:k = linen:k(0.04, p3 * 0.05, p3, p3 * 0.95)
  sig:a = oscil:a(env * 0.5, p4 / 2, gTri)
  gRvbSendL = gRvbSendL + sig
  gRvbSendR = gRvbSendR + sig
  outs sig * 11, sig * 11
endin

instr 97  // delay
  sigL:a, sigR:a init 0
  sigL = delay(gdelayL + (sigL * 0.7), 1)
  sigR = delay(gdelayR + (sigL * 0.72), 0.5)
  outs sigL * 11, sigR * 11
  clear gdelayL, gdelayR
endin

instr 98  // reverb
  roomsize:k init 0.99
  HFDamp:k init 0.9
  RvbL:a, RvbR:a freeverb gRvbSendL, gRvbSendR, roomsize, HFDamp
  outs RvbL * 11, RvbR * 11
  clear gRvbSendL
  clear gRvbSendR
endin

instr 99  // resonant reverb

  rvt:k = 1
  lpt:i = 0.01
  left:a = comb(gmixL, rvt, lpt * 0.2)
  right:a = comb(gmixR, rvt, lpt * 0.1)
  gdelayL = gdelayL + left * 0.5
  gdelayR = gdelayR + right * 0.5
  outs left * 11, right * 11
  clear gmixL, gmixR

endin
</CsInstruments>
<CsScore>
i 2  0 36
i 97 0 36
i 98 0 36
i 99 0 36
</CsScore>
</CsoundSynthesizer>
