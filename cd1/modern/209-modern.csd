<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 209-modern.csd: The Bohlen-Pierce Scale
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 209
  tritave:i = int(p5)                       // the tritave number
  stepno:i = 100 * frac(p5)                 // the step number (00 to 12)
  fact:i = pow:i(3, tritave + stepno / 13)  // multiplication factor
  freq:i = fact * cpspch(1.00)              // 1.00 (C1) is the base pitch
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  sig:a = vco2(p4 * env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin
</CsInstruments>
<CsScore>
// THIRTEEN EQUAL STEPS IN A 3/1
//ins  strt  dur    amp  pch
i 209  0     0.375  .4   4.00
i 209  0.25  0.375  .4   4.01
i 209  0.5   0.375  .4   4.02
i 209  0.75  0.375  .4   4.03
i 209  1     0.375  .4   4.04
i 209  1.25  0.375  .4   4.05
i 209  1.5   0.375  .4   4.06
i 209  1.75  0.375  .4   4.07
i 209  2     0.375  .4   4.08
i 209  2.25  0.375  .4   4.09
i 209  2.5   0.375  .4   4.10
i 209  2.75  0.375  .4   4.11
i 209  3     0.375  .4   4.12
i 209  3.25  0.375  .4   5.00

// A CHORD CLOSE TO 3:5:7
//ins  strt  dur    amp  pch
i 209  4     3      .2   4.00
i 209  4     3      .2   4.06
i 209  4     3      .2   4.10
</CsScore>
</CsoundSynthesizer>
