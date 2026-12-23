<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2306-modern.csd: Just Intonation with a Movable Reference
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gref@global:i = 440

instr 1                          // number this instrument 1 so it gets called first
  gref = p4
endin

instr 2306
  oct:i = pow:i(2, p7 - 8)       // get octave factor
  freq:i = gref * oct * p5 / p6  // frequency = 1/1 reference * octave * numerator / denominator
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  sig:a = vco2(p4 * env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  ref
i 1    0     .1   440

// FROM HIGHWAY 70, WITH ONE PITCH REFERENCE
//ins   strt   dur    amp  num  den  octave
i 2306  0      0.125  .2   7    4    10
i 2306  0      0.5    .2   1    1    6
i 2306  0      0.5    .2   1    1    7
i 2306  0      2.5    .12  1    1    5
i 2306  0      2.5    .12  1    1    6
i 2306  0.125  0.125  .2   11   8    10
i 2306  0.25   0.125  .2   1    1    9
i 2306  0.375  0.125  .2   7    4    10
i 2306  0.5    0.125  .2   3    2    10
i 2306  0.5    0.5    .2   3    2    7
i 2306  0.5    0.5    .2   7    6    8

// DYNAMIC JUST INTONATION
//ins   strt   dur    amp  num  den  octave
i 2306  3.5    0.5    .2   3    2    7
i 2306  3.5    0.5    .2   7    6    8
i 2306  4      0.5    .2   7    4    7
i 2306  4      0.5    .2   4    3    8

// THE NEW 1/1 IS 440*7/8
//ins  strt  dur  ref
i 1    4.5   .1   385
//ins   strt   dur    amp  num  den  octave
i 2306  4.5    0.5    .2   3    2    7
i 2306  4.5    0.5    .2   7    6    7
i 2306  4.5    3      .2   7    6    8
i 2306  4.5    3      .2   7    6    9
i 2306  4.5    6      .2   1    1    5
i 2306  4.5    6      .2   1    1    6
</CsScore>
</CsoundSynthesizer>
