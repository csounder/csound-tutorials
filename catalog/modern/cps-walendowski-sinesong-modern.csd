<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-walendowski-sinesong-modern.csd: Generative Sine Song
// Szymon Walendowski. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ksmps = 64

// reverb buffers
gRvbSendL@global:a init 0
gRvbSendR@global:a init 0
// minor pentatonic arays
giArr1@global:i[] = fillarray:i(110.00, 130.81, 146.83, 164.81, 196.00)
giArr2@global:i[] = fillarray:i(220.00, 261.63, 293.66, 329.63, 392.00)
giArr3@global:i[] = fillarray:i(440.00, 523.25, 587.33, 659.25, 784.00)

instr 1  // notes
  Volume:k = chnget:k("globalVolume")
  env:k = linen:k(0.2, p3 / 2, p3, p3 / 2)
  sig:a = oscili:a(env, p4)
  outs (sig * p5 * Volume) * 2.3, (sig * (1 - p5) * Volume) * 2.3
  gRvbSendL = gRvbSendL + (sig * 0.9)
  gRvbSendR = gRvbSendR + (sig * 0.9)
endin

instr 2  // scheduler
  rampdur1:i = 1 + rnd(4)
  rampdur2:i = 1 + rnd(4)
  rampdur3:i = 1 + rnd(4)
  randpitch1:i = floor(rnd(4.9))
  randpitch2:i = floor(rnd(4.9))
  randpitch3:i = floor(rnd(4.9))

  schedule(1, 0, rampdur1, giArr1[randpitch1], 0.5)
  schedule(1, 0, rampdur2, giArr2[randpitch2], rnd(1))
  schedule(1, 0, rampdur3, giArr3[randpitch3], rnd(1))
  schedule(2, rampdur1 + rnd(7), 0.1)
endin

instr 3  // reverb
  roomsize:k init 0.99
  HFDamp:k init 0.9
  RvbL:a, RvbR:a freeverb gRvbSendL, gRvbSendR, roomsize, HFDamp
  outs RvbL * 2.3, RvbR * 2.3
  clear gRvbSendL
  clear gRvbSendR
endin
</CsInstruments>
<CsScore>
i 2 0 120
i 3 0 120
</CsScore>
</CsoundSynthesizer>
