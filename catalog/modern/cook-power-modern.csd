<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-power-modern.csd: To the Power of Something
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // Raises Signal To nth Power.

  pow1:i = p4
  pow2:i = p5

  k1:k = linseg:k(pow1, p3, pow2)
  k2:k = pow:k(32767, k1, 32767)
  a1:a = soundin("marimba.aif")
  a1 = a1 * 32768
  a2:a = a1 / 2 + 16384
  a3:a = pow:a(a2, k1)
  outall ((a3 / k2 - 16384) * 2) / 36409

endin
</CsInstruments>
<CsScore>
//  Strt Leng Pow1 Pow2
i 1 0.00 1.47 5.00 0.20
e
</CsScore>
</CsoundSynthesizer>
