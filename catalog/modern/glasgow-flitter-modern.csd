<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-flitter-modern.csd: Flitter
// Susanne Hein. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, 0, .1, .3, .05, .1, 0, 0, .05)

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: susanne hein
// instrument: flitter.orc

instr 1
  k1:k = randh:k(2000, 10)
  clean:a = linseg:a(1, p3 - 0.01, 1, 0.01, 0)
  env:a = linseg:a(0, p8, cpspch(p5) * 15, p3 - (p8 + p9), cpspch(p5) * 15, p9, 0)
  cps:k = cpspch(p4) * k1
  cps = cps - sr * int(cps / sr)  // the same sound, with frequencies below the sampling rate
  raw:a = oscili:a(env, cps, 1)
  rndenv:k = linseg:k(1, 0.4, 0.3, p3 - 0.4, 0.02)
  del1:k = randi:k(0.01, 1.0, p6)
  del1 = (del1 * rndenv) + 0.02
  del2:k = randi:k(0.01, 3.0, p7)
  del2 = (del2 * rndenv) + 0.02
  ddl1:a delayr 1
  tap1:a = deltapi(del1)
  tap2:a = deltapi(del2)
  raw = raw + 0.25 * (tap1 + tap2)
  delayw raw
  sum1:a = (tap1 + tap2 + raw)
  outall ((sum1 * clean) / 3) / 32768
endin

instr 2                           // glissando version
  clean:a = linseg:a(1, p3 - (p8 + p9), 1, 0.01, 0)
  env:a = linseg:a(0, p8, 3000, p3 - (p8 + p9), 3000, p9, 0)
  pch:k = line:k(cpspch(p4), p3, cpspch(p5))
  raw:a = oscili:a(env, pch, 1)
  rndenv:k = linseg:k(1, 0.4, 0.3, p3 - 0.4, 0.02)
  del1:k = randi:k(0.01, 1.0, p6)
  del1 = (del1 * rndenv) + 0.02
  del2:k = randi:k(0.01, 3.0, p7)
  del2 = (del2 * rndenv) + 0.02
  ddl1:a delayr 1
  tap1:a = deltapi(del1)
  tap2:a = deltapi(del2)
  raw = raw + 0.25 * (tap1 + tap2)
  delayw raw
  sum1:a = tap1 + raw
  sum2:a = tap2 + raw
  outall (sum1 * clean) / 32768
endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: SUSANNE HEIN
// SCORE FOR: FLITTER.ORC
i 2 0   0.4 8.04 9.1000 0.2986 0.2385 0.0150 0.0500
i 2 1   0.3 8.09 9.1000 0.2986 0.2385 0.0150 0.0500
i 2 2   0.2 8.12 9.1000 0.2986 0.2385 0.0150 0.0500
i 1 2.5 1   8.04 9.1000 0.2986 0.2385 0.0150 0.0500
i 1 4   0.7 8.09 9.1000 0.2986 0.2385 0.0150 0.0500
i 1 5   5   8.12 9.1000 0.2986 0.2385 0.0150 0.0500
e
</CsScore>
</CsoundSynthesizer>
