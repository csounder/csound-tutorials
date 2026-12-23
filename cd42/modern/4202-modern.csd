<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4202-modern.csd: Dynamic Granulation
// Derek Pierce. From The Csound Book, CD-ROM chapter 42. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cage@global:i = ftgen(1, 0, 524288, 1, "cage.wav", 0, 0, 1)  // THE VOICE OF JOHN CAGE

instr 2                                                   // dynamic granulation
  k1:k = linseg:k(0, 1, 1, p3 - 4, 1, 3, 0)
  k2:k = expseg:k(0.2, p3 / 8 * 2, 0.2, p3 / 8 * 6, 0.002) // the gap gets shorter
  k3:k = expseg:k(0.3, p3 / 2, 0.03, p3 / 2, 0.002)       // the grains get shorter
  a1:a = granule(p4 * k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, k2, p15, k3, p17, p18, p19, p20, p21, p22, p23, p24)
  a2:a = granule(p4 * k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, k2, p15, k3, p17, p18, p19, p20 + 0.07, p21, p22, p23, p24)
  outch 1, a1, 2, a2
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp    voices  ratio  mode  thr  func  shift  skip  skipR  len  gap   gapR  size  sizeR  att  dec  seed  p1  p2    p3   p4
i 2    0     30   0.305  40      0.5    0     0    1     4      0     0.05   3    0.01  50    0.02  50     30   30   0.45  1   1.42  .29  2
</CsScore>
</CsoundSynthesizer>
