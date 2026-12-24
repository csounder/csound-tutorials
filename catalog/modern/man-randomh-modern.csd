<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-randomh-modern.csd: Random Steps between Two Values
// Kevin Conder, Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Kevin Conder & Menno Knevel, adapted for new args by Francois Pinot.

seed 0

instr 1

  kmin:k init 220  // Choose a random frequency between 220 and 440 Hz.
  kmax:k init 440
  cps:k init 10    // Generate new random numbers at 10 Hz.
  imode:i = p4
  fstval:i = p5

  k1:k = randomh:k(kmin, kmax, cps, imode, fstval)
  sig:a = poscil:a(1, k1)
  outs sig * 0.85, sig * 0.85
endin
</CsInstruments>
<CsScore>
// each time with a different mode.
i 1 0 1
i 1 2 1 2 330
i 1 4 1 3
e
</CsScore>
</CsoundSynthesizer>
