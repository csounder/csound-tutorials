<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-brownian-string-modern.csd: A String in a Heat Bath
// Reiner Zorn. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// 'Buses' for collecting voices:
gLeft@global:a init 0
gRight@global:a init 0

opcode verlet(ka:k, kb:k, kc:k, ik:i, nlin:k, kaa:k, attlim:i, nvert:i):(a, k)
  // This opcode does the Verlet calculation. It also handles the attack phase.
  // But the release handling is left to the caller.

  setksmps 1

  delta:i = 1 / sr
  dp2:i = delta * delta

  pos0:a init 0
  pos1:a init 1e-7
  posl:a init 1e-7

  att:k init 1
  if (att > 0) then
  ka = kaa
  kb = 0
  endif

  eta:a = random:a(-1.7320508, 1.7320508)
  if nvert == 0 then
  afor:a = -ik * (1 + nlin * pos1 * pos1) * pos1
  else
  afor = -ik * (pos1 * pos1 - nlin) * pos1
  endif
  pos:a = pos1 + ka * (pos1 - pos0) + kc * (afor + kb * eta)
  pos0 = pos1
  pos1 = pos

  krms:k = rms(pos)
  if (att > 0) then
  // printsk "A: %g %g %g %g %g \n", timeinsts(), ka, kb, kc, k(apos1)
  if (abs(k(pos - pos0)) > attlim) then
  att = 0

  endif
  else
  // printks "   %g %g %g %g %g \n", 0.1, timeinsts(), ka, kb, kc, k(apos1)
  endif

  xout pos, att

endop

instr 1

  xtratim 10

  impact:i = 1     // Impact, 0 to 1
  attt:i = 0.02    // Attack, 0.001 to 1
  izeta:i = 0.8    // Damping, 0 to 100
  zetar:i = 10     // D release, 0 to 1000
  temp0:k = 0.02   // Temperature, 0 to 300
  tempr:i = 0.5    // T release, 0 to 10
  nlin:k init 0.4  // Nonlinearity, 0 to 100
  stereo:i = 0     // Stereo, 0 to 1: off | on
  nvert:i = 0      // Invert, 0 to 1: off | on

  tempe:k = expsegr:k(1, 10, 1, tempr, 1e-10)
  iom:i = 6.28318531 * cpsmidinn(p4)
  ik:i = iom * iom
  temp0 = temp0 * ik
  delta:i = 1 / sr
  dp2:i = delta * delta
  attz:i = 15.42 / attt

  attlim:i = 0.5 * impact * iom * delta * (p5 / 127 * 0dbfs)
  temp:k = tempe * temp0
  if (release() == 0) then
  kzeta:k = izeta
  else
  kzeta = izeta + zetar
  endif
  kzd:k = kzeta * delta
  ka:k = exp(-kzd)
  iaa:i = exp(attz * delta)
  kb:k = sqrt(2 * kzeta * temp * sr)
  if (abs(kzd) > 1e-6) then
  kc:k = (1 - ka) / (sr * kzeta)
  else
  kc = dp2
  endif
  if (release() == 0) then
  kaa:k = iaa
  else
  kaa = ka
  endif
  off:k init 0
  zero:a init 0

  if (off == 0) then
  posl:a, att:k verlet ka, kb, kc, ik, nlin, kaa, attlim, nvert
  krms:k = rms(posl)
  // printks "RMS: %.7f\n", 0.1, krms
  if ((att == 0) && (krms < 1e-6)) then
  off = 1
  endif
  if (nvert == 0) then
  if (stereo == 0) then
  gLeft = gLeft + posl
  gRight = gRight + posl
  else
  posr:a, att verlet ka, kb, kc, ik, nlin, kaa, attlim, nvert
  gLeft = gLeft + posl
  gRight = gRight + posr
  endif
  else
  // For 'invert' DC has to be blocked.
  if (stereo == 0) then
  gLeft = gLeft + dcblock(posl)
  gRight = gRight + dcblock(posl)
  else
  posr, att verlet ka, kb, kc, ik, nlin, kaa, attlim, nvert
  gLeft = gLeft + dcblock(posl)
  gRight = gRight + dcblock(posr)
  endif
  endif
  endif

endin

instr 110

  Volume:k init 1  // Volume, 0.01 to 10
  nvert:i = 0      // Invert, 0 to 1: off | on

  Left:a = Volume * gLeft
  Right:a = Volume * gRight
  // protects your ears:
  Leftc:a = limit:a(Left, -10, +10)
  Rightc:a = limit:a(Right, -10, +10)
  outs Leftc * 0.56, Rightc * 0.56

  clear gLeft
  clear gRight

endin
</CsInstruments>
<CsScore>
i 110 0 12
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.55 48 100
i 1 0.6 0.55 55 80
i 1 1.2 0.55 60 90
i 1 1.8 0.55 63 85
i 1 2.4 0.55 67 95
i 1 3   0.55 72 110
i 1 3.6 0.55 70 90
i 1 4.2 1.1  67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
