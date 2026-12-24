<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week6_1-modern.csd: Lesson 6: Modulation
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // A SINE WAVE

instr 1

  mod:a = oscil:a(p4 * 0.2, cpspch(p5), 1)        // modulator
  sig:a = oscil:a(p4 * 0.8, cpspch(p5) + mod, 1)  // carrier

  outall sig / 9362

endin
</CsInstruments>
<CsScore>
//       st      dur     amp        pitch

i 1 0 2 10000 8.00  // MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
