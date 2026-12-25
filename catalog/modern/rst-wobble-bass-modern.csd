<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-wobble-bass-modern.csd: Wobble Bass
// Thorin Kerr. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

g_cubicb@global:i = ftgen(0, 0, 512, 8, 0, 128, 1, 128, 0, 256, 0)
g_cosine@global:i = ftgen(0, 0, 16384, 11, 1, 1)

instr 1

  wobbler:k = oscil3(0.5, p6) + 0.5

  res1:a = gbuzz(p4, cpspch(p5) + jspline:k(1.7, 0.2, 7.7), 8, 1, wobbler, g_cosine)
  res2:a = gbuzz(p4, (cpspch(p5) / 2) + jspline:k(1.5, 2.5, 3), 8, 2, wobbler, g_cosine)

  res3:a = distort(res1, (wobbler + 0.1) * 2.3, g_cubicb)

  res:a = (res1 + (res2 * 2) + res3)

  declick:a = linseg:a(0, 0.002, 1, p3 - 0.005, 1, 0.003, 0)
  res = res * declick

  outs res, res
endin
</CsInstruments>
<CsScore>
i 1 0 1 0.25 6.04 1
e
i 1 1 1 0.25 7.04 6
i 1 2 1 0.25 6.04 1
i 1 3 1 0.25 7.07 3
i 1 4 1 0.25 5.09 1
i 1 5 1 0.25 6.09 2
i 1 6 1 0.25 5.09 3
i 1 7 1 0.25 5.11 6

i 1 8  1 0.25 6.04 2
i 1 9  1 0.25 7.04 6
i 1 10 1 0.25 6.04 1
i 1 11 1 0.25 7.07 3
i 1 12 1 0.25 6.09 1
i 1 13 1 0.25 7.09 2
i 1 14 1 0.25 6.11 3
i 1 15 1 0.25 6.07 6
i 1 16 1 0.25 6.04 1

i 1 17 1 0.25 7.04 6
i 1 18 1 0.25 6.04 1
i 1 19 1 0.25 7.07 3

e
</CsScore>
</CsoundSynthesizer>
