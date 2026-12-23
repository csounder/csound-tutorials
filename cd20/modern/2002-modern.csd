<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2002-modern.csd: Two Masses, One End Tied
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

instr 1                        // two masses, one end: M1 <--> M2 <--> ground
  i2pi2:i = 39.47841760436     // (2PI)^2
  // set initial position and velocity of the mass
  iv0:i = 0
  ix0:i = 0.5
  // set frequency, z and m
  freq:i = 500
  iz:i = p5
  im1:i = 30
  im2:i = 30
  // normalize (don't touch this!)
  iz = iz / (1000000000 * sr)  // z given in n*s/(kg*10e-9)
  im1 = im1 / 1000000000       // mass given in kg*10e-9
  im2 = im2 / 1000000000       // mass given in kg*10e-9
  // calculate k according to given freq
  ik:i = i2pi2 * freq * freq * im1
  ik = ik / (sr * sr)
  ax1:a init ix0
  xprev1:a init ix0 - 1000 * iv0 / sr
  ax2:a init 0
  xprev2:a init 0
  af1:a = ik * (ax2 - ax1) + iz * ((ax2 - xprev2) - (ax1 - xprev1))
  af2:a = -af1 + ik * (-ax2) + iz * (-(ax2 - xprev2))
  next1:a = af1 / im1 + 2 * ax1 - xprev1
  next2:a = af2 / im2 + 2 * ax2 - xprev2
  outall next2
  xprev1 = ax1
  xprev2 = ax2
  ax1 = next1
  ax2 = next2
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  -  damping
i 1    0     2    0  5000
i 1    2     2    0  1000
i 1    4     2    0  200
i 1    6     2    0  50
i 1    8     2    0  10
</CsScore>
</CsoundSynthesizer>
