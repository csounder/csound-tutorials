<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-arnotsubtract-modern.csd: Simple Subtractive Instrument
// John M. Arnott II. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1)
Tab3@global:i = ftgen(3, 0, 512, 5, 1, 512, .000001)

// john m. arnott II
// subtractive synthesis
// simple subtractive instrument

instr 1, 2, 3, 4

  mincf:i = 26.6
  bwmin:i = 0.05
  bwrange:i = 0.45
  ratio:i = 2.828

  gate:k = linen:k(p4, p6, p3, p7)
  aw1:a = buzz(gate, p5, 5, 2)
  lin:k = linseg:k(bwmin, 1 / p3, bwrange + bwmin, 1, bwrange + bwmin)
  ksum:k = bwmin + lin

  kcf:k = p5
  kbw:k = kcf * ksum

  aw2:a = reson(aw1, kcf, kbw, 1)

  left:a = sqrt(p8) * aw2
  right:a = sqrt(p9) * aw2
  outs left, right
endin
</CsInstruments>
<CsScore>
//  start dur amp  pitch rise decay leftfac rightfac
i 1 0     6   1.42 131   1    1     1       0
i 1 1     4   1.42 196   1    1     0       1
i 1 2     3   1.42 165   1    1     .5      .5
i 1 3     3   1.42 262   1    1     0       1
e
</CsScore>
</CsoundSynthesizer>
