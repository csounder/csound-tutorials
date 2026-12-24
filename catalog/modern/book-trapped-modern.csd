<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-trapped-modern.csd: Trapped in Convert
// Richard Boulanger. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 10, 10, 8, 0, 6, 0, 4, 0, 1)
Tab3@global:i = ftgen(3, 0, 512, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1)
Tab4@global:i = ftgen(4, 0, 2048, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1)
Tab5@global:i = ftgen(5, 0, 2048, 10, 5, 3, 2, 1, 0)
Tab6@global:i = ftgen(6, 0, 2048, 10, 8, 10, 7, 4, 3, 1)
Tab7@global:i = ftgen(7, 0, 2048, 10, 7, 9, 11, 4, 2, 0, 1, 1)
Tab8@global:i = ftgen(8, 0, 2048, 10, 0, 0, 0, 0, 7, 0, 0, 0, 0, 2, 0, 0, 0, 1, 1)
Tab9@global:i = ftgen(9, 0, 2048, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
Tab10@global:i = ftgen(10, 0, 2048, 10, 10, 0, 9, 0, 8, 0, 7, 0, 6, 0, 5)
Tab11@global:i = ftgen(11, 0, 2048, 10, 10, 10, 9, 0, 0, 0, 3, 2, 0, 0, 1)
Tab12@global:i = ftgen(12, 0, 2048, 10, 10, 0, 0, 0, 5, 0, 0, 0, 0, 0, 3)
Tab13@global:i = ftgen(13, 0, 2048, 10, 10, 0, 0, 0, 0, 3, 1)
Tab14@global:i = ftgen(14, 0, 512, 9, 1, 3, 0, 3, 1, 0, 9, .333, 180)
Tab15@global:i = ftgen(15, 0, 8192, 9, 1, 1, 90)
Tab16@global:i = ftgen(16, 0, 2048, 9, 1, 3, 0, 3, 1, 0, 6, 1, 0)
Tab17@global:i = ftgen(17, 0, 9, 5, .1, 8, 1)
Tab18@global:i = ftgen(18, 0, 17, 5, .1, 10, 1, 6, .4)
Tab19@global:i = ftgen(19, 0, 16, 2, 1, 7, 10, 7, 6, 5, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1)
Tab20@global:i = ftgen(20, 0, 16, -2, 0, 30, 40, 45, 50, 40, 30, 20, 10, 5, 4, 3, 2, 1, 0, 0, 0)
Tab21@global:i = ftgen(21, 0, 16, -2, 0, 20, 15, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0)
Tab22@global:i = ftgen(22, 0, 9, -2, .001, .004, .007, .003, .002, .005, .009, .006)

// trapped in convert
// Richard Boulanger
// orchestra
// written July 1979 in music11
// M.I.T. Experimental Music Studio
// revised June 1986 in Csound
// M.I.T. Media Lab
// revised July 1996 in SHARCsound
// Analog Devices Inc.
// header
// initialization
grvb@global:a init 0
gdel@global:a init 0
// instruments
// ivory
instr 1                                     // p6 = amp
  freq:i = cpspch(p5)                       // p7 = vib rate
  // p8 = glis. del time (default < 1)
  glis:a = expseg:a(1, p8, 1, p3 - p8, p9)  // p9 = freq drop factor

  k1:k = line:k(0, p3, 5)
  k2:k = oscil:k(k1, p7, 1)
  k3:k = linseg:k(0, p3 * 0.7, p6, p3 * 0.3, 0)
  a1:a = oscil:a(k3, (freq + k2) * glis, 1)

  k4:k = linseg:k(0, p3 * 0.6, 6, p3 * 0.4, 0)
  k5:k = oscil:k(k4, p7 * 0.9, 1, 1.4)
  k6:k = linseg:k(0, p3 * 0.9, p6, p3 * 0.1, 0)
  a3:a = oscil:a(k6, ((freq + 0.009) + k5) * glis, 9, 0.2)

  k7:k = linseg:k(9, p3 * 0.7, 1, p3 * 0.3, 1)
  k8:k = oscil:k(k7, p7 * 1.2, 1, 0.7)
  k9:k = linen:k(p6, p3 * 0.5, p3, p3 * 0.333)
  a5:a = oscil:a(k9, ((freq + 0.007) + k8) * glis, 10, 0.3)

  k10:k = expseg:k(1, p3 * 0.99, 3.1, p3 * 0.01, 3.1)
  k11:k = oscil:k(k10, p7 * 0.97, 1, 0.6)
  k12:k = expseg:k(0.001, p3 * 0.8, p6, p3 * 0.2, 0.001)
  a7:a = oscil:a(k12, ((freq + 0.005) + k11) * glis, 11, 0.5)

  k13:k = expseg:k(1, p3 * 0.4, 3, p3 * 0.6, 0.02)
  k14:k = oscil:k(k13, p7 * 0.99, 1, 0.4)
  k15:k = expseg:k(0.001, p3 * 0.5, p6, p3 * 0.1, p6 * 0.6, p3 * 0.2, p6 * 0.97, p3 * 0.2, 0.001)
  a9:a = oscil:a(k15, ((freq + 0.003) + k14) * glis, 12, 0.8)

  k16:k = expseg:k(4, p3 * 0.91, 1, p3 * 0.09, 1)
  k17:k = oscil:k(k16, p7 * 1.4, 1, 0.2)
  k18:k = expseg:k(0.001, p3 * 0.6, p6, p3 * 0.2, p6 * 0.8, p3 * 0.1, p6 * 0.98, p3 * 0.1, 0.001)
  a11:a = oscil:a(k18, ((freq + 0.001) + k17) * glis, 13, 1.3)

  outs (a1 + a3 + a5) / 32768, (a7 + a9 + a11) / 32768
endin

// blue
instr 2                                     // p6 = amp
  freq:i = cpspch(p5)                       // p7 = reverb send factor
  // p8 = LFO freq
  k1:k = randi:k(1, 30)                     // p9 = number of harmonic
  k2:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0) // p10 = sweep rate
  k3:k = linseg:k(0.005, p3 * 0.71, 0.015, p3 * 0.29, 0.01)
  k4:k = oscil:k(k2, p8, 1, 0.2)
  k5:k = k4 + 2

  sweep:k = linseg:k(p9, p3 * p10, 1, p3 * (p3 - (p3 * p10)), 1)

  env:k = expseg:k(0.001, p3 * 0.01, p6, p3 * 0.99, 0.001)
  sig:a = gbuzz(env, freq + k3, k5, sweep, k1, 15)

  outs sig / 32768, sig / 32768
  grvb = grvb + (sig * p7)
