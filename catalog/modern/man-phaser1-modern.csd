<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-phaser1-modern.csd: Phaser, First Order
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 9, .5, -1, 0)
Tab2@global:i = ftgen(2, 0, 8192, 9, 1, 1, .25)

// demonstration of phase shifting abilities of phaser1.
instr 1
  // Input mixed with output of phaser1 to generate notches.
  // Shows the effects of different iorder values on the sound
  dur:i = p3
  iamp:i = p4 * 0.05
  order:i = p5                              // number of 1st-order stages in phaser1 network.
  // Divide iorder by 2 to get the number of notches.
  ifreq:i = p6                              // frequency of modulation of phaser1
  feed:i = p7                               // amount of feedback for phaser1

  kamp:k = linseg:k(0, 0.2, iamp, dur - 0.2, iamp, 0.2, 0)

  harms:i = (sr * 0.4) / 100

  sig:a = gbuzz(1, 100, harms, 1, 0.95, 2)  // "Sawtooth" waveform modulation oscillator for phaser1 ugen.
  kfreq:k = oscili:k(5500, ifreq, 1)
  mod:k = kfreq + 5600

  aphs:a = phaser1(sig, mod, order, feed)

  outall (sig + aphs) * iamp
endin
</CsInstruments>
<CsScore>
// inverted half-sine, used for modulating phaser1 frequency
// cosine wave for gbuzz

// phaser1
i 1 0  5 .214 4  .2 .9
i 1 6  5 .214 6  .2 .9
i 1 12 5 .214 8  .2 .9
i 1 18 5 .214 16 .2 .9
i 1 24 5 .214 32 .2 .9
e
</CsScore>
</CsoundSynthesizer>
