<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-class3-modern.csd: Class 3: Adding Vibrato
// Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // USE GEN10 TO COMPUTE A SINE WAVE
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)  // USE GEN10 TO COMPUTE A SAWTOOTH WAVE
Tab3@global:i = ftgen(3, 0, 4096, 10, 1, .1, .25)  // USE GEN10 TO COMPUTE AN AUGMENTED SINE WAVE

instr 1
  func:i = p8                                     // different ftables
  rel:i = 0.01
  dell:i = p3 - (p11 * p3)
  sus:i = p3 - (dell - rel)
  k3:k = linseg:k(0, dell, p10, sus, 10, rel, 0)  // linseg info for vibrato
  k2:k = oscil:k(k3, p9, 1)                       // vibrato oscil
  k1:k = linen:k(p4, p6, p3, p7)                  // amp envelope
  a3:a = oscili:a(k1, p5 * 0.999 + k2, func)      // detuned copies for chorus
  a2:a = oscili:a(k1, p5 * 1.01 + k2, func)
  a1:a = oscili:a(k1, p5, func)
  sig:a = a1 + a2 + a3                            // sum of all oscililators

  outall sig
endin

// this example continues from "class 2 orc" incorporating an
// additional oscil and linseg to create a vibrato.
</CsInstruments>
<CsScore>
// Class1.sco

//  instrument   start   duration    amp(p4)    freq(p5)    attack(p6)    release(p7)   waveform(p8)   vibrt(p9)   vibdpth(p10)   vibdel(11)
i 1 0 8  .0705 440   1   .3 2 15 30 .25
i 1 2 11 .0822 523.2 .5  .1 3 0  0  0
i 1 3 5  .094  329.6 .25 .3 3 0  0  0
i 1 5 8  .094  196   .5  .1 3 0  0  0
i 1 8 5  .0705 415.3 .75 .1 2 15 30 .25
i 1 8 5  .094  311.1 .25 .1 3 0  0  0
e  // INDICATES END OF SCORE
</CsScore>
</CsoundSynthesizer>
