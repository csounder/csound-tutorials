<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-pm1-modern.csd: One Mass and a Spring
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

instr 2
  sig:a = oscil:a(0.854, 440, 3)
  outall sig
endin

// """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
instr 1                        // mass linked to ground (damped sine wave)
  // coded by Josep M Comajuncosas / gelida@intercom.es
  // """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

  i2pi2:i = 39.47841760436     // (2pi)^2

  // set initial position and velocity of the mass
  iv0:i = 0
  ix0:i = 0.854

  // set frequency, z and m
  freq:i = cpspch(p4)
  iz:i = p5
  im1:i = 30

  // normalize (don´t touch this!)
  iz = iz / (1000000000 * sr)  // Z GIVEN IN N*s/(kg*10e-9)
  im1 = im1 / 1000000000       // MASS GIVEN IN kg*10e-9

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
//       freq  damping
i 1 0 2 8.00 5000
i 1 2 2 8.00 1000
i 1 4 2 8.00 200
i 1 6 2 8.00 50
i 1 8 2 8.00 10

s
i 1 0 2 6.00  100
i 1 2 2 7.00  100
i 1 4 2 8.00  100
i 1 6 2 9.00  100
i 1 8 2 10.00 100
e
</CsScore>
</CsoundSynthesizer>
