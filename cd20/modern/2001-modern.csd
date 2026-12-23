<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2001-modern.csd: One Mass and the Ground
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

instr 1                        // mass linked to ground: a damped sine wave
  i2pi2:i = 39.47841760436     // (2PI)^2
  // set initial position and velocity of the mass
  iv0:i = 0
  ix0:i = 0.35
  // set frequency, z and m
  freq:i = cpspch(p4)
  iz:i = p5
  im1:i = 30
  // normalize (don't touch this!)
  iz = iz / (1000000000 * sr)  // z given in n*s/(kg*10e-9)
  im1 = im1 / 1000000000       // mass given in kg*10e-9
  // calculate k according to given freq
  ik:i = i2pi2 * freq * freq * im1
  ik = ik / (sr * sr)
  ax1:a init ix0
  xprev1:a init ix0 - 1000 * iv0 / sr
  // calculate actual force and then next position
  af1:a = ik * (-ax1) + iz * (-(ax1 - xprev1))
  next1:a = af1 / im1 + 2 * ax1 - xprev1
  outall next1
  // prepare for next pass
  xprev1 = ax1
  ax1 = next1
endin
</CsInstruments>
<CsScore>
// THE EFFECT OF THE DAMPING
//ins  strt  dur  pch    damping
i 1    0     1.5  8.00   5000
i 1    1.5   1.5  8.00   1000
i 1    3     1.5  8.00   200
i 1    4.5   1.5  8.00   50
i 1    6     1.5  8.00   10

// THE EFFECT OF THE RESTORING FORCE
//ins  strt  dur  pch    damping
i 1    8     1.5  6.00   100
i 1    9.5   1.5  7.00   100
i 1    11    1.5  8.00   100
i 1    12.5  1.5  9.00   100
i 1    14    1.5  10.00  100
</CsScore>
</CsoundSynthesizer>
