<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-seidel-unstill-light-modern.csd: Unstill Light
// Dave Seidel. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sine wave table
gfn1@global:i = ftgen(1, 0, 1048577, 10, 1)

g_bluemix_4_0@global:a init 0
g_bluemix_4_1@global:a init 0
g_bluemix_5_0@global:a init 0
g_bluemix_5_1@global:a init 0
g_bluesub_Master_0@global:a init 0
g_bluesub_Master_1@global:a init 0

g_blue_auto0@global:k init -2
g_blue_auto1@global:k init 8000
g_blue_auto2@global:k init 0.8896358013
g_blue_auto3@global:k init 0.5209015012
g_blue_auto4@global:k init 3
g_blue_auto5@global:k init -0.5

opcode yipan(iSpace:i, aout:a):(a, a)

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))
  Left:a = aout * rtl
  Right:a = aout * rtr
  xout Left, Right

endop
opcode blueEffect0(in1:a, in2:a):(a, a)

  out1:a, out2:a reverbsc in1, in2, g_blue_auto2, g_blue_auto1

  out1 = (in1 * g_blue_auto3) + (out1 * (1 - g_blue_auto3))
  out2 = (in2 * g_blue_auto3) + (out2 * (1 - g_blue_auto3))

  xout out1, out2

endop

instr 4   // modified Scheimer epimoric chorus
  dur:i = p3
  amp:i = ampdb(p4)
  ifreq:i = p5
  itable:i = p6
  rise:i = p7
  fall:i = p8
  kfreq:k = ifreq
  Smsg:S = strget(p9)
  // prints ": %f\\n", ifreq
  bend1:i = 1021 / 1020
  bend2:i = 1020 / 1019
  over:k = linen:k(amp, rise, dur, fall)
  k5:k = ifreq * bend1
  k6:k = ifreq * bend2
  k7:k = ifreq * (2 - bend1)
  k8:k = ifreq * (2 - bend2)
  a0:a = poscil3:a(over, kfreq, itable)
  a1:a = poscil3:a(over, k5, itable)
  a2:a = poscil3:a(over, k6, itable)
  a3:a = poscil3:a(over, k7, itable)
  a4:a = poscil3:a(over, k8, itable)
  sigl:a = a0 + a1 + a4
  sigr:a = a0 + a2 + a3
  g_bluemix_4_0 = g_bluemix_4_0 + sigl
  g_bluemix_4_1 = g_bluemix_4_1 + sigr

endin

instr 5   // simple ring modulator
  dur:i = p3
  amp:i = ampdb(p4)
  freq1:i = p5
  freq2:i = p6
  itable:i = p7
  rise:i = p8
  fall:i = p9
  ipan:i = p10
  env:k = linen:k(amp, rise, dur, fall)
  a1:a = poscil3:a(env, freq1, itable)
  a2:a = poscil3:a(env, freq2, itable)
  a3:a = a1 * a2
  sigl:a, sigr:a yipan ipan, a3
  g_bluemix_5_0 = g_bluemix_5_0 + sigl
  g_bluemix_5_1 = g_bluemix_5_1 + sigr

endin

instr 6   // Blue Mixer Instrument
  tempdb:k = ampdb(g_blue_auto0)
  g_bluemix_4_0 = g_bluemix_4_0 * tempdb
  g_bluemix_4_1 = g_bluemix_4_1 * tempdb
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluemix_4_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluemix_4_1)
  tempdb = ampdb(g_blue_auto4)
  g_bluemix_5_0 = g_bluemix_5_0 * tempdb
  g_bluemix_5_1 = g_bluemix_5_1 * tempdb
  g_bluemix_5_0, g_bluemix_5_1 blueEffect0 g_bluemix_5_0, g_bluemix_5_1
  g_bluesub_Master_0 = sum:a(g_bluesub_Master_0, g_bluemix_5_0)
  g_bluesub_Master_1 = sum:a(g_bluesub_Master_1, g_bluemix_5_1)
  tempdb = ampdb(g_blue_auto5)
  g_bluesub_Master_0 = g_bluesub_Master_0 * tempdb
  g_bluesub_Master_1 = g_bluesub_Master_1 * tempdb
  outc (g_bluesub_Master_0 / 32768)*0.741, (g_bluesub_Master_1 / 32768)*0.741
  g_bluemix_4_0 = 0
  g_bluemix_4_1 = 0
  g_bluemix_5_0 = 0
  g_bluemix_5_1 = 0
  g_bluesub_Master_0 = 0
  g_bluesub_Master_1 = 0

endin

