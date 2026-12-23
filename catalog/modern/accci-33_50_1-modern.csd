<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-33_50_1-modern.csd: Classical Amplitude Modulation
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // sinus
Tab51@global:i = ftgen(51, 0, 513, 5, 1, 50, 5000, 462, 1)

// accci:      33_50_1.orc
// synthesis:  Amplitude Modulation(33)
// "classical" AM(50)
// coded:      jpg 10/93

instr 1                               // *****************************************************************
  dur:i = p3
  amp:i = p4 / 2                      // holding amplitude within range specified by p4
  fqc:i = p5
  ifc:i = p6
  imod:i = p7                         // normalized modulation index
  fqm:i = p8
  ifm:i = p9
  ife:i = 51

  amod:a = oscili:a(imod * amp, fqm, ifm) // modulator
  a1:a = amod + amp * (2 - imod)      // mix & scale

  env:a = oscili:a(a1, 1 / dur, ife)  // envelope
  a2:a = oscili:a(env, fqc, ifc)      // carrier

  outall a2
endin
</CsInstruments>
<CsScore>
// ACCCI: 33_50_1.SCO
// coded: jpg 10/93

// GEN functions
// carrier & modulator

// envelope

// score

//idur iamp ifqc ifc  imod ifqm ifm ;   increasing
i 1    0    1    .244 400  1    0   100 1  // modulation in steps of 0.2
i 1    +    .    .    .    .    0.2 .   .  // from 0 to 1
i 1    .    .    .    .    .    0.4 .   .
i 1    .    .    .    .    .    0.6 .   .
i 1    .    .    .    .    .    0.8 .   .
i 1    .    .    .    .    .    1   .   .

s

i 1 0 1 .244 400 1 1 150  1  // various modulators
i 1 + . .    .   . . 200  .
i 1 . . .    .   . . 300  .
i 1 . . .    .   . . 400  .
i 1 . . .    .   . . 800  .
i 1 . . .    .   . . 1200 .

e
</CsScore>
</CsoundSynthesizer>
