<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week10_6-modern.csd: Lesson 10: Bell with Echo
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // A SINE WAVE

instr 1

  env:k = expon:k(1, p3, 0.0001)                        // expon envelope
  sig:a = foscil(p4 * env, cpspch(p5), 1, 1.414, 2, 1)  // an FM bell
  del:a = delay(sig, 0.5)                               // delay .5 seconds
  outall sig + del

endin
</CsInstruments>
<CsScore>
//       st      dur     amp        pitch

i 1 0 2 .793 8.00  // MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
