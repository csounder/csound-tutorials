<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-kspluck-modern.csd: Karplus and Strong by Hand
// Damián Keller. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, -21, 1, 32000)

// orchestra

// example 1: karplus-strong algorithm.
// damian keller. may 1997.
// karplus-strong implemented with a table lookup procedure.
// a table is read and written until the instrument stops.
// length of table determines noisiness.

instr 1
  length:i = 40                 // length of delay line: pitch.

  // indexing.
  index0:a = phasor:a(length)
  index:a = index0 * ftlen(1)   // index to read table.
  a1:a = tablei:a((index), 1)   // previous sample.

  index1:a = index + 1
  a2:a = tablei:a((index1), 1)  // present sample.

  // filter.
  a4:a = (a1 + a2) / 2          // lowpass filter.

  // writing table: FT1 written to FT1, guard point mode.
  tablew a4, index, 1, 0, 0, 2

  outall a4 / 32768
endin
</CsInstruments>
<CsScore>
// SCORE
// A table is initialized to random values.

//    length  Gen21 white noise   amplitude

// inst   st  duration
i 1 0 10
</CsScore>
</CsoundSynthesizer>
