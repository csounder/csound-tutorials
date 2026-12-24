<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-random-mouth-modern.csd: Random Mouth
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 1024, -7, 650, 256, 400, 256, 290, 256, 400, 256, 350)  // Tenor
Tab12@global:i = ftgen(12, 0, 1024, -7, 1080, 256, 1700, 256, 1870, 256, 800, 256, 600)
Tab13@global:i = ftgen(13, 0, 1024, -7, 2650, 256, 2600, 256, 2800, 256, 2600, 256, 2700)
Tab14@global:i = ftgen(14, 0, 1024, -7, 2900, 256, 3200, 256, 3250, 256, 2800, 256, 2900)
Tab15@global:i = ftgen(15, 0, 1024, -7, 3250, 256, 3580, 256, 3540, 256, 3000, 256, 3300)
Tab21@global:i = ftgen(21, 0, 1024, -7, 80, 256, 70, 256, 40, 256, 40, 256, 40)
Tab22@global:i = ftgen(22, 0, 1024, -7, 90, 256, 80, 256, 90, 256, 80, 256, 60)
Tab23@global:i = ftgen(23, 0, 1024, -7, 120, 256, 100, 256, 100, 256, 100, 256, 100)
Tab24@global:i = ftgen(24, 0, 1024, -7, 130, 256, 120, 256, 120, 256, 120, 256, 120)
Tab25@global:i = ftgen(25, 0, 1024, -7, 140, 256, 120, 256, 120, 256, 120, 256, 120)

instr 1                                 // Random Vowel Reson Filter.

  levl:i = p4 / 550
  rate:i = p5
  iseed:i = p6

  a0:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input

  k1:k = randi:k(0.5, rate, iseed)
  k1 = k1 + 0.5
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
  a1:a = reson(a0, k1f, k1b)
  a2:a = reson(a0, k2f, k2b)
  a3:a = reson(a0, k3f, k3b)
  a4:a = reson(a0, k4f, k4b)
  a5:a = reson(a0, k5f, k5b)
  outall ((a1 + a2 + a3 + a4 + a5) * levl) * 0.86

endin
</CsInstruments>
<CsScore>
// f11 0 1024 -7  600 256  400 256  250 256  400 256  350 ; Bass
// F12 0 1024 -7 1040 256 1620 256 1750 256  750 256  600
// F13 0 1024 -7 2250 256 2400 256 2600 256 2400 256 2400
// F14 0 1024 -7 2450 256 2800 256 3050 256 2600 256 2675
// F15 0 1024 -7 2750 256 3100 256 3340 256 2900 256 2950

// F21 0 1024 -7   60 256   40 256   60 256   40 256   40
// F22 0 1024 -7   70 256   80 256   90 256   80 256   80
// F23 0 1024 -7  110 256  100 256  100 256  100 256  100
// F24 0 1024 -7  120 256  120 256  120 256  120 256  120
// F25 0 1024 -7  130 256  120 256  120 256  120 256  120

//  Strt Leng Levl Rate Seed
i 1 0.00 7.47 0.80 2.75 0.88
</CsScore>
</CsoundSynthesizer>
