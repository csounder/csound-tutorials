<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fold-modern.csd: Fold
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  sig:a = poscil3:a(0.8, 400, 1)  // very clean sine
  incr:k = line:k(p4, p3, p5)
  sig = fold(sig, incr)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0  4 2  2
i 1 5  4 5  5
i 1 10 4 10 10
i 1 15 4 1  100  // Vary the fold-over amount from 1 to 100

e
</CsScore>
</CsoundSynthesizer>
