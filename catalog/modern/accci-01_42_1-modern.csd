<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_42_1-modern.csd: Vibrato
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // sinus

// accci:        01_42_1.orc
// synthesis:    simple(01)
// basic instrument with small scale FM for vibrato (42)
// source:       Dodge(1985)
// coded:        jpg 10/93

instr 1                                // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqc:i = p5
  ifc:i = p6
  width:i = p7
  rate:i = p8
  ifm:i = p9

  mod:a = oscili:a(width, rate, ifm)   // LFO modulator
  mod = fqc + mod
  env:a = linen:a(amp, 0.1, dur, 0.1)  // prevent clicks
  a1:a = oscili:a(env, mod, ifc)       // carrier waveform
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_42_1.SCO
// coded: jpg 10/93

// GEN functions
// waveform

// score

//  st idur iamp ifqc ifc iwidth irate ifm
i 1 0  1    .244 800  1   8      5     1
i 1 3  1    .    .    .   16     .     .
i 1 6  1    .    .    .   24     .     .

i 1 9  1 . . . 8  2 .
i 1 12 1 . . . 16 . .
i 1 15 1 . . . 24 . .

e
</CsScore>
</CsoundSynthesizer>
