<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2605-modern.csd: Additive Bells
// Eduardo Reck Miranda. From The Csound Book, CD-ROM chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE

instr 1  // eleven partials
  // partial 1
  env1:k = expon:k(1, p3, 0.000976)
  a1:a = oscili:a(env1 * p4, p5 * 0.56, 1)
  // partial 2
  env2:k = expon:k(0.67, p3 * 0.9, 0.000976)
  a2:a = oscili:a(env2 * p4, p5 * 0.56 + 1, 1)
  // partial 3
  env3:k = expon:k(1, p3 * 0.65, 0.000976)
  a3:a = oscili:a(env3 * p4, p5 * 0.92, 1)
  // partial 4
  env4:k = expon:k(1.8, p3 * 0.55, 0.000976)
  a4:a = oscili:a(env4 * p4, p5 * 0.92 + 1.7, 1)
  // partial 5
  env5:k = expon:k(2.67, p3 * 0.325, 0.000976)
  a5:a = oscili:a(env5 * p4, p5 * 1.19, 1)
  // partial 6
  env6:k = expon:k(1.67, p3 * 0.35, 0.000976)
  a6:a = oscili:a(env6 * p4, p5 * 1.7, 1)
  // partial 7
  env7:k = expon:k(1.46, p3 * 0.25, 0.000976)
  a7:a = oscili:a(env7 * p4, p5 * 2, 1)
  // partial 8
  env8:k = expon:k(1.33, p3 * 0.2, 0.000976)
  a8:a = oscili:a(env8 * p4, p5 * 2.74, 1)
  // partial 9
  env9:k = expon:k(1.33, p3 * 0.15, 0.000976)
  a9:a = oscili:a(env9 * p4, p5 * 3, 1)
  // partial 10
  env10:k = expon:k(1, p3 * 0.1, 0.000976)
  a10:a = oscili:a(env10 * p4, p5 * 3.76, 1)
  // partial 11
  env11:k = expon:k(1.33, p3 * 0.075, 0.000976)
  a11:a = oscili:a(env11 * p4, p5 * 4.07, 1)
  sig:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11) / 11
  outall sig
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp    freq
i 1    0     3    0.488  440
i 1    3     3    0.732  697.45
i 1    6     3    0.977  567.43
</CsScore>
</CsoundSynthesizer>
