<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-walendowski-sea-modern.csd: Generative Sea
// Szymon Walendowski. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ksmps = 64

seed 0

gRvbSendL@global:a init 0
gRvbSendR@global:a init 0

instr 1
  Volume:k = 0.4

  beta:k = randomi:k(0, 1, 0.05)
  pink:a = pinker()
  white:a = noise(0.8, beta)

  num1:k = randomi:k(0, 2, 0.05)
  num2:k = rspline:k(0, 1, 0.2, 1)

  num3:k = randomi:k(0, 2, 0.3)
  num4:k = rspline:k(0, 1, 0.2, 1)

  al:a = (num1 * pink + num2 * white) * Volume
  ar:a = (num3 * pink + num4 * white) * Volume

  gRvbSendL = gRvbSendL + al
  gRvbSendR = gRvbSendR + ar

  outs al, ar
endin

instr 2
  roomsize:k init 0.9
  HFDamp:k init 0.8

  RvbL:a, RvbR:a freeverb gRvbSendL, gRvbSendR, roomsize, HFDamp
  outs RvbL, RvbR
  clear gRvbSendL
  clear gRvbSendR
endin
</CsInstruments>
<CsScore>
i 1 0 120
i 2 0 120
</CsScore>
</CsoundSynthesizer>
