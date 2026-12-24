<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-jspluck-modern.csd: Jaffe and Smith by Hand
// Damián Keller. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, -21, 1, 32000)

// orchestra
// example 2: jaffe-smith algorithm.
// damian keller. may 1997.
// karplus-strong implemented with a table lookup procedure.
// a table is read and written until the instrument stops.
// pitch and decay controlled independently. allpass filter.

instr 1

  // initialization.
  length:i = 40                 // length of delay line: pitch.
  decay:a = a(0.3)              // coeficient of allpass filter: decay. (.9 to .01)
  // small values for longer decay.

  // indexing.
  index0:a = phasor:a(length)
  index:a = index0 * ftlen(1)   // index to read table.
  a1:a = tablei:a((index), 1)   // previous sample.

  index1:a = index + 1
  a2:a = tablei:a((index1), 1)  // present sample.

  // allpass filter.
  a3:a = (decay * a1 + a2)      // allpass filter, adecay controls decay.
  a4:a = a3 - (decay * a3)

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