endin

// violet
instr 3                                     // p6 = amp
  freq:i = cpspch(p5)                       // p7 = reverb send factor
  // p8 = rand freq
  k3:k = expseg:k(1, p3 * 0.5, 30, p3 * 0.5, 2)
  k4:k = expseg:k(10, p3 * 0.7, p8, p3 * 0.3, 6)
  k8:k = linen:k(p6, p3 * 0.333, p3, p3 * 0.333)
  k13:k = line:k(0, p3, -1)

  k14:k = randh:k(k3, k4, 0.5)
  a1:a = oscil:a(k8, freq + (p5 * 0.05) + k14 + k13, 1, 0.1)

  k1:k = expseg:k(1, p3 * 0.8, 6, p3 * 0.2, 1)
  k6:k = linseg:k(0.4, p3 * 0.9, p8 * 0.96, p3 * 0.1, 0)
  k7:k = linseg:k(8, p3 * 0.2, 10, p3 * 0.76, 2)

  env2:k = expseg:k(0.001, p3 * 0.4, p6 * 0.99, p3 * 0.6, 0.0001)
  k15:k = randh:k(k6, k7)
  a2:a = buzz(env2, freq + (p5 * 0.009) + k15 + k13, k1, 1, 0.2)

  env1:k = linen:k(p6, p3 * 0.25, p3, p3 * 0.4)
  k16:k = randh:k(k4 * 1.4, k7 * 2.1, 0.2)
  a3:a = oscil:a(env1, freq + (p5 * 0.1) + k16 + k13, 16, 0.3)

  mix:a = a1 + a2 + a3
  outs (a1 + a3) / 32768, (a2 + a3) / 32768
  grvb = grvb + (mix * p7)
endin

// black
instr 4                                     // p6 = amp
  freq:i = cpspch(p5)                       // p7 = filtersweep strtfreq
  // p8 = filtersweep endfreq
  k1:k = expon:k(p7, p3, p8)                // p9 = bandwidth
  anoise:a = rand:a(8000)                   // p10 = reverb send factor
  a1:a = reson(anoise, k1, k1 / p9, 1)
  k2:k = oscil:k(0.6, 11.3, 1, 0.1)
  k3:k = expseg:k(0.001, p3 * 0.001, p6, p3 * 0.999, 0.001)
  a2:a = oscil:a(k3, freq + k2, 15)

  outs ((a1 * 0.8) + a2) / 32768, ((a1 * 0.6) + (a2 * 0.7)) / 32768
  grvb = grvb + (a2 * p10)
endin

