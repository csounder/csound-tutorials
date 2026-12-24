<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-noisesweep-modern.csd: Noise Sweep
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // Noise With Filter Sweep.

  leng:i = p3
  levl:i = p4 * 0.488
  vcf1:i = p5
  vcf2:i = p6
  band:i = p7

  k1:k = expseg:k(vcf1, leng, vcf2)
  k2:k = linseg:k(0, 0.01, 1, leng - 0.02, 1, 0.01, 0)
  anoise:a = rand:a(levl)
  a1:a = reson(anoise, k1, band, 2)
  outall a1 * k2

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Vcf1  Vcf2 Bandwidth
i 1 0.00 4.00 0.50 10000 500  25
e
</CsScore>
</CsoundSynthesizer>
