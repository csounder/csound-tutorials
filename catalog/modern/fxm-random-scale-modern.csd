<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-random-scale-modern.csd: Random Notes from a Table
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .3, .1, 0, .05)
Tab2@global:i = ftgen(2, 0, 16, -2, .01, .03, .06, .08, .10, 1.01, 1.03, 1.06, 1.08, 1.10, 2.01, 2.03, 2.06, 2.08, 2.10, 3.01)
Tab3@global:i = ftgen(3, 0, 16, -2, .00, .02, .04, .06, .08, .10, 1.00, 1.02, 1.04, 1.06, 1.08, 1.10, 2.00, 2.02, 2.04, 2.06)

// Constrained Random Pitch Instrument
// This instrument uses randh to choose
// a random index into a table containing
// a set of pitches in PCH format.
// RP

instr 1
  // init section
  sine:i = 1             // sine function in fn1
  amp:i = p4             // p4 has peak amplitude
  base:i = octpch(p5)    // base pitch in octave.pch
  rise:i = p6
  decay:i = p7
  range:i = 0.5          // randh range +/- .5
  randhz:i = p8
  iseed:i = p9           // seed for rand
  pitfn:i = p10          // number of pitch table
  // performance section
  rval:k = randh:k(range, randhz, iseed)
  index:k = 0.5 + rval   // offset to range of 0-1
  varyp:k = table:k(index, pitfn, 1) // map rand index onto pitches in table
  oct:k = octpch(varyp)  // convert table pch value to oct
  gate:k = linen:k(amp, rise, p3, decay)
  sig:a = oscili:a(gate, cpsoct(base + oct), sine)
  outall sig
endin
</CsInstruments>
<CsScore>
// test score for randmap.orc

// table of 16 pitches (all black notes - 3 octaves); no rescaling!

// table of 16 pitches (only whole tones)

// nn st dur amp base rise dec rndhz seed table

i 1 0 30 .266 7.00 .1 5 8 .12345 2

// canon at upper octave

i 1 4 26 . 8.00

// canon at lower octave

i 1 8 22 .319 6.00

s

// repeat with different seed and different pitch table

// nn st dur amp base rise dec rndhz seed table

i 1 0 15 .266 7.00 .1 5 8 .23456 3

// canon at upper octave

i 1 4 11 . 8.00

// canon at lower octave

i 1 8 7 .319 6.00

e
</CsScore>
</CsoundSynthesizer>
