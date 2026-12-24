<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-sean3-modern.csd: Pitch Dive
// Sean Meagher. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // USE GEN10 TO COMPUTE A SINE WAVE

// toot1.orc

instr 1
  iscale:i = p4 * 0.333
  rate:i = p8
  k1:k = linseg:k(p6, rate, p7, rate, p6)
  a1:a = oscil:a(iscale, p5 * k1, 1)
  a2:a = oscil:a(iscale, p5 * k1 * 1.003, 1)
  a3:a = oscil:a(iscale, p5 * k1 * 0.996, 1)
  a4:a = a1 + a2 + a3
  outall a4
endin
</CsInstruments>
<CsScore>
// toot1.sco

//instr start dur amp  freq frqscale1 frqscale2 pitchrate
i 1     0     8   .854 440  1         .1        4
e  // INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
