<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-phaser2-modern.csd: Phaser, Second Order
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 8192, 9, 1, 1, .25)

instr 2         // demonstration of phase shifting abilities of phaser2.
  // Input mixed with output of phaser2 to generate notches.
  // Demonstrates the interaction of imode and ksep.
  dur:i = p3
  iamp:i = p4 * 0.04
  order:i = p5  // number of 2nd-order stages in phaser2 network
  freq:i = p6   // not used
  feed:i = p7   // amount of feedback for phaser2
  imode:i = p8  // mode for frequency scaling
  sep:i = p9    // used with imode to determine notch frequencies
  kamp:k = linseg:k(0, 0.2, iamp, dur - 0.2, iamp, 0.2, 0)
  harms:i = (sr * 0.4) / 100

  // "Sawtooth" waveform exponentially decaying function, to control notch frequencies
  sig:a = gbuzz(1, 100, harms, 1, 0.95, 2)
  kline:k = expseg:k(1, dur, 0.005)
  aphs:a = phaser2(sig, kline * 2000, 0.5, order, imode, sep, feed)

  outall (sig + aphs) * iamp
endin
</CsInstruments>
<CsScore>
// cosine wave for gbuzz

// phaser2, imode=1
i 2 00 10 .214 8 .2 .9 1 .33
i 2 11 10 .214 8 .2 .9 1 2

// phaser2, imode=2
i 2 22 10 .214 8 .2 .9 2 .33
e
</CsScore>
</CsoundSynthesizer>
