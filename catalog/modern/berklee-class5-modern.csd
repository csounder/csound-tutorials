<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-class5-modern.csd: Class 5: Sweeping a Filter
// Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // USE GEN10 TO COMPUTE A SINE WAVE

instr 1
  sweep:k = expon:k(100, 3, 5000)
  a1:a = rand:a(0.0305)
  filt:a = reson(a1 * 0.05, sweep, 100)
  sig:a = a1 + filt
  outall sig
endin

// this is a simple example demonstrating the use of sweeping a
// filter through a noise generator.
</CsInstruments>
<CsScore>
// Class5.sco

// instr(p1) start(p2) dur(p3)
i 1 0 3
e  // INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
