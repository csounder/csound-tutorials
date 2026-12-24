<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week4_3-modern.csd: Lesson 4: Glissando
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // A SINE WAVE

instr 1

  istart:i = cpspch(p5)              // starting pitch
  fin:i = cpspch(p5 - 1.00)          // end pitch octave down
  gliss:k = line:k(istart, p3, fin)  // line from 1200 to 400
  sig:a = oscil:a(p4, gliss, 1)      // oscillator

  outall sig

endin
</CsInstruments>
<CsScore>
//       st      dur     amp        pitch

i 1 0 2 .854 8.00  // MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
