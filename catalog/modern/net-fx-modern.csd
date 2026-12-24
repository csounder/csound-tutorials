<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fx-modern.csd: Cross Chorus
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 0.5, .3333333, .25, .2, .1666666, .1428571, .125, .1111111, .1, .090909, .0833333, .076923, .0714285, .0666666, .0625, .0588235, .0555555, .0526315, .05, .047619, .0454545, .0434782, .0416666)  // SAWTOOTH
Tab3@global:i = ftgen(3, 0, 8192, 20, 2, 1)
Tab6@global:i = ftgen(6, 0, 1024, 7, 0, 10, 1, 1000, 1, 14, 0)  // LINEAR AR ENVELOPE
Tab7@global:i = ftgen(7, 0, 1024, 7, 0, 128, 1, 128, .6, 512, .6, 256, 0)  // LINEAR ADSR ENVELOPE
Tab8@global:i = ftgen(8, 0, 1024, 5, .001, 256, 1, 192, .5, 256, .5, 64, .001)  // EXPONENTIAL ADSR

// cross chorus (works good)

instr 101

  dur:i = p3
  amp:i = p4
  frq:i = p5
  fun:i = p6
  att:i = P7
  rel:i = p8

  env:k = oscil:k(p4, 1 / p3, 6)
  kup:k = line:k(1 * 0.99, dur, 1 * 1.01)
  down:k = line:k(1 * 1.01, dur, 1 * 0.99)
  sig3:a = oscil:a(env, frq * kup, fun)   // detuned from flat to sharp
  sig2:a = oscil:a(env, frq * down, fun)  // detuned from sharp to flat
  sig1:a = oscil:a(env, frq, fun)         // real note
  mix:a = sig1 + sig2 + sig3

  outall mix
endin

// for some reason it makes the computer crash big time.

instr 102

  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  fun:i = p6
  att:i = p7
  rel:i = p8
  attfun:i = p9
  car:i = p10
  mod:i = p11
  ndex1:i = p12
  ndex2:i = p13
  env:k = oscil:k(p4, 1 / p3, 6)          // envelope
  modswp:k = expon:k(ndex1, dur, ndex2)   // index of mod sweep in foscil opcode
  buzswp:k = expon:k(20, dur, 1)          // mod of number of harmonics in the buzz opcode
  sig3:a = foscil(env, frq, p10, p11, modswp, fun)
  sig2:a = buzz(env, frq * 0.99, buzswp + 1, fun)
  sig1:a = pluck(env, frq * 0.5, frq, 0, 1)

  mix:a = sig1 + sig2 + sig3
  outall mix
endin
</CsInstruments>
<CsScore>
//  p1   p2   p3   p4      p5      p6       p7     p8     p9     p10     p11    p12    p13
i 101 0 5 .305 440 2 .5 2

// I 102   6   10   10000    440     1       .5      2     0.5     1      0.5    0.5     8
</CsScore>
</CsoundSynthesizer>
