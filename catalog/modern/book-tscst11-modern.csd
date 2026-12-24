<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst11-modern.csd: Waveshaper, Three Tables
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 8192, 1)
Tab3@global:i = ftgen(3, 0, 8192, 9, 0.5, 1, 270)
Tab4@global:i = ftgen(4, 0, 8192, 7, -1, 2048, -1, 0, 0.3, 2048, 0, 0, -0.5, 2048, 0, 0, 0.8, 2048, 0.8)

// TSCST11.orc  waveshaper
// (c) Rajmil Fischman, 1997

instr 12                                // basic waveshaping instrument
  // ;parameter list
  // p4 : amplitude
  // p5 : frequency
  // p6 : attack
  // p7 : decay
  // p8 : oscillator function
  // p9 : waveshaping function
  offset:i = ftlen(p9) / 2 - 1          // offset
  env:k = linen:k(p4, p6, p3, p7)       // envelope
  ain:a = oscil:a(offset, p5, p8)       // input
  wsh:a = tablei:a(ain, p9, 0, offset)  // waveshaping value
  outall env * wsh                      // output
endin
</CsInstruments>
<CsScore>
// TSCST11.SCO
// (c) Rajmil Fischman, 1997
// INPUT OSCILLATOR: SINWAVE
// WAVESHAPING FUNCTIONS
// NO DISTORTION (LINEAR)
// Close to linear function (second half of cosine)
// Heavier distortion (discontinuous function)
//             p3   p4    p5   p6     p7    p8   p9
// Instr start dur  amp   freq attack decay osc  wsh
// FUNC FUNC
i 12 0   1 .61 440 .1 .1 1 2
i 12 1.5 1 .   .   .1 .1 1 3
i 12 3   1 .   .   .1 .1 1 4
e
</CsScore>
</CsoundSynthesizer>
