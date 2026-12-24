<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-neworbits-modern.csd: Orbits on Three Surfaces
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// orchestra

// orbits traced on complex 3d surfaces
// z=sin^2*(sqrt(x^2+y^2))
instr 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  rsize:k = linseg:k(0.5, dur * 0.5, 5, dur * 0.5, 0.5) // sweeps both radius size and circle center
  rad0:k = oscil:k(rsize, 1, 1)
  rad1:k = rad0 + 6                     // make a positive radius.

  ax0:a = oscil:a(rad1, fqc, 1, 0.25)   // cosine
  ax:a = ax0 + rsize
  ay0:a = oscil:a(rad1, fqc, 1)         // sine
  ay:a = ay0 - rsize

  az1:a = sin(sqrt(ax * ax + ay * ay))  // compute the surface
  az:a = az1 * az1 - 0.5

  outs az * dclick, az * dclick

endin

// z=ln(x^2+y^2)
instr 2

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  rsize:k = linseg:k(0.5, dur * 0.5, 5, dur * 0.5, 0.5)
  rad0:k = oscil:k(rsize, 1, 1)
  rad1:k = rad0 + 6

  ax0:a = oscil:a(rad1, fqc, 1, 0.25)   // cosine
  ax:a = ax0 + rsize
  ay0:a = oscil:a(rad1, fqc, 1)         // sine
  ay:a = ay0 - rsize

  az:a = log(ax * ax + ay * ay) - 4

  outs az * dclick, az * dclick

endin

// z=-5*x/(x^2+y^2+1)
instr 3

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  rsize:k = linseg:k(0.5, dur * 0.5, 5, dur * 0.5, 0.5)
  rad0:k = oscil:k(rsize, 1, 1)
  rad1:k = rad0 + 6

  ax0:a = oscil:a(rad1, fqc, 1, 0.25)   // cosine
  ax:a = ax0 + rsize
  ay0:a = oscil:a(rad1, fqc, 1)         // sine
  ay:a = ay0 - rsize

  az:a = -5 * ax / (ax * ax + ay * ay + 1)

  outs az * dclick, az * dclick

endin
</CsInstruments>
<CsScore>
// SCORE

//  Sta Dur Amp   Pch
i 1 0   2   .61   8.00
i 2 2   2   .0305 8.00
i 3 4   2   .153  8.00
</CsScore>
</CsoundSynthesizer>
