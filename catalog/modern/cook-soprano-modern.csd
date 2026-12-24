<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-soprano-modern.csd: Soprano with fof
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // 1/4 Sine for FOF
Tab3@global:i = ftgen(3, 0, 4096, 10, 8, 1, .5)  // Distorted Sine for Vibrato
Tab11@global:i = ftgen(11, 0, 1024, -7, 800, 256, 350, 256, 270, 256, 450, 256, 325)  // Soprano Frequencies
Tab12@global:i = ftgen(12, 0, 1024, -7, 1150, 256, 2000, 256, 2140, 256, 800, 256, 700)
Tab13@global:i = ftgen(13, 0, 1024, -7, 2900, 256, 2800, 256, 2950, 256, 2830, 256, 2700)
Tab14@global:i = ftgen(14, 0, 1024, -7, 3900, 256, 2600, 256, 3900, 256, 3800, 256, 3800)
Tab15@global:i = ftgen(15, 0, 1024, -7, 4950, 256, 4950, 256, 4950, 256, 4950, 256, 4950)
Tab21@global:i = ftgen(21, 0, 1024, -7, 80, 256, 60, 256, 60, 256, 70, 256, 50)  // Soprano Bandwidths
Tab22@global:i = ftgen(22, 0, 1024, -7, 90, 256, 100, 256, 90, 256, 80, 256, 60)
Tab23@global:i = ftgen(23, 0, 1024, -7, 120, 256, 120, 256, 100, 256, 100, 256, 170)
Tab24@global:i = ftgen(24, 0, 1024, -7, 130, 256, 150, 256, 120, 256, 130, 256, 180)
Tab25@global:i = ftgen(25, 0, 1024, -7, 140, 256, 200, 256, 120, 256, 135, 256, 200)
Tab32@global:i = ftgen(32, 0, 1024, -7, 6, 256, 20, 256, 12, 256, 11, 256, 16)  // Soprano Levels (dB)
Tab33@global:i = ftgen(33, 0, 1024, -7, 32, 256, 15, 256, 26, 256, 22, 256, 35)
Tab34@global:i = ftgen(34, 0, 1024, -7, 20, 256, 40, 256, 26, 256, 22, 256, 40)
Tab35@global:i = ftgen(35, 0, 1024, -7, 50, 256, 56, 256, 44, 256, 50, 256, 60)

instr 1                                                  // Soprano Mk 1.

  leng:i = abs(p3)
  levl:i = p4 * 0.4
  note:i = cpspch(p5)
  vowl1:i = p6 / 4 + 1
  vowl2:i = p7 / 4 + 1
  vibdel:i = p8
  iport:i = p9
  iseed:i = frac(p2 + 0.123 / note)
  viblev:i = note / 50 + 9

  stied:i = tival()

  tigoto tieinit
  begp:i = note
  prev:i = note
  goto cont

tieinit:
  begp = prev
  prev = note
