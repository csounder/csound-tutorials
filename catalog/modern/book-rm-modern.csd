<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-rm-modern.csd: Ring Modulation
// Eduardo Reck Miranda. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// rm.orc
instr 1
  // p4      =         modulator amplitude (am)
  // p5      =         modulator frequency (fm)
  // p6      =         carrier frequency (fc)

  env:k = linen:k(p4, 0.1, p3, 0.05)
  mod:a = oscili:a(env, p5, 1)
  car:a = oscili:a(mod, p6, 1)
  outs car, car
endin
</CsInstruments>
<CsScore>
// rm.sco
// pfields:
// p4 = modulator amplitude (am)
// p5 = modulator frequency (fm)
//  p6 =   carrier frequency (fc)
i 1 0  1.9 .854    32.7      392.0
i 1 2  1.9 .854    82.4      392.0
i 1 4  1.9 .854    97.9      392.0
i 1 6  1.9 .854    277.1     392.0
i 1 8  2.0 .854    24.5      392.0
e
</CsScore>
</CsoundSynthesizer>
