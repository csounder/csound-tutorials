<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst1-modern.csd: Bassoon, Part by Part
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, .24, .64, .88, .76, .06, .5, .24, .08)

// TSCST1.orc    simple oscillator
// (c) Rajmil Fischman, 1997

instr 1
  // parameter list
  // p4: amplitude
  // p5: frequency
  // p6: function table
  env:k = linen:k(p4, 0.1, p3, 0.2)  // envelope
  aout:a = oscili:a(env, p5, p6)     // oscillator
  outall aout                        // output
endin
</CsInstruments>
<CsScore>
//  tscst1.sco    components of bassoon-like instrument
// (c) Rajmil Fischman, 1997
// FUNCTIONS
// SINEWAVE
// BASSOON-LIKE WAVEFORM
//  p1  p2   p3   p4    p5      p6
//                AMP   FREQ    FUNC
// INDIVIDUAL COMPONENTS
i 1 0  1.5 .0732 123.47 1
i 1 2  .   .195  246.94 .
i 1 4  .   .269  370.41 .
i 1 6  .   .232  493.88 .
i 1 8  .   .0183 617.35 .
i 1 10 .   .153  740.82 .
i 1 12 .   .0732 864.29 .
i 1 14 .   .0244 987.76 .
s
// SUPERPOSITION OF COMPONENTS
i 1 2    12   .0732 123.47 1
i 1 3.5  10.5 .195  246.94 .
i 1 5    9    .269  370.41 .
i 1 6.5  7.5  .232  493.88 .
i 1 8    6    .0183 617.35 .
i 1 9.5  4.5  .153  740.82 .
i 1 11   3    .0732 864.29 .
i 1 12.5 1.5  .0244 987.76 .
s
// BASSOON-LIKE INSTRUMENT
i 1 2   3  .916 123.47  2
i 1 5   .6 .    184.997 .
i 1 5.6 .2 .    92.498  .
i 1 5.8 .2 .    103.826 .
i 1 6   .2 .    116.54  .
i 1 6.2 .4 .    123.47  .
i 1 6.6 .2 .    146.832 .
i 1 6.8 .4 .    123.47  .
i 1 7.2 .2 .    146.832 .
i 1 7.4 .2 .    138.591 .
i 1 7.6 .2 .    123.47  .
i 1 7.8 .2 .    116.54  .
i 1 8   .6 .    123.47  .
e
</CsScore>
</CsoundSynthesizer>