// green
instr 5                                     // p6 = amp
  freq:i = cpspch(p5)                       // p7 = reverb send factor
  // p8 = pan direction
  k1:k = line:k(p9, p3, 1)                  // ... (1.0 = L -> R, 0.1 = R -> L)
  k2:k = line:k(1, p3, p10)                 // p9 = carrier freq
  k4:k = expon:k(2, p3, p12)                // p10 = modulator freq
  k5:k = linseg:k(0, p3 * 0.8, 8, p3 * 0.2, 8) // p11 = modulation index
  k7:k = randh:k(p11, k4)                   // p12 = rand freq
  k6:k = oscil:k(k4, k5, 1, 0.3)

  env1:k = linen:k(p6, 0.03, p3, 0.2)
  a1:a = foscil(env1, freq + k6, k1, k2, k7, 1)

  env2:k = linen:k(p6, 0.1, p3, 0.1)
  a2:a = oscil:a(env2, freq * 1.001, 1)

  mix:a = a1 + a2
  kpan:k = linseg:k(int(p8), p3 * 0.7, frac(p8), p3 * 0.3, int(p8))
  outs (mix * kpan) / 32768, (mix * (1 - kpan)) / 32768
  grvb = grvb + (mix * p7)
endin

// copper
instr 6                                     // p5 = filtersweep startfreq
  funcl:i = 8                               // p6 = filtersweep endfreq
  // p7 = bandwidth
  k1:k = phasor:k(p4)                       // p8 = reverb send factor
  k2:k = table:k(k1 * funcl, 19)            // p9 = amp
  anoise:a = rand:a(8000)
  k3:k = expon:k(p5, p3, p6)
  a1:a = reson(anoise, k3 * k2, k3 / p7, 1)

  env:k = linen:k(p9, 0.01, p3, 0.05)
  sig:a = a1 * env

  outs sig / 32768, sig / 32768
  grvb = grvb + (sig * p8)
endin

// pewter
instr 7                                     // p4 = amp
  funcl:i = 512                             // p5 = freq
  freq:i = cpspch(p5)                       // p6 = begin phase point
  // p7 = end phase point
  a1:a = oscil:a(1, freq, p10)              // p8 = ctrl osc amp (.1 -> 1)
  k1:k = linseg:k(p6, p3 * 0.5, p7, p3 * 0.5, p6) // p9 = ctrl osc func
  a3:a = oscili:a(p8, freq + k1, p9)        // p10 = main osc func (f2 or f3)
  a4:a = phasor:a(freq)                     // ...(function length must be 512!)
  a5:a = table:a((a4 + a3) * funcl, p10)    // p11 = reverb send factor

  env:k = linen:k(p4, p3 * 0.4, p3, p3 * 0.5)
  sig:a = env * ((a1 + a5) * 0.2)

  outs sig / 32768, sig / 32768
  grvb = grvb + (sig * p11)
endin

// red
instr 8                                     // p4 = amp
  funcl:i = 16                              // p5 = filtersweep startfreq
  // p6 = filtersweep endfreq
  k1:k = expon:k(p5, p3, p6)                // p7 = bandwidth
  k2:k = line:k(p8, p3, p8 * 0.93)          // p8 = CPS OF rand1
  k3:k = phasor:k(k2)                       // p9 = CPS OF rand2
  k4:k = table:k(k3 * funcl, 20)            // p10 = reverb send factor
  anoise:a = rand:a(8000)
  flt1:a = reson(anoise, k1, 20 + (k4 * k1 / p7), 1)

  k5:k = linseg:k(p6 * 0.9, p3 * 0.8, p5 * 1.4, p3 * 0.2, p5 * 1.4)
  k6:k = expon:k(p9 * 0.97, p3, p9)
  k7:k = phasor:k(k6)
  k8:k = tablei:k(k7 * funcl, 21)
  flt2:a = reson(anoise, k5, 30 + (k8 * k5 / p7 * 0.9), 1)

  bal:a = oscil:a(1000, 1000, 1)
  a3:a = balance(flt1, bal)
  a5:a = balance(flt2, bal)

  k11:k = linen:k(p4, 0.15, p3, 0.5)
  a3 = a3 * k11
  a5 = a5 * k11

  k9:k = randh:k(1, k2)
  left:a = ((a3 * k9) * 0.7) + ((a5 * k9) * 0.3)
  k10:k = randh:k(1, k6)
  right:a = ((a3 * k10) * 0.3) + ((a5 * k10) * 0.7)
  outs left / 32768, right / 32768
  grvb = grvb + (a3 * p10)
endin

// sand
instr 9                                     // p4 = delay send factor
  freq:i = cpspch(p5)                       // p5 = freq
  // p6 = amp
  k2:k = randh:k(p8, p9, 0.1)               // p7 = reverb send factor
  k3:k = randh:k(p8 * 0.98, p9 * 0.91, 0.2) // p8 = rand amp
  k4:k = randh:k(p8 * 1.2, p9 * 0.96, 0.3)  // p9 = rand freq
  k5:k = randh:k(p8 * 0.9, p9 * 1.3)

  env:k = linen:k(p6, p3 * 0.1, p3, p3 * 0.8)

  a1:a = oscil:a(env, freq + k2, 1, 0.2)
  a2:a = oscil:a(env * 0.91, (freq + 0.004) + k3, 2, 0.3)
  a3:a = oscil:a(env * 0.85, (freq + 0.006) + k4, 3, 0.5)
  a4:a = oscil:a(env * 0.95, (freq + 0.009) + k5, 4, 0.8)

  mix:a = a1 + a2 + a3 + a4

  outs (a1 + a3) / 32768, (a2 + a4) / 32768
  grvb = grvb + (mix * p7)
  gdel = gdel + (mix * p4)
