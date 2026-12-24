<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-pm2-modern.csd: Two Masses in a Row
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
instr 1                        // : m1<-->m2<-->(grnd)
  // coded by Josep M Comajuncosas / gelida@intercom.es
  // """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

  i2pi2:i = 39.47841760436     // (2pi)^2

  // set initial position and velocity of the mass
  iv0:i = 0
  ix0:i = 0.946

  // set frequency, z and m
  // ifreq  =       cpspch(p4)
  freq:i = 500
  iz:i = p5
  im1:i = 30
  im2:i = 30

  // normalize (don't touch this!)
  iz = iz / (1000000000 * sr)  // z given in N*s/(kg*10e-9)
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
//       freq  damping
i 1 0 2 8.00 5000
i 1 2 2 8.00 1000
i 1 4 2 8.00 200
i 1 6 2 8.00 50
i 1 8 2 8.00 10
e
s
i 1 0 2 6.00  100
i 1 2 2 7.00  100
i 1 4 2 8.00  100
i 1 6 2 9.00  100
i 1 8 2 10.00 100
e
</CsScore>
</CsoundSynthesizer>
