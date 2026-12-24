<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-dobsonbformat-modern.csd: Around and Above You
// Richard Dobson. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .7, .7, .7, .7, .7, .7, .7, .7, .7, .4, .4, .4, .4, .3, .3, .3, .3, .2, .2, .2, .2)

// Richard Dobson - bformat.orc

instr 1
  one:k = line:k(p6, p3, p7)
  two:k = line:k(p8, p3, p7)
  env:k = linen:k(p5, 0.008, p3, 0.02)
  a5:a = oscili:a(env, cpspch(p4), 1)

  kca:k = cos(one)
  ksa:k = sin(one)
  kcb:k = cos(two)
  ksb:k = sin(two)
  ax:a = a5 * kca * kcb
  ay:a = a5 * ksa * kcb
  az:a = a5 * ksb
  aw:a = a5 * 0.707
  outs ax + ay, az + aw

endin
</CsInstruments>
<CsScore>
// bformat.sco
// p4 = pitch
// p6 = start angle from centre front
// p7 = end angle
// p8 = start angle from horizontal
// p9 = end angle

//p1 p2  p3   p4   p5   p6     p7     p8 p9
i 1  0.0 10.0 5.07 .458 0      6.2832 0  0
i 1  +   5.0  .    .    .      .      .  .
i 1  +   0.16 .    .    0      0      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    >      >      .  .
i 1  +   .    .    .    6.2832 6.2832 .  .
e
</CsScore>
</CsoundSynthesizer>
