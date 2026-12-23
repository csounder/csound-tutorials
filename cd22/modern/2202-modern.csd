<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2202-modern.csd: Pulsating Harmonics, High Partials
// Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
High@global:i = ftgen(2, 0, 8192, 10, .05, .1, .15, .2, .25, .3, .35, .4, .45, .5, .55, .6, .65, .7, .75, .8, .85, .9, .95, 1)  // 20 harmonics, the higher ones stronger

instr 2                               // simple oscillator with envelope
  // block initialization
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
//ins  strt  dur  amp  fund    att  dec  func
i 2    0     25   .06  70      0.1  3.5  2
i 2    0     25   .06  70.025  0.1  3.5  2
i 2    0     25   .06  70.05   0.1  3.5  2
i 2    0     25   .06  70.075  0.1  3.5  2
i 2    0     25   .06  70.1    0.1  3.5  2
i 2    0     25   .06  70.125  0.1  3.5  2
i 2    0     25   .06  69.975  0.1  3.5  2
i 2    0     25   .06  69.95   0.1  3.5  2
i 2    0     25   .06  69.925  0.1  3.5  2
i 2    0     25   .06  69.9    0.1  3.5  2
i 2    0     25   .06  69.875  0.1  3.5  2
</CsScore>
</CsoundSynthesizer>
