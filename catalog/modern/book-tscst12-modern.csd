<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst12-modern.csd: Two Waveshapers, Beating
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 13, 0.5, 1, 0, 1, .7, .8, .3, .1, .8, .9, 1, 1)
Tab3@global:i = ftgen(3, 0, 512, 7, 0, 96, 1, 96, .8, 96, .84, 96, 0.77, 32, 0.6, 96, 0)  // SHORT SOUNDS
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 32, 1, 32, .8, 64, .9, 128, 0.6, 128, 0.4, 100, 0.25, 28, 0)  // LONG SOUNDS

// TSCST12.orc
// (c) Rajmil Fischman, 1997

instr 13                                       // dynamic waveshaping instrument
  // two beating sources
  // distortion index changes according to
  // function indicated by p11
  // ;parameter list
  // p4 : amplitude
  // p5 : pitch
  // p6 : oscillator function
  // p7 : waveshaping function
  // p8 : envelope (distortion index) function
  // ; initialization block
  ifr:i = cpspch(p5)                           // pitch to freq
  offset:i = 0.5                               // offset
  beatfb:i = 1.01 * ifr                        // beginning value of beating frequency
  beatff:i = 0.99 * ifr                        // final value of beating frequency
  nobeat:i = 0.8                               // proportion of non-beating oscillator
  beat:i = 0.2                                 // proportion of non-beating oscillator
  env:k = oscil1i(0, 1, p3, p8)                // envelope (distortion index)
  freq2:k = line:k(beatfb, p3, beatff)         // frequency change
  in1:a = oscili:a(offset, ifr, p6)            // first oscillator
  wsh1:a = tablei:a(env * in1, p7, 1, offset)  // waveshaping of first oscillator
  in2:a = oscili:a(offset, freq2, p6)          // second oscillator
  wsh2:a = tablei:a(env * in2, p7, 1, offset)  // waveshaping of second oscillator
  aout:a = env * p4 * (nobeat * wsh1 + beat * wsh2) // mix
  outall aout                                  // output
endin
</CsInstruments>
<CsScore>
// TSCST12.SCO  FANFARRE
// (c) Rajmil Fischman, 1997
// OSCILLATOR FUNCTION
// WAVESHAPER
// DISTORTION INDEX (ENVELOPE)

//              p3     p4    p5    p6   p7   p8
// Instr start  dur    amp    pitch osc  wsh  index
// FUNC FUNC FUNC
// FIRST PHRASE
// Instrument 1
i 13 0     0.825 .153 8.00 1 2 3
i 13 +     0.125 >    8.05 . . .
i 13 1     .     .198 8.10 . . .
i 13 1.125 3.5   .168 8.05 . . 4
// Instrument 2
i 13 0     0.825 .153 7.10 1 2 3
i 13 +     0.125 >    7.11 . . .
i 13 1     .     .198 7.11 . . .
i 13 1.125 3.5   .168 7.11 . . 4
s
// SECOND PHRASE
// Instrument 1
i 13 0.5   0.825 .153 8.00 1 2 3
i 13 +     0.125 >    8.05 . . .
i 13 1.5   .     >    8.10 . . .
i 13 1.625 4     .29  9.01 . . 4
// Instrument 2
i 13 0.5   0.825 .153 7.10 1 2 3
i 13 +     0.125 >    8.02 . . .
i 13 1.5   .     >    8.01 . . .
i 13 1.625 2     .29  8.03 . . 3
i 13 +     .     .214 8.02 . . 4
s
// THIRD PHRASE
// Instrument 1
i 13 0.5   0.125 .302 8.05 1 2 3
i 13 0.677 .     >    8.10 . . .
i 13 0.84  1.3   .32  9.01 . . .
// Instrument 2
i 13 0.5   0.125 .302 8.03 1 2 3
i 13 0.677 .     >    8.07 . . .
i 13 0.84  1.3   .32  8.05 . . .
s
// FOURTH PHRASE
// Instrument 1
i 13 0.1   0.1  .336 8.05 1 2 3
i 13 0.225 .    >    8.07 . . .
i 13 0.35  2.43 .397 9.01 . . 4
// Instrument 2
i 13 0.1   0.1  .397 8.04 1 2 3
i 13 0.225 .    >    8.02 . . .
i 13 0.35  2.43 .397 8.04 . . 4
s
// FIFTH PHRASE
// Instrument 1
i 13 0.12  0.12 .397 9.07 1 2 3
i 13 0.286 .    .397 9.02 . . .
i 13 0.452 .    .397 8.11 . . .
i 13 0.619 3.35 .397 8.03 . . 4
// Instrument 2
i 13 0.12  0.12 .427 7.05 1 2 3
i 13 0.286 .    .397 7.10 . . .
i 13 0.452 .    .397 8.01 . . .
i 13 0.619 1.5  .397 8.02 . . 3
i 13 +     1.85 .351 8.01 . . 4
s
// SIXTH PHRASE
// Instrument 1
i 13 0     0.85 .153 8.03 1 2 3
i 13 0.92  0.1  >    .    . . .
i 13 1.045 5.5  .183 8.08 . . 4
// Instrument 2
i 13 0     0.85 .153 8.00 1 2 3
i 13 0.92  0.1  >    7.11 . . .
i 13 1.045 5.5  .183 7.09 . . 4
e
</CsScore>
</CsoundSynthesizer>
