<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-random-chorus-modern.csd: Chorus from Shy to Seasick
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// Esempio Cap.12.6_chorus

instr 1

  a1:a = diskin2:a("guitar.wav", 1, 0, 1)

  depth:i = p4
  rate:i = p5

  k1:k = randomi:k(0.01, depth, rate)
  del1:a = vdelay(a1, k1, 1000)

  k2:k = randomi:k(0.01, depth * 0.1, rate * 0.1)
  del2:a = vdelay(a1, k2, 1000)

  k3:k = randomi:k(0.01, depth * 0.2, rate * 0.2)
  del3:a = vdelay(a1, k3, 1000)

  k4:k = randomi:k(0.01, depth * 0.3, rate * 0.3)
  del4:a = vdelay(a1, k4, 1000)

  k5:k = randomi:k(0.01, depth * 0.4, rate * 0.4)
  del5:a = vdelay(a1, k5, 1000)

  k6:k = randomi:k(0.01, depth * 0.5, rate * 0.5)
  del6:a = vdelay(a1, k6, 1000)

  k7:k = randomi:k(0.01, depth * 0.6, rate * 0.6)
  del7:a = vdelay(a1, k7, 1000)

  k8:k = randomi:k(0.01, depth * 0.7, rate * 0.7)
  del8:a = vdelay(a1, k8, 1000)

  env:a = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)

  outs (((del1 + del2 + del3 + del4) * env) * 0.3) * 0.78, (((del5 + del6 + del7 + del8) * env) * 0.3) * 0.78

endin
</CsInstruments>
<CsScore>
i 1 0 4 .1 .3
s
i 1 0 4 1 2
s
i 1 0 4 4 4
s
i 1 0 4 5 16
s
i 1 0 4 18 18
s
</CsScore>
</CsoundSynthesizer>
