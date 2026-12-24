<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week12_1-modern.csd: Lesson 12: An Oscillator by Hand
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 0, 16, 1, 224, 1, 16, 0, 16, -1, 224, -1, 16, 0, 512, 0)  // GEN 7 FUNCTION TABLE

instr 1

  env:k = linseg:k(0, p3 / 2, p4, p3 / 2, 0)  // up-down envelope
  index:a = phasor:a(cpspch(p5))              // read table at pitch rate
  sig:a = table:a(index * 1024, 1)            // index table
  outall sig * env                            // output signal

endin
</CsInstruments>
<CsScore>
//       st      dur     amp        pitch

i 1 0 2 .854 8.00  // MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
