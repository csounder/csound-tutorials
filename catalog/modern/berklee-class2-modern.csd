<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-class2-modern.csd: Class 2: Detuned Copies
// Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)  // USE GEN10 TO COMPUTE A SAWTOOTH WAVE
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .1, .25)  // USE GEN10 TO COMPUTE AN AUGMENTED SINE WAVE

instr 1
  func:i = p8                            // different ftables
  k1:k = linen:k(p4, p6, p3, p7)         // amp envelope
  a3:a = oscili:a(k1, p5 * 0.998, func)  // detuned copies for chorus
  a2:a = oscili:a(k1, p5 * 1.02, func)
  a1:a = oscili:a(k1, p5, func)
  sig:a = a1 + a2 + a3                   // sum of all oscililators

  outall sig
endin

// this example continues from "class 1 orc" using slightly detuned
// copies of waveforms to create a chorusing effect.
</CsInstruments>
<CsScore>
// Class1.sco

//  instrument   start   duration    amp(p4)    freq(p5)    attack(p6)    release(p7)   waveform(f)
i 1 0 9 .076  440   1   .1 1
i 1 2 7 .0887 523.2 .5  .1 2
i 1 3 6 .101  329.6 .25 .1 2
i 1 5 4 .101  98    .5  .1 2
e  // INDICATES END OF SCORE
</CsScore>
</CsoundSynthesizer>
