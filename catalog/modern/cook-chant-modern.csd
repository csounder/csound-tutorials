<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-chant-modern.csd: FOF Choir with Wandering Vowels
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // Rising sigmoid
Tab11@global:i = ftgen(11, 0, 1024, -7, 600, 256, 400, 256, 250, 256, 400, 256, 350)
Tab12@global:i = ftgen(12, 0, 1024, -7, 1040, 256, 1620, 256, 1750, 256, 750, 256, 600)
Tab13@global:i = ftgen(13, 0, 1024, -7, 2250, 256, 2400, 256, 2600, 256, 2400, 256, 2400)
Tab14@global:i = ftgen(14, 0, 1024, -7, 2450, 256, 2800, 256, 3050, 256, 2600, 256, 2675)
Tab15@global:i = ftgen(15, 0, 1024, -7, 2750, 256, 3100, 256, 3340, 256, 2900, 256, 2950)
Tab21@global:i = ftgen(21, 0, 1024, -7, 60, 256, 40, 256, 60, 256, 40, 256, 40)
Tab22@global:i = ftgen(22, 0, 1024, -7, 70, 256, 80, 256, 90, 256, 80, 256, 80)
Tab23@global:i = ftgen(23, 0, 1024, -7, 110, 256, 100, 256, 100, 256, 100, 256, 100)
Tab24@global:i = ftgen(24, 0, 1024, -7, 120, 256, 120, 256, 120, 256, 120, 256, 120)
Tab25@global:i = ftgen(25, 0, 1024, -7, 130, 256, 120, 256, 120, 256, 120, 256, 120)

instr 1                // Random vowel FOF instrument

  levl:i = p4 * 0.305  // Output level
  ipitch:i = cpspch(p5) // Pitch
  ivibr:i = p6         // Vibrato rate
  vibd:i = p7          // Vibrato depth
  rate:i = p8          // Random vowel rate
  det:i = p9           // Detune
  leng:i = p3

  env:k = linseg:k(0, 0.1, 1, p3 - 0.2, 1, 0.1, 0)
  iseed:i = rnd(1)
  k1:k = randi:k(0.5, rate, iseed)
  k1 = k1 + 0.5
  k2:k = linseg:k(0, p3, vibd)
  k3:k = oscil:k(k2, ivibr, 1)
  k1f:k = table:k(k1, 11, 1)
  k2f:k = table:k(k1, 12, 1)
  k3f:k = table:k(k1, 13, 1)
  k4f:k = table:k(k1, 14, 1)
  k5f:k = table:k(k1, 15, 1)
  k1b:k = table:k(k1, 21, 1)
  k2b:k = table:k(k1, 22, 1)
  k3b:k = table:k(k1, 23, 1)
  k4b:k = table:k(k1, 24, 1)
  k5b:k = table:k(k1, 25, 1)
  kpitch:k = ipitch + k3 + det
  a1:a = fof(1.0, kpitch, k1f, 0, k1b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a2:a = fof(0.7, kpitch, k2f, 0, k2b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a3:a = fof(0.5, kpitch, k3f, 0, k3b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a4:a = fof(0.4, kpitch, k4f, 0, k4b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a5:a = fof(0.3, kpitch, k5f, 0, k5b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  outall (a1 + a2 + a3 + a4 + a5) * levl * env

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Pitch VibR VibD Rate Detune
i 1 0.00 8.00 0.25 07.00 6.00 0.00 1.00 0.00
i 1 .    .    .    .     .    .    .    0.27
i 1 .    .    .    .     .    .    .    0.51
i 1 .    .    .    .     .    .    .    0.77
e
</CsScore>
</CsoundSynthesizer>
