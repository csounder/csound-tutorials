<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-40_60_1-modern.csd: Waveshaping with Chebyshev Polynomials
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // sinus
Tab88@global:i = ftgen(88, 0, 8193, 13, 4096, 1, 1, 1)
Tab89@global:i = ftgen(89, 0, 8193, 13, 4096, 1, 1, 1, 1, 2)
Tab90@global:i = ftgen(90, 0, 8193, 13, 4096, 1, 1, 1, 0, 0, 0, 0, 0, 6, 5, 4)

// accci:      40_60_1.orc
// timbre:
// synthesis:  waveshaping(40)
// polynomial function table for transfer function(60)
// general purpose waveshaper(1)
// coded:      jpg 11/93

// sinus and table waveshaper should be the same value
// amplitude input of waveshaping oscillator is int(table length/2)
// p6 'xamp' of GEN 13  is also int(table length/2)
// odd function, always odd harmonics.. check Chebychev function type

instr 1                                   // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  itf:i = p6

  a1:a = oscili:a(4096, fqc, 1)           // sinus
  a1 = tablei:a(a1, itf)                  // transfer function
  // now:  -1 < a1 < 1

  env:a = linen:a(amp, 0.085, dur, 0.04)  // envelope
  outall a1 * env
endin
</CsInstruments>
<CsScore>
// ACCCI: 40_60_1.SCO
// coded: jpg 11/93

// GEN functions
// carrier

// transfer function by GEN 13: use of Chebychev coefficients
//                   xamp    xint    h0 h1 h2  ..... hn

// score

//            idur   iamp   ipch  itf
i 1 0.000 0.750 .244 7.04 88
i 1 0.750 0.250 .    7.07 .
i 1 1.000 1.000 .    8.00 .
i 1 2.000 0.200 .    8.02 89
i 1 2.200 0.200 .    8.04 .
i 1 2.400 0.200 .    8.05 .
i 1 2.600 0.200 .    9.00 .
i 1 2.800 0.200 .    9.04 .
i 1 3.000 0.250 .    9.05 .
i 1 3.250 0.250 .    9.00 .
i 1 3.500 0.250 .    8.05 .
i 1 3.750 0.250 .    8.00 .
i 1 4.000 1.000 .    7.04 90
i 1 5.000 0.125 .    7.07 .
i 1 5.125 0.125 .    8.00 .
i 1 5.250 0.125 .    8.02 .
i 1 5.375 0.125 .    8.04 .
i 1 5.500 0.125 .    8.05 .
i 1 5.625 0.125 .    9.00 .
i 1 5.750 0.125 .    9.04 .
i 1 5.875 0.125 .    9.05 .

e
</CsScore>
</CsoundSynthesizer>
