<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst13-modern.csd: FM: The Index
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// TSCST13.orc    FM synthesis instrument using foscil
// (c) Rajmil Fischman, 1997

instr 14
  // ; parameter list
  // p4 : amplitude
  // p5 : frequency
  // p6 : carrier/frequency
  // p7 : modulator/frequency
  // p8 : index
  // p9 : oscillator function (usually a sine wave)
  env:k = linen:k(p4, 0.1, p3, 0.1)          // envelope (attack = decay = .1 sec)
  aout:a = foscili(env, p5, p6, p7, p8, p9)  // FM oscillator
  outall aout                                // output
endin
</CsInstruments>
<CsScore>
// Tscst13.sco   modulation with various index values
// CARRIER=150 HZ, MODULATOR=212 HZ
// (c) Rajmil Fischman, 1997

// OSCILLATOR FUNCTION: SINEWAVE
//            p3  p4    p5   p6   p7   p8    p9
//INST START DUR AMP  FREQ CARR MOD  INDEX FUNC
i 14   0     2   .458 150  1    2.12 0     1  // I=0
i 14   3     .   .    .    .    .    1     .  // I=1
i 14   6     .   .    .    .    .    2     .  // I=2
i 14   9     .   .    .    .    .    3     .  // I=3
i 14   12    .   .    .    .    .    4     .  // I=4
e
</CsScore>
</CsoundSynthesizer>
