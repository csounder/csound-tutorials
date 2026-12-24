<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst9-modern.csd: Ring Modulation with Richer Waves
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1, .8, .7, .6, .5)

// TSCST9.orc amplitude modulator
// (c) Rajmil Fischman, 1997

instr 10
  // ; parameter list
  // p4 : amplitude
  // p5 : carrier
  // p6 : attack
  // p7 : decay
  // p8 : modulator frequency
  // p9 : carrier function table
  // p10 : modulator table
  env:k = linen:k(p4, p6, p3, p7)  // envelope
  carr:a = oscil:a(1, p5, p9)      // carrier
  mod:a = oscil:a(1, p8, p10)      // modulator
  outm:a = carr * mod              // modulated signal
  outall env * outm                // output
endin
</CsInstruments>
<CsScore>
// TSCST9.SCO
// (c) Rajmil Fischman, 1997
// CARRIER WAVEFORM
// MODULATOR WAVEFORM
//             p3  p4     p5   p6   p7    p8     p9     p10
// Instr start dur amp    carr att  dec   mod    carr   mod
//                                        freq   func   func
i 10 0 2 .458 300 .3 .3 300    1 2
i 10 3 2 .    300 .  .  297.03 . .
i 10 6 2 .    300 .  .  212.13 . .
e
</CsScore>
</CsoundSynthesizer>
