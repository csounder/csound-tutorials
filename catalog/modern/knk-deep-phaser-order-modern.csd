<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-deep-phaser-order-modern.csd: Phaser That Never Turns Back
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode rescalek(val:k, oldmin:k, oldmax:k, newmin:k, newmax:k):k

  oldrange:k = oldmax - oldmin
  newrange:k = newmax - newmin
  oldsize:k = val - oldmin

  xout (newrange / oldrange) * oldsize + newmin
endop

opcode curvek(val:k, power0:k):k
  power:k = power0

  if (power == 1) then
  power = 1
  elseif (power == 0.5) then
  power = 1
  elseif power > 0.5 then
  power = rescalek(power, 0.5, 1.0, 1, 3.5)
  else
  power = power * 2
  endif

  result:k = pow:k(val, power)

  xout result
endop

// a barberpole version of deepphas1 (i.e. doesn't change direction)
opcode deepphas2(source0:a, spd:k, ord:i, fdbk:k):a
  source:a = source0
  ghalfsine@global:i = ftgenonce(0, 0, 4097, 19, 0.5, 1, 0, 0) // Half Sine
  aexp:a, asaw1:a ephasor spd, 0.5
  ksaw1:k = k(asaw1)
  saw3:k = wrap:k(ksaw1 - 0.5, 0, 1)
  ksaw1 = curvek(ksaw1, 0.83)
  saw3 = curvek(saw3, 0.83)
  sin1:a = oscili:a(1, spd, ghalfsine, 0)                 // 1/2 Sine 0 degrees
  sin3:a = oscili:a(1, spd, ghalfsine, 0.5)               // 1/2 Sine 180 degrees

  source *= 0.6
  outa:a = phaser1(source, ksaw1 * 5500 + 30, ord, fdbk)
  aoutc:a = phaser1(source, saw3 * 5500 + 30, ord, fdbk)
  aout:a = maca(outa, sin1, aoutc, sin3)
  xout aout
endop

instr 1
  spd:k init 0.15                                         // Speed (Hz), -2 to 2
  ord:k init 8                                            // Filter stages (read when the note starts), 2 to 20
  fdbk:k init 0.7                                         // Feedback, 0 to 0.95
  ain:a = diskin2:a("celloop1.wav", 1, 0, 1)
  sig:a = deepphas2(ain, spd, i(ord), fdbk)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
