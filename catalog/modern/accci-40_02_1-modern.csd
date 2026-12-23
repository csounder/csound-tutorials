<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-40_02_1-modern.csd: Waveshaped Clarinet, ACCCI Version
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // sinus
Tab31@global:i = ftgen(31, 0, 512, 7, -1, 200, -.5, 112, .5, 200, 1)  // transfer function waveshaper

// accci:      40_02_1.orc
// timbre:     clarinet-like
// synthesis:  waveshaping(40)
// basic instrument with duration dependent envelope(02)
// source:     Risset(1969)
// #150 Serial Excerpt with Clarinet-like Sounds by Nonlinearity
// coded:      jpg 8/93

instr 1                         // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)

  dec:i = 0.64                  // idec for idur > .75
  if dur > 0.75 igoto start
  dec = dur - 0.085             // idec for idur <= .75

start:
  env:a = linen:a(255, 0.085, dur, dec) // envelope
  a1:a = oscili:a(env, fqc, 1)  // sinus
  a1 = tablei:a(a1 + 256, 31)   // transfer function
  outall a1 * amp               // scale to amplitude
endin
</CsInstruments>
<CsScore>
// ACCCI: 40_02_1.SCO
// source: Risset (1969)
// #150 Serial Excerpt with Clarinet-like Sounds by Nonlinearity
// coded: jpg 8/93

// GEN functions

// score

//            idur   iamp   ipch
i 1 0.000 0.750 .244 7.04
i 1 0.750 0.250 .    7.07
i 1 1.000 1.000 .    8.00
i 1 2.000 0.200 .    8.02
i 1 2.200 0.200 .    8.04
i 1 2.400 0.200 .    8.05
i 1 2.600 0.200 .    9.00
i 1 2.800 0.200 .    9.04
i 1 3.000 0.250 .    9.05
i 1 3.250 0.250 .    9.00
i 1 3.500 0.250 .    8.05
i 1 3.750 0.250 .    8.00
i 1 4.000 1.000 .    7.04
i 1 5.000 0.125 .    7.07
i 1 5.125 0.125 .    8.00
i 1 5.250 0.125 .    8.02
i 1 5.375 0.125 .    8.04
i 1 5.500 0.125 .    8.05
i 1 5.625 0.125 .    9.00
i 1 5.750 0.125 .    9.04
i 1 5.875 0.125 .    9.05

e
</CsScore>
</CsoundSynthesizer>
