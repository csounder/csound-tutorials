<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-orsimple-modern.csd: Or, Simple
// Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "speech1.aiff", 0.01, 0, 0)
Tab2@global:i = ftgen(2, 0, 65536, 1, "speech1.aiff", 0, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// orsimple.orc
// created  by per byrne villez  1997

instr 1

  // thickener  secondary fundamentals for a1
  fund1:k = linseg:k(p4, p3 * 0.5, p4, p3 * 0.5, p4)
  fund2:k = linseg:k(p4, p3 * 0.5, p4, p3 * 0.5, p4)      // ditto for a2

  // grain amplitude envelopes
  dur:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 1)
  dec:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 1)

  // overall amplitude  envelope
  env:k = linseg:k(0.107, p3 * 0.02, 0.107, p3 * 0.02, 0.107, p3 * 0.96, 0.107)

  // change formant    frequency of a1
  twist:k = linseg:k(1, p3 * 0.4, 1.1, p3 * 0.6, 1)

  // change  formant   frequency of a2
  twist2:k = linseg:k(1.05, p3 * 0.4, 1.14, p3 * 0.6, 1.05)

  oct:k = linseg:k(0, p3 * 0.9, 0, p3 * 0.01, 2, p3 * 0.09, 3) // octiviation envelope

  a1:a = fof(env, fund1, twist, oct, 0, 0.003, dur, dec, 170, 1, 19, p3, 0, 1)
  a2:a = fof(env, fund2, twist2, oct, 0, 0.003, dur, dec, 170, 2, 19, p3, 0, 1)

  outs a1, a2

endin
</CsInstruments>
<CsScore>
// CREATED  BY PER BYRNE VILLEZ   1997

// score
//    start idur  ifq

i 1 0 10 149
e
</CsScore>
</CsoundSynthesizer>
