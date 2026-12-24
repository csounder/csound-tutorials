<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-first-instrument-modern.csd: Three Notes with Another Shape
// Unknown author. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)

instr 113
  k1:k = linen:k(p4, p7, p3, p8)
  a1:a = oscil:a(k1, p5, p6)
  outall a1
endin
</CsInstruments>
<CsScore>
// Function 1 uses the GEN10 subroutine to compute a sine wave
// Function 2 uses the GEN10 subroutine to compute the first sixteen partials of a sawtooth wave

//ins strt dur amp  frq   fn atk rel
i 113 0    2   .305 440   1  1   1
i 113 2.5  2   .305 220   2  .01 1.99
i 113 5    4   .305 110   2  3.9 .1
i 113 10   10  .305 138.6 2  9   1
i 113 10   10  .305 329.6 1  5   5
i 113 10   10  .305 440   1  1   9
</CsScore>
</CsoundSynthesizer>