endin

// taupe
instr 10
  freq:i = cpspch(p5)                       // p5 = freq
  // p6 = amp
  k2:k = randh:k(p8, p9, 0.1)               // p7 = reverb send factor
  k3:k = randh:k(p8 * 0.98, p9 * 0.91, 0.2) // p8 = rand amp
  k4:k = randh:k(p8 * 1.2, p9 * 0.96, 0.3)  // p9 = rand freq
  k5:k = randh:k(p8 * 0.9, p9 * 1.3)

  env:k = linen:k(p6, p3 * 0.1, p3, p3 * 0.8)

  a1:a = oscil:a(env, freq + k2, 1, 0.2)
  a2:a = oscil:a(env * 0.91, (freq + 0.004) + k3, 2, 0.3)
  a3:a = oscil:a(env * 0.85, (freq + 0.006) + k4, 3, 0.5)
  a4:a = oscil:a(env * 0.95, (freq + 0.009) + k5, 4, 0.8)

  mix:a = a1 + a2 + a3 + a4

  outs (a1 + a3) / 32768, (a2 + a4) / 32768
  grvb = grvb + (mix * p7)
endin

// rust
instr 11                                    // p4 = delay send factor
  freq:i = cpspch(p5)                       // p5 = freq
  // p6 = amp
  k1:k = expseg:k(1, p3 * 0.5, 40, p3 * 0.5, 2) // p7 = reverb send factor
  k2:k = expseg:k(10, p3 * 0.72, 35, p3 * 0.28, 6)
  k3:k = linen:k(p6, p3 * 0.333, p3, p3 * 0.333)
  k4:k = randh:k(k1, k2, 0.5)
  a4:a = oscil:a(k3, freq + (p5 * 0.05) + k4, 1, 0.1)

  k5:k = linseg:k(0.4, p3 * 0.9, 26, p3 * 0.1, 0)
  k6:k = linseg:k(8, p3 * 0.24, 20, p3 * 0.76, 2)
  k7:k = linen:k(p6, p3 * 0.5, p3, p3 * 0.46)
  k8:k = randh:k(k5, k6, 0.4)
  a3:a = oscil:a(k7, freq + (p5 * 0.03) + k8, 14, 0.3)

  k9:k = expseg:k(1, p3 * 0.7, 50, p3 * 0.3, 2)
  k10:k = expseg:k(10, p3 * 0.3, 45, p3 * 0.7, 6)
  k11:k = linen:k(p6, p3 * 0.25, p3, p3 * 0.25)
  k12:k = randh:k(k9, k10, 0.5)
  a2:a = oscil:a(k11, freq + (p5 * 0.02) + k12, 1, 0.1)

  k13:k = linseg:k(0.4, p3 * 0.6, 46, p3 * 0.4, 0)
  k14:k = linseg:k(18, p3 * 0.1, 50, p3 * 0.9, 2)
  k15:k = linen:k(p6, p3 * 0.2, p3, p3 * 0.3)
  k16:k = randh:k(k13, k14, 0.8)
  a1:a = oscil:a(k15, freq + (p5 * 0.01) + k16, 14, 0.3)

  mix:a = a1 + a2 + a3 + a4
  outs (a1 + a3) / 32768, (a2 + a4) / 32768
  grvb = grvb + (mix * p7)
  gdel = gdel + (mix * p4)
endin

// teal
instr 12                                    // p6 = amp
  freq:i = octpch(p5)                       // p7 = filtersweep startfreq
  funcl:i = 8                               // p8 = filtersweep peakfreq
  // p9 = bandwdth
  k1:k = linseg:k(0, p3 * 0.8, 9, p3 * 0.2, 1) // p10 = reverb send factor
  k2:k = phasor:k(k1)
  k3:k = table:k(k2 * funcl, 22)
  k4:k = expseg:k(p7, p3 * 0.7, p8, p3 * 0.3, p7 * 0.9)

  anoise:a = rand:a(8000)

  flt:a = reson(anoise, k4, k4 / p9, 1)
  env1:k = expseg:k(0.001, p3 * 0.1, p6, p3 * 0.1, p6 * 0.5, p3 * 0.3, p6 * 0.8, p3 * 0.5, 0.001)
  a3:a = oscil:a(env1, cpsoct(freq + k3) + flt * 0.8, 1)

  outs a3 / 32768, ((a3 * 0.98) + (flt * 0.3)) / 32768
  grvb = grvb + (anoise * p10)
