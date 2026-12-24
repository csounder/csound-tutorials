<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-mb2-modern.csd: Pulsating Harmonics, the High Ones
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 8192, 10, .05, .1, .15, .2, .25, .3, .35, .4, .45, .5, .55, .6, .65, .7, .75, .8, .85, .9, .95, 1)

// MB2.ORC       Simple oscillator with envelope
// Produces RISSET'S pulsating harmonics
// (c) Rajmil Fischman, 1997

instr 2
  // ; parameter list
  // p4: amplitude
  // p5: fundamental
  // p6: attack
  // p7: decay
  // p8: function
  // ; block initialization
  dur:i = p3                          // duration
  amp:i = p4                          // amplitude
  freq:i = p5                         // frequency
  att:i = p6                          // attack
  dec:i = p7                          // decay
  func:i = p8                         // function table
  env:k = linen:k(amp, att, dur, dec) // envelope
  aout:a = oscili:a(env, freq, func)  // oscillator
  outall aout
endin
</CsInstruments>
<CsScore>
//  MB2.SC   Produces pulsating harmonics with emphasis on high frequencies.
// (c) Rajmil Fischman, 1997
// Generating function
//             p3   p4    p5      p6     p7     p8
//instr start dur amp   fund   attack decay function
i 2     0     25  .0916 70     0.1    3.5   2
i 2     .     .   .     70.025 .      .     .
i 2     .     .   .     70.05  .      .     .
i 2     .     .   .     70.075 .      .     .
i 2     .     .   .     70.1   .      .     .
i 2     .     .   .     70.125 .      .     .
i 2     .     .   .     69.975 .      .     .
i 2     .     .   .     69.95  .      .     .
i 2     .     .   .     69.925 .      .     .
i 2     .     .   .     69.9   .      .     .
i 2     .     .   .     69.875 .      .     .
e
</CsScore>
</CsoundSynthesizer>
