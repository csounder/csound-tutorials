<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-biquad-2-modern.csd: Biquad as a Ringing Object
// Scott Lindroth. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  ipi:i = 3.1415926
  denom:i = sr * 0.5

  pulseSpd:i = p4
  cps:i = p5
  ipan:i = p6
  amp:i = p7
  Modes:i = p8

  pulse:a = mpulse(amp, 0)

  cps = cpspch(cps)

  // filter gain

  amp1:i = 0.0183
  amp2:i = 0.0305
  amp3:i = 0.0305
  amp4:i = 0.0305
  amp5:i = 0.0305
  amp6:i = 0.0305

  // resonance

  rpole1:i = 0.99999
  rpole2:i = rpole1
  rpole3:i = rpole1
  rpole4:i = rpole1
  rpole5:i = rpole1
  rpole6:i = rpole1

  // modal frequencies

  if (Modes == 1) goto modes1
  if (Modes == 2) goto modes2

modes1:
  if1:i = cps  // pot lid
  if2:i = cps * 6.27
  if3:i = cps * 3.2
  if4:i = cps * 9.92
  if5:i = cps * 14.15
  if6:i = cps * 6.23
  goto nextPart

modes2:
  if1 = cps    // uniform wood bar
  if2 = cps * 2.572
  if3 = cps * 4.644
  if4 = cps * 6.984
  if5 = cps * 9.723
  if6 = cps * 12.0
  goto nextPart

nextPart:

  // convert frequency to radian frequency

  theta1:i = (if1 / denom) * ipi
  theta2:i = (if2 / denom) * ipi
  theta3:i = (if3 / denom) * ipi
  theta4:i = (if4 / denom) * ipi
  theta5:i = (if5 / denom) * ipi
  theta6:i = (if6 / denom) * ipi

  // calculate coefficients

  b11:i = -2 * rpole1 * cos(theta1)
  b21:i = rpole1 * rpole1
  b12:i = -2 * rpole2 * cos(theta2)
  b22:i = rpole2 * rpole2
  b13:i = -2 * rpole3 * cos(theta3)
  b23:i = rpole3 * rpole3
  b14:i = -2 * rpole4 * cos(theta4)
  b24:i = rpole4 * rpole4
  b15:i = -2 * rpole5 * cos(theta5)
  b25:i = rpole5 * rpole5
  b16:i = -2 * rpole6 * cos(theta6)
  b26:i = rpole6 * rpole6

  // printk 1, ib 11
  // printk 1, ib 21

  // also try setting the -1 coeff. to 0, but be sure to scale down the amplitude!

  sin1:a = biquad(pulse * amp1, 1, 0, -1, 1, b11, b21)
  sin2:a = biquad(pulse * amp2, 1, 0, -1, 1, b12, b22)
  sin3:a = biquad(pulse * amp3, 1, 0, -1, 1, b13, b23)
  sin4:a = biquad(pulse * amp4, 1, 0, -1, 1, b14, b24)
  sin5:a = biquad(pulse * amp5, 1, 0, -1, 1, b15, b25)
  sin6:a = biquad(pulse * amp6, 1, 0, -1, 1, b16, b26)

  fin:a = (sin1 + sin2 + sin3 + sin4 + sin5 + sin6)

  outs fin * sqrt(p6), fin * sqrt(1 - p6)

endin
</CsInstruments>
<CsScore>
//ins st dur pulseSpd pch   pan amp Modes
i 1   0  12  0        7.089 0   0.7 2
i 1   .  .   .        7.09  1   .   .
i 1   .  .   .        7.091 0.5 .   .

i 1 0 12 0 8.039 0   0.7 2
i 1 0 12 0 8.04  1   0.7 2
i 1 0 12 0 8.041 0.5 0.7 2

i 1 9 . . 7.089 0   . 2
i 1 . . . 7.09  1   . .
i 1 . . . 7.091 0.5 . .

i 1 9 12 0 8.019 0   0.7 2
i 1 9 12 0 8.02  1   0.7 2
i 1 9 12 0 8.021 0.5 0.7 2
e
</CsScore>
</CsoundSynthesizer>
