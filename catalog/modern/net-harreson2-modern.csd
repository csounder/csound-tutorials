<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-harreson2-modern.csd: A Recording through Two Resonators
// Harris. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 5, .01, 1024, 1)
Tab2@global:i = ftgen(2, 0, 1025, 5, .01, 512, 1, 512, .01)

instr 1
  k1:k = envlpx:k(p5, p6, p3, p7, 1, 0.8, 0.01)
  k1 = k1 * p5
  sig:a = soundin("speech1.aiff", p8)
  sig = k1 * sig
  sig2:a = reson(sig, p9, p10, 1)
  sig3:a = reson(sig, p11, p12, 1)
  outall sig2 + sig3
endin
</CsInstruments>
<CsScore>
i 1 0.000 3.000 5 1.000 0.010 2 0 50 1500 2 2092.990
</CsScore>
</CsoundSynthesizer>
