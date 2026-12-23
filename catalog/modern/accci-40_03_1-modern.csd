<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-40_03_1-modern.csd: Waveshaped Drum, ACCCI Version
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // sinus

// accci:      40_03_1.orc
// synthesis:  Waveshaping(40)
// Waveshaper Using Ring Modulation(03)
// source:     Dodge (p.145, 1985)
// coded:      jpg 8/93

instr 1                                       // *****************************************************************
  dur:i = p3
  amp:i = p4
  ifq:i = cpspch(p5)

  a1:a = oscili:a(amp, 1 / dur, 31)           // envelope
  a2:a = oscili:a(a1, ifq, 1)                 // sinus of ring modulation

  a3:a = linseg:a(1, 0.04, 0, dur - 0.04, 0)  // very short envelope
  a4:a = oscili:a(a3, ifq * 0.7071, 1)        // sinus for waveshaper

  // inline code for transfer function:
  // f(x) = 1 + .841x - .707x**2 - .595x**3 + .5x**4 + .42x**5
  // .354x**6 - .279x**7 + .25x**8 + .21x**9

  a5:a = a4 * a4
  a6:a = a5 * a4
  a7:a = a5 * a5
  a8:a = a7 * a4
  a9:a = a6 * a6
  a10:a = a9 * a4
  a11:a = a10 * a4
  a12:a = a11 * a4

  // This is the polynomial representation of the transfer function

  a13:a = 1 + 0.841 * a4 - 0.707 * a5 - 0.595 * a6 + 0.5 * a7 + 0.42 * a8 - 0.354 * a9 - 0.297 * a10 + 0.25 * a11 + 0.21 * a12

  a14:a = a13 * a2                            // ring modulation
  outs a14, a14

endin
</CsInstruments>
<CsScore>
// ACCCI: 40_03_1.SCO
// coded: jpg 8/93

// GEN functions
// carrier

// envelope for sinus at ifq
f 31 0 512 7 0 16 .2 16 .38 16 .54 16 .68 16 .8 16 .9 16 .98 8 1 2 1 6 .96 64 .8313 32 .5704 80 .164
    48 .0521 44 .0159 20 .0092 64 .005 32 0

// score

//  start idur iamp ipch
i 1 0.0   0.2  .244 6.00
i 1 +     0.25 .    6.05
i 1 .     .    .    7.00
i 1 .     0.2  .    7.05
i 1 .     0.2  .    8.00
i 1 .     0.2  .    8.05
i 1 .     0.2  .    9.00
i 1 .     0.2  .    8.07
i 1 .     0.1  .    8.00
i 1 .     0.25 .    7.07
i 1 .     0.25 .    7.00
i 1 .     0.25 .    6.07
i 1 .     0.25 .    6.00

s

i 1 0.0 0.2  .244 8.00
i 1 +   0.25 .    8.05
i 1 .   .    .    9.00
i 1 .   0.2  .    9.05
i 1 .   0.2  .    10.00
i 1 .   0.2  .    10.05
i 1 .   0.2  .    11.00
i 1 .   0.2  .    10.07
i 1 .   0.1  .    10.00
i 1 .   0.25 .    9.07
i 1 .   0.25 .    9.00
i 1 .   0.25 .    8.07
i 1 .   0.25 .    8.00
i 1 .   0.2  .    11.00
i 1 .   0.2  .    10.07
i 1 .   0.1  .    10.00
i 1 .   0.25 .    9.07
i 1 .   0.25 .    9.00
i 1 .   0.25 .    8.07
i 1 .   0.25 .    8.00

e
</CsScore>
</CsoundSynthesizer>
