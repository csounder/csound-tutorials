<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-pm7-modern.csd: Hammer
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
instr 1                        // hammer action simulator
  // """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

  // set initial position and velocity of the mass
  iv0:i = 0
  ix0:i = 0.763

  // set k, z and m
  ik:i = p4
  iz:i = p5
  im2:i = 30
  im3:i = 22

  // normalize (don't touch this!)
  ik = ik / (sr * sr)
  iz = iz / (1000000000 * sr)  // Z GIVEN IN N*s/(kg*10e-9)
  im2 = im2 / 1000000000       // MASS GIVEN IN kg*10e-9
  im3 = im3 / 1000000000       // MASS GIVEN IN kg*10e-9

  kx3:k init ix0
  xprev3:k init ix0 - 1000 * iv0 / sr

  kx2:k init 0
  xprev2:k init 0

  kf1:k = ik * (kx2) + iz * ((kx2 - xprev2))
  if kx3 > kx2 goto nolink
  kf2:k = -kf1 + ik * (kx3 - kx2) + iz * ((kx3 - xprev3) - (kx2 - xprev2))
  kf3:k = -kf2 + ik * (-kx3) + iz * (-(kx3 - xprev3))
  goto next

nolink:
  kf2 = -kf1
  kf3 = ik * (-kx3) + iz * (-(kx3 - xprev3))

next:
  next2:k = kf2 / im2 + 2 * kx2 - xprev2
  next3:k = kf3 / im3 + 2 * kx3 - xprev3

  aout:a = upsamp(next2)
  outall aout

  xprev2 = kx2
  xprev3 = kx3
  kx2 = next2
  kx3 = next3
endin
</CsInstruments>
<CsScore>
//       k  damping
i 1 0  2  .1  300
i 1 2  2  .05 500
i 1 4  2  .2  200
i 1 6  6  .01 50
i 1 12 25 .03 5

e
</CsScore>
</CsoundSynthesizer>
