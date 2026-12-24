<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-zdf-svf-modern.csd: State Variable Filter Written in Csound
// Steven Yi. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode zdf_svf, aaa, aKK

  ain:a, kcf:k, kR:k xin

  // pre-warp the cutoff- these are bilinear-transform filters
  kwd:k = 2 * 3.1415927 * kcf
  iT:i = 1 / sr
  kwa:k = (2 / iT) * tan(kwd * iT / 2)
  kG:k = kwa * iT / 2

  // ; output signals
  alp:a init 0
  ahp:a init 0
  abp:a init 0

  // ; state for integrators
  kz1:k init 0
  kz2:k init 0

  indx:k = 0
  while indx < ksmps do
  khp:k = (ain[indx] - (2 * kR + kG) * kz1 - kz2) / (1 + (2 * kR * kG) + (kG * kG))
  kbp:k = kG * khp + kz1
  klp:k = kG * kbp + kz2

  // z1 register update
  kz1 = kG * khp + kbp
  kz2 = kG * kbp + klp

  alp[indx] = klp
  ahp[indx] = khp
  abp[indx] = kbp
  indx += 1
  od

  xout alp, abp, ahp

endop

opcode zdf_svf(ain:a, acf:a, aR:a):(a, a, a)

  iT:i = 1 / sr

  // ; output signals
  alp:a init 0
  ahp:a init 0
  abp:a init 0

  // ; state for integrators
  kz1:k init 0
  kz2:k init 0

  indx:k = 0
  while indx < ksmps do

  // pre-warp the cutoff- these are bilinear-transform filters
  kwd:k = 2 * 3.1415927 * acf[indx]
  kwa:k = (2 / iT) * tan(kwd * iT / 2)
  kG:k = kwa * iT / 2

  kR:k = aR[indx]

  khp:k = (ain[indx] - (2 * kR + kG) * kz1 - kz2) / (1 + (2 * kR * kG) + (kG * kG))
  kbp:k = kG * khp + kz1
  klp:k = kG * kbp + kz2

  // z1 register update
  kz1 = kG * khp + kbp
  kz2 = kG * kbp + klp

  alp[indx] = klp
  ahp[indx] = khp
  abp[indx] = kbp
  indx += 1
  od

  xout alp, abp, ahp

endop

gSine@global:i = ftgen(0, 0, 2^14, 10, 1)

instr 1

  aBuzz:a = buzz(1, 100, 50, gSine)
  aLp:a, aBp:a, aHp:a zdf_svf aBuzz, 1000, 1

  outs aHp, aHp

endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