endin

// foam
instr 13                                    // p6 = amp
  freq:i = octpch(p5)                       // p7 = vibrato rate
  // p8 = glis. factor
  k1:k = line:k(0, p3, p8)
  k2:k = oscil:k(k1, p7, 1)
  k3:k = linseg:k(0, p3 * 0.7, p6, p3 * 0.3, 1)
  a1:a = oscil:a(k3, cpsoct(freq + k2), 1)

  k4:k = linseg:k(0, p3 * 0.6, p8 * 0.995, p3 * 0.4, 0)
  k5:k = oscil:k(k4, p7 * 0.9, 1, 0.1)
  k6:k = linseg:k(0, p3 * 0.9, p6, p3 * 0.1, 3)
  a2:a = oscil:a(k6, cpsoct((freq + 0.009) + k5), 4, 0.2)

  k7:k = linseg:k(p8 * 0.985, p3 * 0.7, 0, p3 * 0.3, 0)
  k8:k = oscil:k(k7, p7 * 1.2, 1, 0.7)
  k9:k = linen:k(p6, p3 * 0.5, p3, p3 * 0.333)
  a3:a = oscil:a(k6, cpsoct((freq + 0.007) + k8), 5, 0.5)

  k10:k = expseg:k(1, p3 * 0.8, p6, p3 * 0.2, 4)
  k11:k = oscil:k(k10, p7 * 0.97, 1, 0.6)
  k12:k = expseg:k(0.001, p3 * 0.99, p8 * 0.97, p3 * 0.01, p8 * 0.97)
  a4:a = oscil:a(k12, cpsoct((freq + 0.005) + k11), 6, 0.8)

  k13:k = expseg:k(0.002, p3 * 0.91, p8 * 0.99, p3 * 0.09, p8 * 0.99)
  k14:k = oscil:k(k13, p7 * 0.99, 1, 0.4)
  k15:k = expseg:k(0.001, p3 * 0.5, p6, p3 * 0.1, p6 * 0.6, p3 * 0.2, p6 * 0.97, p3 * 0.2, 0.001)
  a5:a = oscil:a(k15, cpsoct((freq + 0.003) + k14), 7, 0.9)

  k16:k = expseg:k(p8 * 0.98, p3 * 0.81, 0.003, p3 * 0.19, 0.003)
  k17:k = oscil:k(k16, p7 * 1.4, 1, 0.2)
  k18:k = expseg:k(0.001, p3 * 0.6, p6, p3 * 0.2, p6 * 0.8, p3 * 0.1, p6 * 0.98, p3 * 0.1, 0.001)
  a6:a = oscil:a(k18, cpsoct((freq + 0.001) + k17), 8, 0.1)

  outs (a1 + a3 + a5) / 32768, (a2 + a4 + a6) / 32768
endin

// smear
instr 98
  sig:a = delay(gdel, 0.08)
  outs sig / 32768, sig / 32768
  gdel = 0
endin

// swirl
instr 99                                    // p4 = panrate
  k1:k = oscil:k(0.5, p4, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 2.1)
  outs (sig * k2) / 32768, ((sig * k3) * (-1)) / 32768
  grvb = 0