instr 7   // Param: Volume
  if (p4 == p5) then
  g_blue_auto0 init p4
  turnoff
  else
  g_blue_auto0 = line:k(p4, p3, p5)
  endif
endin

instr 8   // Param: cutoff
  if (p4 == p5) then
  g_blue_auto1 init p4
  turnoff
  else
  g_blue_auto1 = line:k(p4, p3, p5)
  endif
endin

instr 9   // Param: feedback
  if (p4 == p5) then
  g_blue_auto2 init p4
  turnoff
  else
  g_blue_auto2 = line:k(p4, p3, p5)
  endif
endin

instr 10  // Param: wetdry
  if (p4 == p5) then
  g_blue_auto3 init p4
  turnoff
  else
  g_blue_auto3 = line:k(p4, p3, p5)
  endif
endin

instr 11  // Param: Volume
  if (p4 == p5) then
  g_blue_auto4 init p4
  turnoff
  else
  g_blue_auto4 = line:k(p4, p3, p5)
  endif
endin

instr 12  // Param: Volume
  if (p4 == p5) then
  g_blue_auto5 init p4
  turnoff
  else
  g_blue_auto5 = line:k(p4, p3, p5)
  endif
endin
</CsInstruments>
<CsScore>
i 4 15.0  60 69        720.000000 1          2.0 2.0 "upper epimore: 3/2"
i 4 75.0  60 69        640.000000 1          2.0 2.0 "upper epimore: 4/3"
i 4 135.0 60 69        600.000000 1          2.0 2.0 "upper epimore: 5/4"
i 4 195.0 60 69        576.000000 1          2.0 2.0 "upper epimore: 6/5"
i 4 255.0 60 69        560.000000 1          2.0 2.0 "upper epimore: 7/6"
i 4 315.0 60 69        548.571429 1          2.0 2.0 "upper epimore: 8/7"
i 4 375.0 82 69        540.000000 1          2.0 2.0 "upper epimore: 9/8"
i 4 25.0  60 69        600.000000 1          2.0 2.0 "upper harmonic mean: 5/4"
i 4 85.0  60 69        560.000000 1          2.0 2.0 "upper harmonic mean: 7/6"
i 4 145.0 60 69        540.000000 1          2.0 2.0 "upper harmonic mean: 9/8"
i 4 205.0 60 69        528.000000 1          2.0 2.0 "upper harmonic mean: 11/10"
i 4 265.0 60 69        520.000000 1          2.0 2.0 "upper harmonic mean: 13/12"
i 4 325.0 60 69        514.285714 1          2.0 2.0 "upper harmonic mean: 15/14"
i 4 385.0 60 69        510.000000 1          2.0 2.0 "upper harmonic mean: 17/16"
i 4 0.0   467 69        480.000000 1          2.0 2.0 "1/1"
i 4 20.0  60 69        384.000000 1          2.0 2.0 "inverted harmonic mean"
i 4 80.0  60 69        411.428571 1          2.0 2.0 "inverted harmonic mean"
i 4 140.0 60 69        426.666667 1          2.0 2.0 "inverted harmonic mean"
i 4 200.0 60 69        436.363636 1          2.0 2.0 "inverted harmonic mean"
i 4 260.0 60 69        443.076923 1          2.0 2.0 "inverted harmonic mean"
i 4 320.0 60 69        448.000000 1          2.0 2.0 "inverted harmonic mean"
i 4 380.0 60 69        451.764706 1          2.0 2.0 "inverted harmonic mean"
i 4 10.0  60 69        320.000000 1          2.0 2.0 "inverted epimore"
i 4 70.0  60 69        360.000000 1          2.0 2.0 "inverted epimore"
i 4 130.0 60 69        384.000000 1          2.0 2.0 "inverted epimore"
i 4 190.0 60 69        400.000000 1          2.0 2.0 "inverted epimore"
i 4 250.0 60 69        411.428571 1          2.0 2.0 "inverted epimore"
i 4 310.0 60 69        420.000000 1          2.0 2.0 "inverted epimore"
i 4 370.0 87 69        426.666667 1          2.0 2.0 "inverted epimore"
i 5 0.0   467 31.000000 480.000000 240.000000 1   4.0 2.0                          0.0
i 5 0.0   467 31.000000 480.000000 320.000000 1   4.0 2.0                          0.0
i 5 0.0   467 31.000000 480.000000 960.000000 1   4.0 2.0                          0.0
i 5 0.0   467 31.000000 480.000000 720.000000 1   4.0 2.0                          0.0
i 6 0     469
e
</CsScore>
</CsoundSynthesizer>
