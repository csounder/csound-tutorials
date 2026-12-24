<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-transeg-modern.csd: Curved Segments
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  // p4 and p5 determine the type of curve for each
  // section of the envelope
  env:k = transeg:k(0.01, p3 * 0.25, p4, 1, p3 * 0.75, p5, 0.01)
  a1:a = oscil:a(env, 440, 1)
  outs a1 * 0.85, a1 * 0.85
endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave.

i 1 0 2 2  2
i 1 + . 5  5
i 1 + . 1  1
i 1 + . 0  0
i 1 + . -2 -2
i 1 + . -2 2
i 1 + . 2  -2
e
</CsScore>
</CsoundSynthesizer>
