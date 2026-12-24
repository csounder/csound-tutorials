<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-hrtf-three-modern.csd: Three Places around the Head
// Brian Carty. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "Church.wav", 0, 0, 0)  // Csound computes tablesize

instr 1

  iAz:i = p4
  Elev:i = p5

  tim:i = ftlptim(1)
  // transeg a   dur   ty  b  dur    ty  c    dur   ty  d
  amp:k = transeg:k(0, p3 * 0.1, 0, 0.9, p3 * 0.3, -3, 0.5, p3 * 0.3, -2, 0)
  ain:a loscil3 amp, 50, 1
  left:a, right:a hrtfstat ain, iAz, Elev, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  outs left, right

endin
</CsInstruments>
<CsScore>
// Azim Elev
i 1 0 7 90  0  // to the right
i 1 3 7 -90 -40  // to the left and below
i 1 6 7 180 90  // behind and up
e
</CsScore>
</CsoundSynthesizer>
