<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst5-modern.csd: Noise and Pulses
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// TSCST5.ORC   Use of RAND and BUZZ
// (c) Rajmil Fischman, 1997

instr 5                            // uses rand to generate white noise
  // ; parameter list
  // p4  : amplitude
  // p5  : not used
  // p6  : attack
  // p7  : decay
  env:k = linen:k(p4, p6, p3, p7)  // envelope
  aout:a = rand:a(env)             // noise source
  outall aout                      // output
endin

instr 6                            // uses buzz to generate a train of pulses
  // ;parameter list
  // p4  : amplitude
  // p5  : fundamental
  // p6  : attack
  // p7  : decay
  nh1:i = int(sr / 2 / p5)         // maximum number of harmonics
  env:k = linen:k(p4, p6, p3, p7)  // envelope
  aout:a = buzz(env, p5, nh1, 1)   // oscillator
  outall aout                      // output
endin
</CsInstruments>
<CsScore>
// Tscst5.sco   noise and train of pulses generators
// (c) Rajmil Fischman, 1997
// SINEWAVE
// NOISE with RAND
//             p3   p4    p5     p6     p7
//INSTR START DUR AMP  UNUSED ATTACK DECAY
i 5     0     2   .275 0      .1     .1
s
// TRAIN of PULSES with BUZZ
//             p3   p4    p5     p6     p7
//INSTR START DUR AMP  FREQ ATTACK DECAY
i 6     1.5   2   .916 75   .1     .1
e
</CsScore>
</CsoundSynthesizer>
