<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-pm3-modern.csd: Two Masses between Two Walls
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
instr 1                        // Two masses, both ends. Scheme : (grnd)<-->m2<-->m3<-->(grnd)
  // coded by Josep M Comajuncosas / gelida@intercom.es
  // """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

  // set initial position and velocity of the mass
  iv0:i = 0
  ix0:i = 0.305

  // set k, z and m
  ik:i = p4
  iz:i = p5
  im2:i = 30
  im3:i = 30

  // normalize (don't touch this!)
  ik = ik / (sr * sr)
  iz = iz / (1000000000 * sr)  // Z GIVEN IN N*s/(kg*10e-9)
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
//       k  damping
i 1 0 2 .1 5000
i 1 2 2 .3 1000
i 1 4 2 .8 200
i 1 6 2 .5 50
i 1 8 2 .9 10

e
</CsScore>
</CsoundSynthesizer>
