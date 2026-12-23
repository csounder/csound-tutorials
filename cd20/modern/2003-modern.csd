<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2003-modern.csd: Two Masses, Both Ends Tied
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

instr 1                        // two masses, both ends: ground <--> M2 <--> M3 <--> ground
  // set initial position and velocity of the mass
  iv0:i = 0
  ix0:i = 0.35
  // set k, z and m
  ik:i = p4
  iz:i = p5
  im2:i = 30
  im3:i = 30
  // normalize (don't touch this!)
  ik = ik / (sr * sr)
  iz = iz / (1000000000 * sr)  // z given in n*s/(kg*10e-9)
  im2 = im2 / 1000000000       // mass given in kg*10e-9
  im3 = im3 / 1000000000       // mass given in kg*10e-9
  ax2:a init ix0
  xprev2:a init ix0 - 1000 * iv0 / sr
  ax3:a init 0
  xprev3:a init 0
  af1:a = ik * (ax2) + iz * ((ax2 - xprev2))
  af2:a = -af1 + ik * (ax3 - ax2) + iz * ((ax3 - xprev3) - (ax2 - xprev2))
  af3:a = -af2 + ik * (-ax3) + iz * (-(ax3 - xprev3))
  next2:a = af2 / im2 + 2 * ax2 - xprev2
  next3:a = af3 / im3 + 2 * ax3 - xprev3
  outall ax3
  xprev2 = ax2
  xprev3 = ax3
  ax2 = next2
  ax3 = next3
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  k    damping
i 1    0     2    0.1  5000
i 1    2     2    0.3  1000
i 1    4     2    0.8  200
i 1    6     2    0.5  50
i 1    8     2    0.9  10
</CsScore>
</CsoundSynthesizer>
