<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-animator-modern.csd: Waveshape Animator
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                // Waveshape Distortion Animator

  levl:i = p4 * 4096                   // Output level
  depth:i = p5                         // Modulation depth

  ain:a = soundin("marimba.aif")
  ain = ain * 32768

  ain = ain / 4096                     // Scale input
  iseed:i = rnd(1)                     // Generate seed value
  a01:a = limit:a(ain, -8, -7)         // Isolate 1st 16th of input
  a02:a = limit:a(ain, -7, -6)         // Isolate 2nd 16th of input
  a03:a = limit:a(ain, -6, -5)         // Isolate 3rd 16th of input
  a04:a = limit:a(ain, -5, -4)         // Isolate 4th 16th of input
  a05:a = limit:a(ain, -4, -3)         // Isolate 5th 16th of input
  a06:a = limit:a(ain, -3, -2)         // Isolate 6th 16th of input
  a07:a = limit:a(ain, -2, -1)         // Isolate 7th 16th of input
  a08:a = limit:a(ain, -1, 0)          // Isolate 8th 16th of input
  a09:a = limit:a(ain, 0, 1)           // Isolate 9th 16th of input
  a10:a = limit:a(ain, 1, 2)           // Isolate 10th 16th of input
  a11:a = limit:a(ain, 2, 3)           // Isolate 11th 16th of input
  a12:a = limit:a(ain, 3, 4)           // Isolate 12th 16th of input
  a13:a = limit:a(ain, 4, 5)           // Isolate 13th 16th of input
  a14:a = limit:a(ain, 5, 6)           // Isolate 14th 16th of input
  a15:a = limit:a(ain, 6, 7)           // Isolate 15th 16th of input
  a16:a = limit:a(ain, 7, 8)           // Isolate 16th 16th of input
  k01:k = randi:k(depth, 3.00, iseed)  // Generate random modulation
  k02:k = randi:k(depth, 3.70, iseed)  // Generate random modulation
  k03:k = randi:k(depth, 4.21, iseed)  // Generate random modulation
  k04:k = randi:k(depth, 5.21, iseed)  // Generate random modulation
  k05:k = randi:k(depth, 3.55, iseed)  // Generate random modulation
  k06:k = randi:k(depth, 4.71, iseed)  // Generate random modulation
  k07:k = randi:k(depth, 4.44, iseed)  // Generate random modulation
  k08:k = randi:k(depth, 8.07, iseed)  // Generate random modulation
  k09:k = randi:k(depth, 5.01, iseed)  // Generate random modulation
  k10:k = randi:k(depth, 7.70, iseed)  // Generate random modulation
  k11:k = randi:k(depth, 5.55, iseed)  // Generate random modulation
  k12:k = randi:k(depth, 6.75, iseed)  // Generate random modulation
  k13:k = randi:k(depth, 8.33, iseed)  // Generate random modulation
  k14:k = randi:k(depth, 7.11, iseed)  // Generate random modulation
  k15:k = randi:k(depth, 2.88, iseed)  // Generate random modulation
  k16:k = randi:k(depth, 6.66, iseed)  // Generate random modulation
  kpos:k = 8 / (k01 + k02 + k03 + k04 + k05 + k06 + k07 + k08 + 8 * depth)
  kneg:k = 8 / (k09 + k10 + k11 + k12 + k13 + k14 + k15 + k16 + 8 * depth)
  a01 = (a01 + 7) * (k01 + depth)      // Remove offset and modulate
  a02 = (a02 + 6) * (k02 + depth)      // Remove offset and modulate
  a03 = (a03 + 5) * (k03 + depth)      // Remove offset and modulate
  a04 = (a04 + 4) * (k04 + depth)      // Remove offset and modulate
  a05 = (a05 + 3) * (k05 + depth)      // Remove offset and modulate
  a06 = (a06 + 2) * (k06 + depth)      // Remove offset and modulate
  a07 = (a07 + 1) * (k07 + depth)      // Remove offset and modulate
  a08 = a08 * (k08 + depth)            // Modulate
  a09 = a09 * (k09 + depth)            // Modulate
  a10 = (a10 - 1) * (k10 + depth)      // Remove offset and modulate
  a11 = (a11 - 2) * (k11 + depth)      // Remove offset and modulate
  a12 = (a12 - 3) * (k12 + depth)      // Remove offset and modulate
  a13 = (a13 - 4) * (k13 + depth)      // Remove offset and modulate
  a14 = (a14 - 5) * (k14 + depth)      // Remove offset and modulate
  a15 = (a15 - 6) * (k15 + depth)      // Remove offset and modulate
  a16 = (a16 - 7) * (k16 + depth)      // Remove offset and modulate
  apos:a = (a01 + a02 + a03 + a04 + a05 + a06 + a07 + a08) * kpos
  aneg:a = (a09 + a10 + a11 + a12 + a13 + a14 + a15 + a16) * kneg
  outall ((apos + aneg) * levl) / 32768 // Sum, level and output

endin
</CsInstruments>
<CsScore>
//    Strt  Leng  Levl
i 1 0.00 1.47 1.00 1.00
e
</CsScore>
</CsoundSynthesizer>