endin
</CsInstruments>
<CsScore>
// TRAPPED IN CONVERT
// Richard Boulanger
// SCORE
// PARAMETERS
// i1: p6=amp,p7=vibrat,p8=glisdeltime (default < 1),p9=frqdrop
// i2: p6=amp,p7=rvbsnd,p8=lfofrq,p9=num of harmonics,p10=sweeprate
// i3: p6=amp,p7=rvbsnd,p8=rndfrq
// i4: p6=amp,p7=fltrswp:strtval,p8=fltrswp:endval,p9=bdwth,p10=rvbsnd
// i5: p6=amp,p7=rvbatn,p8=pan:1.0,p9=carfrq,p10=modfrq,p11=modndx,p12=rndfrq
// i6: p5=swpfrq:strt,p6=swpfrq:end,p7=bndwth,p8=rvbsnd,p9=amp
// i7: p4=amp,p5=frq,p6=strtphse,p7=endphse,p8=ctrlamp(.1-1),p9=ctrlfnc
// p10=audfnc(f2,f3,f14,p11=rvbsnd
// i8: p4=amp,p5=swpstrt,p6=swpend,p7=bndwt,p8=rnd1:cps,p9=rnd2:cps,p10=rvbsnd
// i9: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
// i10: p4=0,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
// i11: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd
// i12: p6=amp,p7=swpstrt,p8=swppeak,p9=bndwth,p10=rvbsnd
// i13: p6=amp,p7=vibrat,p8=dropfrq
// i98: p2=strt,p3=dur
// i99: p4=pancps
// FUNCTIONS
// SECTION I: 78 SECONDS
i 1  0.0   24.12 0    11.057 200  0.001 17.8 0.99
i 1  1.0   21.76 0    11.049 240  0.001 10.2 0.99
i 1  3.6   17.13 0    11.082 390  0.001 11.3 0.99
i 1  6.2   15.02 0    11.075 460  0.001 10.5 0.99
i 1  8.4   13.85 0    11.069 680  0.001 13.8 0.99
i 99 22.0  7.5   5
i 2  22.0  4     0    9.029  600  0.6   23   10    0.52
i 2  22.13 4     0    9.01   600  0.5   20   6     0.66
i 1  26.5  5.6   0    12.019 500  4.0   5.8  0.98
i 1  26.51 6.1   0    12.004 550  5.0   5.5  0.98
i 1  26.52 5.4   0    12.026 600  5.2   5.6  0.98
i 1  26.55 5     0    12.031 660  4.5   5.7  0.98
i 99 31.3  0.7   22
i 4  31.3  1     0    13.045 2200 6000  7000 30    0.5
i 99 32.0  4     11
i 2  32.0  4     0    14.107 900  0.4   19   13    0.21
i 2  32.14 4     0    11.023 750  0.7   21   9     0.19
i 2  32.19 4     0    11.029 589  0.97  20   10    0.22
i 4  35.0  1     0    12.029 1000 4600  6500 33    0.6
i 99 36.0  10    7
i 3  36.0  7.6   0    13.087 800  0.8   57
i 1  39.31 8.1   0    10.024 519  3.0   3.1  0.002
i 1  39.32 8     0    10.031 520  5.1   3.7  0.001
i 1  39.35 7.9   0    10.042 557  3.4   3.5  0.003
i 1  39.37 7.86  0    10.050 547  4.2   3.3  0.004
i 99 46.0  7.3   2
i 5  46.0  0.9   0    4.09   3500 0.2   0.1  3     10   12 27
i 5  49.2  1.1   0    3.07   4500 0.1   1.0  5     3    16 30
i 99 53.3  9.6   5
i 6  53.3  8.5   0.81 3000   17   10    0.6  1.6
i 98 62.9  15.1
i 99 62.9  15.1  3
i 9  62.9  2.9   0.4  4.113  600  0.2   6.2  320
i 9  62.93 2.85  0.43 4.115  640  0.23  6.1  300
i 9  67.1  7.9   0.2  5.004  700  0.4   4.5  289
i 9  67.14 7.78  0.17 5.007  700  0.43  4.4  280
s
// SECTION II: 49 SECONDS
i 98 0     48.5
i 99 0     4.5  1
i 9  0     5    0.4  10.01  1200 0.2  28   39
i 9  0     5    0.3  9.119  1200 0.4  29   37
i 3  0.5   6.5  0    12.067 600  0.6  47
i 99 4.5   2    7
i 6  4.5   4.3  17   6000   9000 100  0.4  0.9
i 99 6.5   9.9  0.7
i 7  6.5   3.2  9999 5.023  0.2  0.7  0.6  2    3    0.12
i 7  8     1.9  9800 5.039  0.01 0.9  1    3    2    0.23
i 7  9     3.8  9900 10.001 0.99 0.1  0.3  3    2    0.12
i 3  9.1   5.5  0    10.017 900  0.5  67
i 7  9.2   2.5  9890 5.052  0.1  1.0  0.7  2    3    0.23
i 8  11    4.6  4    20     8000 590  2    9.9  0.6
i 8  15.5  3.1  3    50     4000 129  8    2.6  0.3
i 8  16.2  4.3  2    10000  9000 200  12   17.9 1
i 99 16.4  10.3 0.3
i 7  16.4  3.5  8000 5.019  0.2  0.7  0.5  2    3    0.1
i 7  19.3  6.4  8000 5.041  0.01 0.9  1    3    2    0.1
i 9  20.2  4    0.4  9.021  1000 0.2  4    100
i 9  21    4.2  0.4  9.099  1100 0.4  4    167
i 9  21.1  8    0.4  9.043  1000 0.6  4    210
i 9  21.25 5    0.4  9.062  1200 0.9  5    200
i 99 26.7  5.3  11
i 9  26.7  1.9  0.5  4.114  3100 0.1  5.9  300
i 9  29.1  2.1  0.1  5.013  2900 0.2  4.2  390
i 99 32    6.2  0.28
i 9  32    9.1  0.34 5.051  2300 0.5  3.8  420
i 9  32.1  9.0  0.4  5.0517 2500 0.4  4    430
i 2  34.2  5    0    9.029  1900 0.3  23   10   0.42
i 2  34.23 5    0    9.01   2100 0.2  20   6    0.29
i 2  36    5    0    13.027 3500 0.5  27   9    0.38
i 2  36.05 5    0    12.119 3399 0.1  21   3    0.30
i 2  36.12 5    0    13.018 3709 0.4  17   12   0.33
i 99 38.2  10.8 2
i 2  38.2  7.3  0    8.062  5900 0.4  19   13   0.26
i 2  38.4  7    0    7.077  4730 0.6  26   21   0.23
i 4  38.9  3.1  0    10.001 2600 2000 3000 46   0.3
i 4  39.7  2.3  0    9.0119 1200 1000 2000 50   0.2
s
// SECTION III: 56 SECONDS
i 98 0     42
i 99 0     42   0.0618
i 9  0     7    0.6    11.031 1100 0.2   30  40
i 9  0.1   7    0.2    11.042 1100 0.9   26  37
i 9  0.3   6.2  0.9    11.049 1105 0.1   32  29
i 9  0.6   5.8  0.4    11.021 1110 0.6   41  34
i 11 3.7   8    0.2    5.02   2200 0.2
i 13 7.0   4.5  0.4    11.064 1500 40.0  7
i 9  9.3   9    0.8    7.098  1300 0.3   33  27
i 9  9.8   7    0.2    7.087  1400 0.7   39  31
i 2  10.9  4    0.2    8.113  5000 0.9   45  20   1
i 11 12    5    0.2    4.101  3300 0.3
i 2  12.9  5    0.2    9.108  5900 0.4   59  14   0.6
i 8  15    4.7  2.5    8600   8900 900   13  11.1 0.7
i 11 17.9  7    0.4    4.091  3000 0.1
i 9  22    7    0.6    10.031 1000 0.2   30  40
i 9  22.1  7    0.2    10.042 1000 0.9   26  37
i 9  22.3  6.2  0.9    10.049 1005 0.1   32  29
i 9  22.6  5.8  0.4    10.021 1010 0.6   41  34
i 11 25.2  5.3  0.3    5.111  2500 0.2
i 11 26.9  5.1  0.2    4.093  2330 0.1
i 13 27.1  4    0.4    12.064 2000 40    7
i 13 28.9  4    0.4    11.117 2000 30.0  5
i 9  29.3  9    0.8    8.098  1000 0.3   33  27
i 9  30.8  7    0.2    8.087  1200 0.7   39  31
i 9  31.2  7.2  0.9    8.071  1400 0.9   29  40
i 2  32.9  5    0.9    8.113  5000 0.8   45  20   1
i 8  33.1  7    2      5000   6000 1000  17  15   0.3
i 2  33.3  6    0.9    7.097  5100 0.5   51  18   0.3
i 11 34    5    0.3    4.111  2000 0.5
i 8  34.5  6    2      3000   100  500   8.3 9.8  0.1
i 2  34.9  6    0.9    9.108  2900 0.4   59  14   0.4
i 2  35    5    0.9    8.042  2800 0.6   39  20   0.3
i 11 36.1  5    0.5    3.119  1200 0.4
i 11 36.8  7    0.2    5.118  1800 0.4
i 11 38    6    0.2    4.031  2000 0.2
i 11 39    4    0.3    6.003  1300 0.1
i 99 42    3.6  8.3
i 4  42    1    9.6    13.061 3000 8000  20  10   0.9
i 4  42    0.99 9.6    13.013 3110 6000  30  6    0.3
i 4  42    1.01 9.6    12.119 2999 10000 25  15   0.7
i 5  43    1.1  9.6    3.106  2500 0.4   1.0 8    3   17 34
i 5  43.1  1    9.6    4.034  2500 0.2   0.1 2    7   19 29
i 99 45.6  4.9  3.2
i 5  45.6  3    3.2    4.022  2300 0.3   1.0 11   4   20 37
i 5  46.1  2.4  3.2    3.049  2400 0.2   0.1 5    8   19 27
i 99 50.5  5.5  8.3
i 4  50.5  0.7  11     11.059 3000 7000  40  9    0.9
i 4  50.5  0.7  11     10.038 3000 10000 20  20   0.7
i 4  50.5  0.71 11     13.077 3000 9500  25  5    0.8
i 4  50.52 0.64 11     12.016 3000 8500  18  14   0.5
i 5  51    1.5  11     4.011  2000 0.1   1.0 3    11  13 28
i 5  51    1.5  11     3.106  2000 0.4   0.1 7    5   15 34
s
// SECTION IV: 100 SECONDS
// VARIABLE TEMPO
t 0 60 40 60 45 30 49 40 52 90 55 100 58 160 59 200 61 230 65 270 78 40
i 99 0      1     2.8
i 4  0      1     6.8  12.013 3700  9000  40   17   0.5
i 4  0.01   1     6.8  12.061 3501  8500  30   20   0.3
i 4  0.02   1     6.8  11.119 3399  7780  32   22   0.8
i 4  0.03   1     6.8  12.042 3010  8600  41   27   0.45
i 99 1      3.4   9.8
i 12 1      3     6.8  5.06   1000  100   7000 16   0.2
i 12 1.03   2.9   6.8  5.02   1000  60    6000 30   0.2
i 99 4.4    3.6   4.8
i 12 4.4    2.6   6.8  11.09  2000  1000  200  5    0.1
i 99 8      2.1   7
i 4  8      0.9   11   10.013 3000  9000  40   17   0.9
i 4  8.1    0.9   11   10.061 3001  8500  30   20   0.8
i 4  8.2    0.9   11   10.119 2999  7780  32   22   0.7
i 99 10.1   1.1   21
i 12 10.1   0.6   11   11.02  1000  1500  300  4    0.2
i 99 11.2   6.8   2
i 10 11.2   6     0    4.092  3000  0.3   6.9  200
i 10 11.2   10    0    4.113  3000  0.1   7.2  278
i 12 13     1.6   0.3  10.01  3000  2000  500  5.2  0.2
i 10 13     1.6   0.4  9.012  3000  0.3   21   31
i 4  15     0.7   0.4  13.023 5000  9000  40   17   0.9
i 4  15     0.7   0.4  13.081 5001  8500  30   20   0.3
i 4  15     0.7   0.4  13.019 4999  7780  32   22   0.7
i 4  15     0.7   0.4  13.079 4550  9699  50   30   0.5
i 4  15.7   1     0.4  9.013  1101  9000  40   17   0.9
i 4  15.7   1     0.4  10.051 1051  8500  30   20   0.6
i 4  15.7   1     0.4  7.119  1111  7780  32   22   0.2
i 4  15.7   1     0.4  8.099  1100  10000 100  27   0.8
i 12 17     2     0.4  9.02   3000  3000  1000 4    0.3
i 99 18     3     9.3
i 10 18     5     0    11.09  900   0.4   23   33
i 10 18.1   5     0    11.08  900   0.4   20   40
i 10 18.3   5     0    11.073 900   0.4   30   27
i 10 18.6   5     0    11.068 900   0.4   33   33
i 10 19     10    0    11.001 500   0.8   8    200
i 10 20     9     0    11.022 500   0.8   9    300
i 10 20.4   8.6   0    11.091 500   0.8   5    223
i 99 21     56    0.15
i 10 21     18    0    11.115 500   0.8   6.4  311
i 10 21.6   17.4  0    12.041 500   0.8   7    276
i 10 21.9   2.9   0    5.002  2000  0.3   4.1  200
i 10 25.3   3.5   0    5.031  2300  0.5   3.6  160
i 10 30.9   3.9   0    5.017  2500  0.7   3    100
i 10 36.3   6.1   0    4.097  1770  0.8   4    200
i 10 42     34.09 0    4.0017 6000  0.19  4.1  310
i 8  45     26.9  0.79 190    500   11    1.9  2.7  0.1
i 8  49     22.9  0.80 10000  8000  300   11   12.6 0.2
i 8  52     19.1  0.85 7000   10000 16    4.1  4.8  0.3
i 8  55     16.9  0.91 500    190   10    2.9  1.3  0.2
i 8  58     13.9  0.98 40     9000  379   33   19   0.1
i 8  60     12.9  0.99 3600   11000 19    17   22   0.3
i 8  61     11.9  1.01 2000   3000  30    4    18.8 0.2
i 99 77     23    0.09
i 4  77     1.7   0.3  13.079 850   9699  50   30   0.8
i 10 77.1   2.14  0    13.03  600   0.5   60   26
i 10 77.6   2.3   0    13.02  800   0.6   62   24
i 10 78.3   9.9   0    5.004  900   0.2   4.1  160
i 10 78.7   9.8   0    5.001  800   0.3   1.4  220
i 2  80.4   9     0    7.077  930   0.8   26   21   0.23
i 2  80.7   8     0    8.077  830   0.7   24   19   0.13
i 4  81.9   1.9   0.7  11.079 950   7699  40   20   0.7
i 4  82     2.8   0.5  10.079 850   5699  60   40   0.5
i 10 82.11  5.3   0    3.053  1800  0.1   4.0  210
i 10 82.14  3.8   0    4.048  1100  0.2   71   33
i 10 82.32  3.1   0    5.049  1000  0.2   68   27
i 10 82.06  2.9   0    5.051  900   0.2   72   31
i 10 84.04  9.9   0    4.003  1800  0.1   4.1  160
i 10 84.06  9.8   0    4.002  1900  0.3   1.4  220
i 10 84.618 9.8   0    5.005  900   0.4   4.1  180
e
// TOTAL TIME: 283 SECONDS
</CsScore>
</CsoundSynthesizer>
