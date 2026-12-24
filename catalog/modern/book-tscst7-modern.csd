<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst7-modern.csd: Sidebands, Alone and Together
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// TSCST7.orc amplitude modulator
// (c) Rajmil Fischman, 1997

instr 8                            // used to play pure sinewaves
  // ; parameter list
  // p4 :amplitude
  // p5 :carrier
  // p6 :attack
  // p7 :decay
  // p8 :function table
  env:k = linen:k(p4, p6, p3, p7)  // envelope
  aout:a = oscili:a(env, p5, p8)   // oscillator
  // ; output
  outall aout
endin

instr 9                            // sidebands only
  // ; parameter list
  // p4 : amplitude
  // p5 : carrier
  // p6 : attack
  // p7 : decay
  // p8 : modulator
  // p9 : function
  env:k = linen:k(p4, p6, p3, p7)  // envelope
  carr:a = oscili:a(1, p5, p9)     // carrier
  mod:a = oscili:a(1, p8, p9)      // modulator
  aout:a = carr * mod              // modulation
  outall env * aout                // output
endin
</CsInstruments>
<CsScore>
// Tscst7.sco  sinewave modulating sinewave
// (c) Rajmil Fischman, 1997
// SINEWAVE

// SECTION 1      CARRIER 400 hz, MODULATOR 10 hz
//             p3  p4     p5    p6     p7    p8
//INSTR START DUR AMP  FREQ ATTACK DECAY FUNC
i 8     0     2   .458 400  .3     .3    1
i 8     3     2   .458 10   .3     .3    1
//             p3  p4     p5    p6     p7    p8   p9
// Instr start dur amp    carr  attack decay mod  mod
//                        freq               freq func
i 9 6 2 .763 400 .3 .3 10 1
s
// SECTION 2      CARRIER 400 hz, MODULATOR 170 hz
//             p3  p4     p5    p6     p7    p8
//INSTR START DUR AMP  FREQ ATTACK DECAY FUNC
i 8     1     2   .458 400  .3     .3    1
i 8     4     2   .458 170  .3     .3    1
//             p3  p4     p5    p6     p7    p8   p9
// Instr start dur amp    carr  attack decay mod  mod
//                        freq               freq func
i 9 7 2 .763 400 .3 .3 170 1
s
// Section 3      carrier 400 hz, modulator 385 hz
//             p3  p4     p5    p6     p7    p8
//INSTR START DUR AMP  FREQ ATTACK DECAY FUNC
i 8     1     2   .458 400  .3     .3    1
i 8     4     2   .458 385  .3     .3    1
//             p3  p4     p5    p6     p7    p8   p9
// Instr start dur amp    carr  attack decay mod  mod
//                        freq               freq func
i 9 7 2 .763 400 .3 .3 385 1
e
</CsScore>
</CsoundSynthesizer>
