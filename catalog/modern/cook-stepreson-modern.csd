<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-stepreson-modern.csd: Sample-and-Hold Filter
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1              // S&H with 'Reson' Filter

  levl:i = p4 / 200  // Output level
  freq:i = p5        // Base frequency
  dpth:i = p6 / 2    // S&H depth
  rate:i = p7        // S&H rate
  iseed:i = p8       // Seed

  k1:k = randh:k(dpth, rate, iseed)
  k1 = k1 + dpth
  a1:a = soundin("dl_break3.aif")
  a2:a = reson(a1, freq + k1, (freq + k1) / 16)
  outall a2 * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Freq Depth Rate  Seed
i 1 0.00 1.47 1.00 500  1000  10.85 0.50
e
</CsScore>
</CsoundSynthesizer>
