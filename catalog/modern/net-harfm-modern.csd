<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-harfm-modern.csd: Five FM Pairs
// Harris. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2049, 5, .01, 2048, 1)
Tab20@global:i = ftgen(20, 0, 8192, 10, 1)

instr 1

  // envelope                                                        ;p6:att,p7:dec,
  k1:k = envlpx:k(p5, p6, p3, p7, 1, 0.8, 0.001)          // p5: amplitude
  // segment controlling index move
  // k2           expseg    p8, p6, p9, p3 - (p6 + p7), p9, p7, p8
  // p8: 1st index, p9: 2nd index
  k2:k = envlpx:k(p9, p6, p3, p7, 1, 0.8, 0.01)
  // sound
  a1:a = foscil(k1, cpsoct(p4), p10, 1, k2, p11)          // audio func :p11
  a2:a = foscil(k1, cpsoct(1.001 * p4), p10, 1, k2, p11)  // c:m ratio: p10
  a3:a = foscil(k1, cpsoct(1.003 * p4), p10, 1, k2, p11)
  a4:a = foscil(k1, cpsoct(0.999 * p4), p10, 1, k2, p11)
  a5:a = foscil(k1, cpsoct(0.997 * p4), p10, 1, k2, p11)

  a1 = (0.2 * a1) + (0.2 * a2) + (0.2 * a3) + (0.2 * a4) + (0.2 * a5)

  a2 = delay(a1, 0.01)
  a3 = delay((a1 + (0.4 * a2)), 0.023)
  a1 = a1 + a2 + a3
  // a4           comb      a1, .1, .02
  // a1           =         (a1 * .6) + (a4 * .4)
  // a1           =         a1 + a2

  outs a1 * 0.5, a1 * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0.000 6.500 6.08 .61 1.200 2.800 0.100 5.000 2.700 20
</CsScore>
</CsoundSynthesizer>