cont:

  kpitch:k = linseg:k(begp, iport, note, leng, note)     // Pitch Env

  begl:i = (stied == 1 ? 1 : 0)
  endl:i = (p3 < 0 ? 1 : 0)

  env:k = linseg:k(begl, 0.25, 1, leng - 0.5, 1, 0.25, endl) // Legato Amp Env

  kn1:k = randi:k(25, 5, iseed)                          // 25% Vibrato Depth Randomiser
  kn1 = (kn1 + 100) / 100
  kn2:k = randi:k(10, 7, iseed)                          // 10% Vibrato Rate Randomiser
  kn2 = (kn2 + 100) / 100
  kn3:k = randi:k(0.25, 8, iseed)                        // 1/4% Pitch Randomiser
  kn3 = (kn3 + 100) / 100

  k0:k = linseg:k(1, leng - 0.25, 1, 0.25, 1.5)          // Vibrato Rate
  k1:k = linseg:k(0, vibdel, 1, leng - vibdel, 1)        // Vibrato Delay
  k1 = oscil:k(viblev * kn1 * k1 * k0, 6 * kn2 * k0, 3)  // Vibrato LFO
  // kenv     linseg  0, .25, 1, ileng-.35, 1, .1, 0         ; Non Legato Amp Env

  kpitch = kpitch * kn3 + k1

  kn5:k = randi:k(40, 2)
  kn6:k = randi:k(50, 3.4)
  kn7:k = randi:k(60, 4.3)
  kn8:k = randi:k(70, 5.2)
  kn9:k = randi:k(80, 6.1)

  i1f1:i = table:i(vowl1, 11, 1)
  i2f1:i = table:i(vowl1, 12, 1)
  i3f1:i = table:i(vowl1, 13, 1)
  i4f1:i = table:i(vowl1, 14, 1)
  i5f1:i = table:i(vowl1, 15, 1)

  i1f2:i = table:i(vowl2, 11, 1)
  i2f2:i = table:i(vowl2, 12, 1)
  i3f2:i = table:i(vowl2, 13, 1)
  i4f2:i = table:i(vowl2, 14, 1)
  i5f2:i = table:i(vowl2, 15, 1)

  k1f:k = line:k(i1f1, leng, i1f2)
  k2f:k = line:k(i2f1, leng, i2f2)
  k3f:k = line:k(i3f1, leng, i3f2)
  k4f:k = line:k(i4f1, leng, i4f2)
  k5f:k = line:k(i5f1, leng, i5f2)

  i1b1:i = table:i(vowl1, 21, 1)
  i2b1:i = table:i(vowl1, 22, 1)
  i3b1:i = table:i(vowl1, 23, 1)
  i4b1:i = table:i(vowl1, 24, 1)
  i5b1:i = table:i(vowl1, 25, 1)

  i1b2:i = table:i(vowl2, 21, 1)
  i2b2:i = table:i(vowl2, 22, 1)
  i3b2:i = table:i(vowl2, 23, 1)
  i4b2:i = table:i(vowl2, 24, 1)
  i5b2:i = table:i(vowl2, 25, 1)

  k1b:k = line:k(i1b1, leng, i1b2)
  k2b:k = line:k(i2b1, leng, i2b2)
  k3b:k = line:k(i3b1, leng, i3b2)
  k4b:k = line:k(i4b1, leng, i4b2)
  k5b:k = line:k(i5b1, leng, i5b2)

  i2l1:i = table:i(vowl1, 32, 1)
  i3l1:i = table:i(vowl1, 33, 1)
  i4l1:i = table:i(vowl1, 34, 1)
  i5l1:i = table:i(vowl1, 35, 1)

  i2l2:i = table:i(vowl2, 32, 1)
  i3l2:i = table:i(vowl2, 33, 1)
  i4l2:i = table:i(vowl2, 34, 1)
  i5l2:i = table:i(vowl2, 35, 1)

  k2l:k = line:k(i2l1, leng, i2l2)
  k3l:k = line:k(i3l1, leng, i3l2)
  k4l:k = line:k(i4l1, leng, i4l2)
  k5l:k = line:k(i5l1, leng, i5l2)

  k1l:k = 32000
  k2l = ampdb(90 - k2l)
  k3l = ampdb(90 - k3l)
  k4l = ampdb(90 - k4l)
  k5l = ampdb(90 - k5l)

  a1:a = fof(k1l, kpitch, k1f + kn5, 0, k1b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a2:a = fof(k2l, kpitch, k2f + kn6, 0, k2b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a3:a = fof(k3l, kpitch, k3f + kn7, 0, k3b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a4:a = fof(k4l, kpitch, k4f + kn8, 0, k4b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a5:a = fof(k5l, kpitch, k5f + kn9, 0, k5b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)

  outall ((a1 + a2 + a3 + a4 + a5) * env) / 36409

endin
</CsInstruments>
<CsScore>
// f11 0 1024 -7  600 256  400 256  250 256  400 256  350 ; Bass Frequencies
// F12 0 1024 -7 1040 256 1620 256 1750 256  750 256  600
// F13 0 1024 -7 2250 256 2400 256 2600 256 2400 256 2400
// F14 0 1024 -7 2450 256 2800 256 3050 256 2600 256 2675
// F15 0 1024 -7 2750 256 3100 256 3340 256 2900 256 2950

// f21 0 1024 -7   60 256   40 256   60 256   40 256   40 ; Bass Bandwidths
// F22 0 1024 -7   70 256   80 256   90 256   80 256   80
// F23 0 1024 -7  110 256  100 256  100 256  100 256  100
// F24 0 1024 -7  120 256  120 256  120 256  120 256  120
// F25 0 1024 -7  130 256  120 256  120 256  120 256  120

// f31 0 1024 -7    0 256    0 256    0 256    0 256    0 ; Bass Levels (dB)
// F32 0 1024 -7   20 256   11 256   30 256   12 256    7
// F33 0 1024 -7   32 256   21 256   16 256    9 256    9
// F34 0 1024 -7   28 256   20 256   22 256   12 256    9
// F35 0 1024 -7   36 256   40 256   28 256   18 256   36

// f11 0 1024 -7  650 256  400 256  290 256  400 256  350 ; Tenor Frequencies
// F12 0 1024 -7 1080 256 1700 256 1870 256  800 256  600
// F13 0 1024 -7 2650 256 2600 256 2800 256 2600 256 2700
// F14 0 1024 -7 2900 256 3200 256 3250 256 2800 256 2900
// F15 0 1024 -7 3250 256 3580 256 3540 256 3000 256 3300

// f21 0 1024 -7   80 256   70 256   40 256   40 256   40 ; Tenor Bandwidths
// F22 0 1024 -7   90 256   80 256   90 256   80 256   60
// F23 0 1024 -7  120 256  100 256  100 256  100 256  100
// F24 0 1024 -7  130 256  120 256  120 256  120 256  120
// F25 0 1024 -7  140 256  120 256  120 256  120 256  120

// f31 0 1024 -7    0 256    0 256    0 256    0 256    0 ; Tenor Levels (dB)
// F32 0 1024 -7    6 256   14 256   15 256   10 256   20
// F33 0 1024 -7    7 256   12 256   18 256   12 256   17
// F34 0 1024 -7    8 256   14 256   20 256   12 256   14
// F35 0 1024 -7   22 256   20 256   30 256   26 256   26

// f11 0 1024 -7  800 256  400 256  350 256  450 256  325 ; Contralto Frequencies
// F12 0 1024 -7 1150 256 1600 256 1700 256  800 256  700
// F13 0 1024 -7 2800 256 2700 256 2700 256 2830 256 2530
// F14 0 1024 -7 3500 256 3300 256 3700 256 3500 256 3500
// F15 0 1024 -7 4950 256 4950 256 4950 256 4950 256 4950

// f21 0 1024 -7   80 256   60 256   50 256   70 256   50 ; Contralto Bandwidths
// F22 0 1024 -7   90 256   80 256  100 256   80 256   60
// F23 0 1024 -7  120 256  120 256  120 256  100 256  170
// F24 0 1024 -7  130 256  150 256  150 256  130 256  180
// F25 0 1024 -7  140 256  200 256  200 256  135 256  200

// f31 0 1024 -7    0 256    0 256    0 256    0 256    0 ; Contralto Levels (dB)
// F32 0 1024 -7    4 256   24 256   20 256    9 256   12
// F33 0 1024 -7   20 256   30 256   30 256   16 256   30
// F34 0 1024 -7   36 256   35 256   36 256   28 256   40
// F35 0 1024 -7   60 256   60 256   60 256   55 256   64

// 1=A 2=E 3=I 4=O 5=U

//  Strt Leng  Levl Pitch Vowl1 Vowl2 Delay Glide
i 1 0.00 -0.50 1.00 09.00 2.00  1.00  2.00  0.25
i 1 +    -1.50 .    09.05 1.00  0.75  .     .
i 1 +    -0.25 .    09.03 0.75  1.00  .     0.125
i 1 +    0.25  .    09.05 1.00  1.00  .     .
e
</CsScore>
</CsoundSynthesizer>
