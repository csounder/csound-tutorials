<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-pm6-modern.csd: Plate of Four Masses
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
instr 1                        // square (4 masses) plate, all masses grounded
  // coded by Josep M Comajuncosas / gelida@intercom.es
  // """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

  // set initial position and velocity of the mass
  iv0:i = 0
  ix0:i = 0.702

  // set k, z and m
  ik:i = p4
  iz:i = p5
  im2:i = 25
  im3:i = 31
  im4:i = 27
  im5:i = 29

  // normalize (don't touch this!)
  ik = ik / (sr * sr)
  iz = iz / (1000000000 * sr)  // Z GIVEN IN N*s/(kg*10e-9)
  im2 = im2 / 1000000000       // MASS GIVEN IN kg*10e-9
  im3 = im3 / 1000000000
  im4 = im4 / 1000000000
  im5 = im5 / 1000000000

  ax2:a init ix0
  xprev2:a init ix0 - 1000 * iv0 / sr

  ax3:a init 0
  ax4:a init 0
  ax5:a init 0
  xprev3:a init 0
  xprev4:a init 0
  xprev5:a init 0

  af1:a = ik * (ax2) + iz * ((ax2 - xprev2)) + ik * (ax3) + iz * ((ax3 - xprev3)) + ik * (ax4) + iz * ((ax4 - xprev4)) + ik * (ax5) + iz * ((ax5 - xprev5))
  af2:a = -af1 + ik * (ax3 - ax2) + iz * ((ax3 - xprev3) - (ax2 - xprev2)) + ik * (ax5 - ax2) + iz * ((ax5 - xprev5) - (ax2 - xprev2))
  af3:a = -af1 - af2 + ik * (ax4 - ax3) + iz * ((ax4 - xprev4) - (ax3 - xprev3))
  af4:a = -af1 - af3 + ik * (ax5 - ax4) + iz * ((ax5 - xprev5) - (ax4 - xprev4))
  af5:a = -af1 - af4 - af2

  next2:a = af2 / im2 + 2 * ax2 - xprev2
  next3:a = af3 / im3 + 2 * ax3 - xprev3
  next4:a = af4 / im4 + 2 * ax4 - xprev4
  next5:a = af5 / im5 + 2 * ax5 - xprev5

  outall ax3

  xprev2 = ax2
  xprev3 = ax3
  xprev4 = ax4
  xprev5 = ax5

  ax2 = next2
  ax3 = next3
  ax4 = next4
  ax5 = next5

endin
</CsInstruments>
<CsScore>
//       k  damping
i 1 0 2 .01 100
i 1 2 2 .3  100
i 1 4 2 .8  200
i 1 6 2 .5  50
i 1 8 4 .05 10

e
</CsScore>
</CsoundSynthesizer>
