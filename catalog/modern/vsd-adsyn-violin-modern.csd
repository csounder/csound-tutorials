<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-adsyn-violin-modern.csd: Virtual Sound: Resynthesize a Pizzicato
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// adsyn5.orc
instr 1
  duror:i = 1.5
  frqor:i = 440                                           // original frequency
  ismod:i = duror / p3
  ksmod:k = linseg:k(1, 0.05, 1, 0.001, ismod, p3 - 0.05, ismod) // generate the ksmod signal
  kamp:i = ampdb(p4 - 78) * 1 / 0dbfs                     // 78 dB is the original amplitude, 1 the full scale of the analysis
  kfrq:i = cpspch(p5) / frqor
  a1:a = adsyn(kamp, kfrq, ksmod, "vlapizz.het")
  outall a1
endin
</CsInstruments>
<CsScore>
// adsyn5.sco
// p1 p2 p3 p4 p5
//  act dur amp pitch
i 1 0   .5  80  8
i 1 +   8   70  8.07

i 1 + 2 78 7.09
i 1 + 3 80 7.02
i 1 + 1 74 8.09
</CsScore>
</CsoundSynthesizer>
