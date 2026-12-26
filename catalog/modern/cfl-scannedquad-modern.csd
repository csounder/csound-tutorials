<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-scannedquad-modern.csd: XQuad Scanned
// Giorgio Zucco. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab50@global:i = ftgen(50, 0, 128, 10, 1)
Tab51@global:i = ftgen(51, 0, 128, 10, 1, 1, 1)
Tab52@global:i = ftgen(52, 0, 128, 10, 1, 0, 1, 0, 1)
Tab53@global:i = ftgen(53, 0, 128, 10, 1, .9, .8, .7, .6, .5, .4, .3, .2)
Tab54@global:i = ftgen(54, 0, 128, 10, 1, 0, 2, 1, 0, 0, 1, 0, 2, 1)
Tab55@global:i = ftgen(55, 0, 128, 10, 1, 1, 0, 1, 2, 1, 0, 1, 2, 1, 0)
Tab56@global:i = ftgen(56, 0, 128, 7, 0, 128, 0)
Tab57@global:i = ftgen(57, 0, 128, 7, 0, 64, 1, 64, 0)
Tab58@global:i = ftgen(58, 0, 128, 10, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1)
Tab59@global:i = ftgen(59, 0, 128, 7, 0, 32, 1, 32, 0, 32, 1, 32, 0)
Tab22222@global:i = ftgen(22222, 0, 128, -7, 1, 128, .8)
Tab3@global:i = ftgen(3, 0, 16384, -23, "full-128")
Tab4@global:i = ftgen(4, 0, 16384, -23, "string-128")
Tab5@global:i = ftgen(5, 0, 16384, -23, "cylinder-128x8")
Tab6@global:i = ftgen(6, 0, 16384, -23, "grid-128x8")
Tab7@global:i = ftgen(7, 0, 16384, -23, "torus-128x8")
Tab8@global:i = ftgen(8, 0, 16384, -23, "circularstring-128")
Tab4444@global:i = ftgen(4444, 0, 128, -7, 0, 64, 6, 64, 0)
Tab5555@global:i = ftgen(5555, 0, 128, -7, 1, 128, .0001)
Tab6666@global:i = ftgen(6666, 0, 128, -7, .02, 128, 0)
Tab20@global:i = ftgen(20, 0, 128, -7, 0, 128, 128)
Tab21@global:i = ftgen(21, 0, 128, -5, .001, 128, 128)
Tab22@global:i = ftgen(22, 0, 128, -5, .001, 32, 64, 64, 96, 32)
Tab23@global:i = ftgen(23, 0, 128, -5, .1, 128, 128)
Tab24@global:i = ftgen(24, 0, 128, -7, 0, 64, 127, 64, 0)
Tab25@global:i = ftgen(25, 0, 128, -7, 0, 32, 32, 32, 64, 32, 127, 32, 0)
Tab26@global:i = ftgen(26, 0, 128, -5, 1, 32, 64, 32, 1, 32, 127, 32, 1)
Tab27@global:i = ftgen(27, 0, 128, -5, 1, 32, 127, 32, 64, 32, 127, 32, 1)
Tab28@global:i = ftgen(28, 0, 128, -23, "spiral-8x16x128x2x1over2")
Tab29@global:i = ftgen(29, 0, 4096, 10, 1)

// XQuadScanned 1.0 by Giorgio Zucco (2011-2012),a Scanned synthesizer
// Csound5 plugin M4L
// Copyright (c) 2012 Giorgio Zucco,some rights reserved.

// Header
// kr     = 4410

seed 0

turnon 99            // voices
// tuning
gtemp@global:i = ftgen(101, 0, 64, -2, 12, 2, 261.626, 60, 1, 1.059463, 1.1224619, 1.1892069, 1.2599207, 1.33483924, 1.414213, 1.4983063, 1.5874001, 1.6817917, 1.7817962, 1.8877471, 2)
gtemp = ftgen(102, 0, 64, -2, 24, 2, 261.626, 60, 1, 1.0293022, 1.059463, 1.0905076, 1.1224619, 1.1553525, 1.1892069, 1.2240532, 1.2599207, 1.2968391, 1.33483924, 1.3739531, 1.414213, 1.4556525, 1.4983063, 1.54221, 1.5874001, 1.6339145, 1.6817917, 1.73107, 1.7817962, 1.8340067, 1.8877471, 1.9430623, 2)
gtemp = ftgen(103, 0, 64, -2, 10, 2, 261.626, 60, 1, 1.0717734, 1.148698, 1.2311444, 1.3195079, 1.4142135, 1.5157165, 1.6245047, 1.7411011, 1.8660659, 2)
gtemp = ftgen(104, 0, 64, -2, 8, 2, 261.626, 60, 1, 1.125, 1.265625, 1.3333333333333333333333333333333, 1.5, 1.6875, 1.8984375, 2)
gtemp = ftgen(105, 0, 64, -2, 36, 2, 261.626, 60, 1, 1.0194406, 1.0392591, 1.059463, 1.0800596, 1.1010566, 1.1224618, 1.1442831, 1.1665286, 1.1892067, 1.2123255, 1.2358939, 1.2599204, 1.284414, 1.3093838, 1.334839, 1.3607891, 1.3872436, 1.4142125, 1.4417056, 1.4697332, 1.4983057, 1.5274337, 1.5571279, 1.5873994, 1.6182594, 1.6497193, 1.6817909, 1.7144859, 1.7478165, 1.7817951, 1.8164343, 1.8517469, 1.8877459, 1.9244448, 1.9618572, 2)
gtemp = ftgen(106, 0, 16, -2, 12, 2, 261.626, 60, 1, 1.111111111, 1.142857143, 1.25, 1.285714286, 1.388888889, 1.428571429, 1.5, 1.607142857, 1.666666667, 1.714285714, 1.928571429)
gtemp = ftgen(107, 0, 64, -2, 36, 2, 30.5, 24, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36)
gtemp = ftgen(108, 0, 64, -2, 7, 2, 261.626, 60, 1, 1.125, 1.265625, 1.423828125, 1.5, 1.6875, 1.8984375, 2)
gtemp = ftgen(109, 0, 64, -2, 7, 2, 261.626, 60, 1, 1.125, 1.25, 1.3333333333333333333333333333333, 1.5, 1.6666666666666666666666666666667, 1.875, 2)
gtemp = ftgen(110, 0, 64, -2, 5, 2, 261.626, 60, 1, 1.125, 1.25, 1.5, 1.6666666666666666666666666666667)
gtemp = ftgen(111, 0, 64, -2, 13, 3, 261.626, 60, 1.08, 1.1904761904761904761904761904762, 1.2857142857142857142857142857143, 1.4, 1.5306122448979591836734693877551, 1.6666666666666666666666666666667, 1.8, 1.96, 2.1428571428571428571428571428571, 2.3333333333333333333333333333333, 2.52, 2.7777777777777777777777777777778, 3)
gtemp = ftgen(112, 0, 64, -2, 23, 2, 261.626, 60, 1.0000, 1.0404, 1.0813, 1.1226, 1.1644, 1.2066, 1.2493, 1.2925, 1.3361, 1.3802, 1.4248, 1.4699, 1.5155, 1.5616, 1.6082, 1.6553, 1.7030, 1.7511, 1.7998, 1.8490, 1.8988, 1.9491, 2.0000) // Narsing
gtemp = ftgen(113, 0, 64, -2, 22, 2, 261.626, 60, 1, 1.0534979423868312757201646090535, 1.0666666666666666666666666666667, 1.1111111111111111111111111111111, 1.125, 1.1851851851851851851851851851852, 1.2, 1.25, 1.265625, 1.3333333333333333333333333333333, 1.35, 1.40625, 1.423828125, 1.5, 1.5802469135802469135802469135802, 1.6, 1.6666666666666666666666666666667, 1.6875, 1.7777777777777777777777777777778, 1.8, 1.875, 1.8984375) // indian
gtemp = ftgen(114, 0, 64, -2, 19, 2.25, 261.626, 60, 1, 1.05, 1.09375, 1.1428571428571428571428571428571, 1.2, 1.25, 1.3125, 1.3714285714285714285714285714286, 1.4285714285714285714285714285714, 1.5, 1.575, 1.6666666666666666666666666666667, 1.7142857142857142857142857142857, 1.8, 1.875, 1.96875, 2.0571428571428571428571428571429, 2.1428571428571428571428571428571, 2.25)

connect "scanned", "scan_outL", "reverbx", "rev_outL" // left
connect "scanned", "scan_outR", "reverbx", "rev_outR" // right

alwayson "reverbx"

// resonators opcodes
opcode Chladni_plates(sig:a, kpitch:k, kq:k):a

  // [1, 1.72581, 5.80645, 7.41935, 13.91935] ratios

  a1:a = mode(sig, 1, kq)
  a2:a = mode(sig, kpitch * 1.72581, kq)
  a3:a = mode(sig, kpitch * 5.80645, kq)
  a4:a = mode(sig, kpitch * 7.41935, kq)
  a5:a = mode(sig, kpitch * 13.91935, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Tibetan_bowl(sig:a, kpitch:k, kq:k):a

  // [1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99 ratios

  a1:a = mode(sig, kpitch * 1, kq)
  a2:a = mode(sig, kpitch * 2.77828, kq)
  a3:a = mode(sig, kpitch * 5.18099, kq)
  a4:a = mode(sig, kpitch * 8.16289, kq)
  a5:a = mode(sig, kpitch * 11.66063, kq)
  a6:a = mode(sig, kpitch * 15.63801, kq)
  a7:a = mode(sig, kpitch * 19.99, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6, a7)

  aout:a = asum

  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Tibetan_bowl2(sig:a, kpitch:k, kq:k):a

  // [1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027] ratios

  a1:a = mode(sig, kpitch * 1, kq)
  a2:a = mode(sig, kpitch * 2.66242, kq)
  a3:a = mode(sig, kpitch * 4.83757, kq)
  a4:a = mode(sig, kpitch * 7.51592, kq)
  a5:a = mode(sig, kpitch * 10.64012, kq)
  a6:a = mode(sig, kpitch * 14.21019, kq)
  a7:a = mode(sig, kpitch * 18.14027, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6, a7)

  aout:a = asum

  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Tibetan_bowl3(sig:a, kpitch:k, kq:k):a

  // [1, 2.76515, 5.12121, 7.80681, 10.78409] ratios

  a1:a = mode(sig, kpitch * 1, kq)
  a2:a = mode(sig, kpitch * 2.76515, kq)
  a3:a = mode(sig, kpitch * 5.12121, kq)
  a4:a = mode(sig, kpitch * 7.80681, kq)
  a5:a = mode(sig, kpitch * 10.78409, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5)

  aout:a = asum

  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Small_Handbell(sig:a, kpitch:k, kq:k):a

  // [ 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, 2.5224085365854,

  // 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, 4.5689024390244,

  // 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, 5.9094512195122,

  // 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, 7.3188262195122,

  // 7.5551829268293 ] ratios

  a1:a = mode(sig, kpitch * 1, kq)
  a2:a = mode(sig, kpitch * 1.0019054878049, kq)
  a3:a = mode(sig, kpitch * 1.7936737804878, kq)
  a4:a = mode(sig, kpitch * 1.8009908536585, kq)
  a5:a = mode(sig, kpitch * 2.5201981707317, kq)
  a6:a = mode(sig, kpitch * 2.5224085365854, kq)
  a7:a = mode(sig, kpitch * 2.9907012195122, kq)
  a8:a = mode(sig, kpitch * 2.9940548780488, kq)
  a9:a = mode(sig, kpitch * 3.7855182926829, kq)
  a10:a = mode(sig, kpitch * 3.8061737804878, kq)
  a11:a = mode(sig, kpitch * 4.5689024390244, kq)
  a12:a = mode(sig, kpitch * 4.5754573170732, kq)
  a13:a = mode(sig, kpitch * 5.0296493902439, kq)
  a14:a = mode(sig, kpitch * 5.0455030487805, kq)
  a15:a = mode(sig, kpitch * 6.0759908536585, kq)
  a16:a = mode(sig, kpitch * 5.9094512195122, kq)
  a17:a = mode(sig, kpitch * 6.4124237804878, kq)
  a18:a = mode(sig, kpitch * 6.4430640243902, kq)
  a19:a = mode(sig, kpitch * 7.0826219512195, kq)
  a20:a = mode(sig, kpitch * 7.0923780487805, kq)
  a21:a = mode(sig, kpitch * 7.3188262195122, kq)
  a22:a = mode(sig, kpitch * 7.5551829268293, kq)

  aout:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11 + a12 + a13 + a14 + a15 + a16 + a17 + a18 + a19 + a20 + a21 + a22 + a22)

  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Spinel_sphere(sig:a, kpitch:k, kq:k):a

  // [ 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455,

  // 1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113,

  // 2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294,

  // 2.2905090816065, 2.3331798413917, 0, 2.4567715528268, 2.4925556408289, 2.5661806088514,

  // 2.6055768738808, 2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043 ] ratios

  a1:a = mode(sig, kpitch * 1, kq)
  a2:a = mode(sig, kpitch * 1.026513174725, kq)
  a3:a = mode(sig, kpitch * 1.4224916858532, kq)
  a4:a = mode(sig, kpitch * 1.4478690202098, kq)
  a5:a = mode(sig, kpitch * 1.4661959580455, kq)
  a6:a = mode(sig, kpitch * 1.499452545408, kq)
  a7:a = mode(sig, kpitch * 1.7891839345101, kq)
  a8:a = mode(sig, kpitch * 1.8768994627782, kq)
  a9:a = mode(sig, kpitch * 1.9645945254541, kq)
  a10:a = mode(sig, kpitch * 1.9786543873113, kq)
  a11:a = mode(sig, kpitch * 2.0334612432847, kq)
  a12:a = mode(sig, kpitch * 2.1452852391916, kq)
  a13:a = mode(sig, kpitch * 2.1561524686621, kq)
  a14:a = mode(sig, kpitch * 2.2533435661294, kq)
  a15:a = mode(sig, kpitch * 2.2905090816065, kq)
  a16:a = mode(sig, kpitch * 2.3331798413917, kq)
  // a17 mode  asig,kpitch*0,kq
  a18:a = mode(sig, kpitch * 2.4567715528268, kq)
  a19:a = mode(sig, kpitch * 2.4925556408289, kq)
  a20:a = mode(sig, kpitch * 2.5661806088514, kq)
  a21:a = mode(sig, kpitch * 2.6055768738808, kq)
  a22:a = mode(sig, kpitch * 2.6692760296751, kq)
  a23:a = mode(sig, kpitch * 2.7140956766436, kq)

  a24:a = mode(sig, kpitch * 2.7543617293425, kq)

  a25:a = mode(sig, kpitch * 2.7710411870043, kq)

  aout:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11 + a12 + a13 + a14 + a15 + a16 + a18 + a19 + a20 + a21 + a22 + a22 + a23 + a24 + a25)

  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Vibraphone1(sig:a, kpitch:k, kq:k):a

  // [1, 3.984, 10.668, 17.979, 23.679, 33.642]

  a1:a = mode(sig, kpitch * 1, kq)
  a2:a = mode(sig, kpitch * 3.984, kq)
  a3:a = mode(sig, kpitch * 10.668, kq)
  a4:a = mode(sig, kpitch * 17.979, kq)
  a5:a = mode(sig, kpitch * 23.679, kq)
  a6:a = mode(sig, kpitch * 33.642, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6)

  aout:a = asum

  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Vibraphone2(sig:a, kpitch:k, kq:k):a

  // [1, 3.997, 9.469, 15.566, 20.863, 29.440]

  a1:a = mode(sig, kpitch * 1, kq)
  a2:a = mode(sig, kpitch * 3.997, kq)
  a3:a = mode(sig, kpitch * 9.469, kq)
  a4:a = mode(sig, kpitch * 15.566, kq)
  a5:a = mode(sig, kpitch * 20.863, kq)
  a6:a = mode(sig, kpitch * 29.440, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6)

  aout:a = asum

  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Wine_Glass(sig:a, kpitch:k, kq:k):a

  // [1, 2.32, 4.25, 6.63, 9.38]

  a1:a = mode(sig, kpitch * 1, kq)
  a2:a = mode(sig, kpitch * 2.32, kq)
  a3:a = mode(sig, kpitch * 4.25, kq)
  a4:a = mode(sig, kpitch * 6.63, kq)
  a5:a = mode(sig, kpitch * 9.38, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5)

  aout:a = asum

  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Membrane(sig:a, kpitch:k, kq:k):a

  a1:a = mode(sig, kpitch * 1, kq)
  a2:a = mode(sig, kpitch * 1.59334, kq)
  a3:a = mode(sig, kpitch * 2.13555, kq)
  a4:a = mode(sig, kpitch * 2.65307, kq)
  a5:a = mode(sig, kpitch * 2.29542, kq)
  a6:a = mode(sig, kpitch * 2.9173, kq)
  a7:a = mode(sig, kpitch * 3.50015, kq)
  a8:a = mode(sig, kpitch * 4.05893, kq)
  a9:a = mode(sig, kpitch * 3.59848, kq)
  a10:a = mode(sig, kpitch * 4.23044, kq)
  a11:a = mode(sig, kpitch * 4.83189, kq)
  a12:a = mode(sig, kpitch * 5.41212, kq)
  a13:a = mode(sig, kpitch * 4.90328, kq)
  a14:a = mode(sig, kpitch * 5.5404, kq)
  a15:a = mode(sig, kpitch * 6.15261, kq)
  a16:a = mode(sig, kpitch * 6.74621, kq)

  aout:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11 + a12 + a13 + a14 + a15 + a16) / 15

  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// Dahina tabla
// [1, 2.89, 4.95, 6.99, 8.01, 9.02]

opcode Dahina_tabla(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 2.89
  freq3:k = 4.95
  freq4:k = 6.99
  freq5:k = 8.01
  freq6:k = 9.02

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)
  a6:a = mode(sig, kpitch * freq6, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// Bayan tabla
// [1, 2.0, 3.01, 4.01, 4.69, 5.63]

opcode Bayan_tabla(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 2.0
  freq3:k = 3.01
  freq4:k = 4.01
  freq5:k = 4.69
  freq6:k = 5.63

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)
  a6:a = mode(sig, kpitch * freq6, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// Red Cedar wood plate
// [1, 1.47, 2.09, 2.56]

opcode Red_Cedar(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 1.47
  freq3:k = 2.09
  freq4:k = 2.56

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)

  asum:a = sum:a(a1, a2, a3, a4)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// Redwood wood plate
// [1, 1.47, 2.11, 2.57]

opcode Redwood(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 1.47
  freq3:k = 2.11
  freq4:k = 2.57

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)

  asum:a = sum:a(a1, a2, a3, a4)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// Douglas Fir wood plate
// [1, 1.42, 2.11, 2.47]

opcode Douglas_Fir_wood(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 1.42
  freq3:k = 2.11
  freq4:k = 2.47

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)

  asum:a = sum:a(a1, a2, a3, a4)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// uniform wooden bar
// [1, 2.572, 4.644, 6.984, 9.723]

opcode Wooden_bar(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 2.572
  freq3:k = 4.644
  freq4:k = 6.984
  freq5:k = 9.723

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// uniform aluminum bar
// [1, 2.756, 5.423, 8.988, 13.448, 18.680]

opcode Aluminum_bar(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 2.756
  freq3:k = 5.423
  freq4:k = 8.988
  freq5:k = 13.448
  freq6:k = 18.680

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)
  a6:a = mode(sig, kpitch * freq6, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// Xylophone
// [1, 3.932, 9.538, 16.688, 24.566, 31.147]

opcode Xylophone(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 3.932
  freq3:k = 9.538
  freq4:k = 16.688
  freq5:k = 24.566
  freq6:k = 31.147

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)
  a6:a = mode(sig, kpitch * freq6, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// jegogan bars

// 1    2.7   5.2     8.4    12.2

opcode Jegogan_bars(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 2.7
  freq3:k = 5.2
  freq4:k = 8.4
  freq5:k = 12.2

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// 0.22

opcode Chime_tube1(sig:a, kpitch:k, kq:k):a

  freq1:k = 0.22
  freq2:k = 0.61
  freq3:k = 1.21
  freq4:k = 2
  freq5:k = 2.99
  freq6:k = 4.17
  freq7:k = 5.56
  freq8:k = 7.14

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)
  a6:a = mode(sig, kpitch * freq6, kq)
  a7:a = mode(sig, kpitch * freq7, kq)
  a8:a = mode(sig, kpitch * freq8, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Chime_tube2(sig:a, kpitch:k, kq:k):a

  freq1:k = 0.24
  freq2:k = 0.64
  freq3:k = 1.23
  freq4:k = 2
  freq5:k = 2.91
  freq6:k = 3.96
  freq7:k = 5.12
  freq8:k = 6.37

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)
  a6:a = mode(sig, kpitch * freq6, kq)
  a7:a = mode(sig, kpitch * freq7, kq)
  a8:a = mode(sig, kpitch * freq8, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Chime_tube3(sig:a, kpitch:k, kq:k):a

  freq1:k = 0.24
  freq2:k = 0.63
  freq3:k = 1.22
  freq4:k = 2
  freq5:k = 2.93
  freq6:k = 4.01
  freq7:k = 5.21
  freq8:k = 6.50

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)
  a6:a = mode(sig, kpitch * freq6, kq)
  a7:a = mode(sig, kpitch * freq7, kq)
  a8:a = mode(sig, kpitch * freq8, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Chime_tube4(sig:a, kpitch:k, kq:k):a

  freq1:k = 0.5
  freq2:k = 1
  freq3:k = 1.2
  freq4:k = 2
  freq5:k = 2.5
  freq6:k = 3
  freq7:k = 4
  freq8:k = 5.33
  freq9:k = 6.67

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)
  a6:a = mode(sig, kpitch * freq6, kq)
  a7:a = mode(sig, kpitch * freq7, kq)
  a8:a = mode(sig, kpitch * freq8, kq)
  a9:a = mode(sig, kpitch * freq9, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8, a9)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

// [ 1, 3.2, 6.23, 6.27, 9.92, 14.15] ratios

opcode Pot_lit(sig:a, kpitch:k, kq:k):a

  freq1:k = 1
  freq2:k = 3.2
  freq3:k = 6.23
  freq4:k = 6.27
  freq5:k = 9.92
  freq6:k = 14.15

  a1:a = mode(sig, kpitch * freq1, kq)
  a2:a = mode(sig, kpitch * freq2, kq)
  a3:a = mode(sig, kpitch * freq3, kq)
  a4:a = mode(sig, kpitch * freq4, kq)
  a5:a = mode(sig, kpitch * freq5, kq)
  a6:a = mode(sig, kpitch * freq6, kq)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6)

  aout:a = asum
  out2:a = balance(aout, sig)

  xout out2          // write output

endop

opcode Stereo_chorus(a1:a, a2:a, depth:k, rate:k):(a, a)

  k1:k = randomi:k(0.01, depth, rate)
  del1:a = vdelay(a1, k1, 1000)

  k2:k = randomi:k(0.01, depth * 0.1, rate * 0.1)
  del2:a = vdelay(a2, k2, 1000)

  k3:k = randomi:k(0.01, depth * 0.2, rate * 0.2)
  del3:a = vdelay(a1, k3, 1000)

  k4:k = randomi:k(0.01, depth * 0.3, rate * 0.3)
  del4:a = vdelay(a2, k4, 1000)

  k5:k = randomi:k(0.01, depth * 0.4, rate * 0.4)
  del5:a = vdelay(a1, k5, 1000)

  k6:k = randomi:k(0.01, depth * 0.5, rate * 0.5)
  del6:a = vdelay(a2, k6, 1000)

  k7:k = randomi:k(0.01, depth * 0.6, rate * 0.6)
  del7:a = vdelay(a1, k7, 1000)

  k8:k = randomi:k(0.01, depth * 0.7, rate * 0.7)
  del8:a = vdelay(a2, k8, 1000)

  out1:a = (del1 + del2 + del3 + del4)
  out2:a = (del5 + del6 + del7 + del8)

  xout out1, out2

endop

opcode Phaser2x(sig1:a, sig2:a, rate:k, freq:k):(a, a)

  // al,ar   Phaser2x   asig1,asig2,krate,kmod

  PhQ:k = 0.5        // (range = .25 to 4 )

  klfo:k = lfo:k(0.5, rate)
  mod:k = freq * (1 + klfo) // (range = 200 to 8000)
  stages:i = 8       // ( range = 1 to 16 iorder)
  // kPhSep  = .4                   ;(range =  .25 a 4 )
  // kPhFdbk = .5                   ;(-.99 a .95)

  phs1:a = phaser2(sig1, mod, PhQ, stages, 2, 1, 0.4)
  phs2:a = phaser2(sig2, mod, PhQ, stages, 2, 1, 0.4)

  xout phs1, phs2    // write output

endop
instr 1999           // the end
  event_i "e", 0, 8
endin

instr scanned

  amp:i = 1 * p5 / 127
  ain:a = a(0)       // injection audio

  tuning:i = 101     // tuning
  freq:i = cpstuni(p4, tuning)

  bend:k init 0      // pitch bend

  att:i = 0.001      // att
  dec:i = 0.6        // dec
  sus:i = 0.6        // sus
  rel:i = 0.3        // rel
  rate:i = 0.02      // krate
  // kmass = 2
  // kstiff = .1
  centr:k = 0.1
  springs:i = 3      // springs
  mass:k init 2      // mass
  stiff:k init 0.01  // stiffness
  // kcentr chnget "centering"
  amplfo:k init 0.01 // amplfo
  cpslfo:k init 0.01 // cpslfo
  type:i = 0         // lfotype
  condfn:i = 50      // initial
  velf:i = 11111
  masf:i = 6666
  // ispgmtrxf  = 22222
  cntrf:i = 4444
  dampf:i = 5555
  traj:i = 20        // Trajectory
  traj2:i = 22       // Trajectory2
  traj3:i = 24       // Trajectory3
  traj4:i = 26       // Trajectory4
  kport:k init 0     // Portamento

  scanu condfn, rate, 6666, 22222, springs, 4444, 5555, mass, stiff, centr, -0.05, 0.1, 0.1, 0.1, 0, ain, 1, 1

  port2:k = portk(freq, kport)

  klfo:k = lfo:k(amplfo, cpslfo, type)

  // powoftwo(kbend)
  detune:k init 1    // Pitch
  bend init 0
  kadsr:k = madsr:k(att, dec, sus, rel)

  // four scanned trajectorys
  a1:a = scans(amp * kadsr, (port2 + klfo) + bend, traj, 1)
  a2:a = scans(amp * kadsr, ((port2 + klfo) * detune) + bend, traj2, 1)
  a3:a = scans(amp * kadsr, (port2 + klfo) + bend, traj3, 1)
  a4:a = scans(amp * kadsr, ((port2 + klfo) * detune) + bend, traj4, 1)
  // outputs
  left:a = a1 + a2   // left
  right:a = a3 + a4  // right

  // section filters
  selfilter:k init 0 // Filters
  cutoffx:k init 0   // Cutoff
  resox:k init 0.1   // reso

  cutoff:k = tonek(cutoffx, 10)
  reso:k = tonek(resox, 10)

  if selfilter=0 then // bypass

  filt1:a = left
  filt2:a = right
  elseif selfilter=1 then

  moog1:a = moogladder(left, cutoff, reso)
  moog2:a = moogladder(right, cutoff, reso)
  filt1 = balance(moog1, left)
  filt2 = balance(moog2, right)
  elseif selfilter=2 then

  st1:a = streson(left, cutoff / 10, 0.7)
  st2:a = streson(right, cutoff / 10, 0.7)
  filt1 = balance(st1, left)
  filt2 = balance(st2, right)
  elseif selfilter=3 then

  bubp1:a = butterbp(left, cutoff / 2, reso * 3000)
  bubp2:a = butterbp(right, cutoff / 2, reso * 3000)
  filt1 = balance(bubp1, left)
  filt2 = balance(bubp2, right)
  elseif selfilter=4 then

  wg1:a = wguide2(left, reso * 100, reso * 1000, cutoff / 2, cutoff / 3, 0.1, 0.1)
  wg2:a = wguide2(right, reso * 100, reso * 1000, cutoff / 2, cutoff / 3, 0.1, 0.1)
  filt1 = balance(wg1, left)
  filt2 = balance(wg2, right)
  elseif selfilter=5 then

  bulp1:a = butterlp(left, cutoff)
  bulp2:a = butterlp(right, cutoff)
  filt1 = balance(bulp1, left)
  filt2 = balance(bulp2, right)
  elseif selfilter=6 then

  ahp:a, alp:a, abp:a, notch1:a statevar left, cutoff * 2, reso * 2, 100
  ahp, alp, abp, notch2:a statevar right, cutoff * 2, reso * 2, 100
  filt1 = balance(notch1, left)
  filt2 = balance(notch2, right)
  elseif selfilter=7 then

  fof1:a = fofilter(left, cutoff / 10, reso / 1000, reso / 100)
  afof2:a = fofilter(right, cutoff / 10, reso / 1000, reso / 100)
  filt1 = balance(fof1, left)
  filt2 = balance(afof2, right)

  elseif selfilter=8 then
  buhp1:a = butterhp(left, cutoff * 0.5)
  buhp2:a = butterhp(right, cutoff * 0.5)
  filt1 = balance(buhp1, left)
  filt2 = balance(buhp2, right)

  // resonators
  elseif selfilter=9 then
  filt1 = Membrane(left, cutoff * 0.05, reso * 100)
  filt2 = Membrane(right, cutoff * 0.05, reso * 100)
  elseif selfilter=10 then
  filt1 = Chime_tube2(left, cutoff * 0.08, reso * 100)
  filt2 = Chime_tube2(right, cutoff * 0.08, reso * 100)
  elseif selfilter=11 then
  filt1 = Jegogan_bars(left, cutoff * 0.05, reso * 100)
  filt2 = Jegogan_bars(right, cutoff * 0.05, reso * 100)
  elseif selfilter=12 then
  filt1 = Aluminum_bar(left, cutoff * 0.03, reso * 100)
  filt2 = Aluminum_bar(right, cutoff * 0.03, reso * 100)
  elseif selfilter=13 then
  filt1 = Redwood(left, cutoff * 0.1, reso * 100)
  filt2 = Redwood(right, cutoff * 0.1, reso * 100)
  elseif selfilter=14 then
  filt1 = Dahina_tabla(left, cutoff * 0.07, reso * 100)
  filt2 = Dahina_tabla(right, cutoff * 0.07, reso * 100)
  elseif selfilter=15 then
  filt1 = Wine_Glass(left, cutoff * 0.05, reso * 100)
  filt2 = Wine_Glass(right, cutoff * 0.05, reso * 100)
  elseif selfilter=16 then
  filt1 = Vibraphone1(left, cutoff * 0.01, reso * 100)
  filt2 = Vibraphone1(right, cutoff * 0.01, reso * 100)
  elseif selfilter=17 then
  filt1 = Spinel_sphere(left, cutoff * 0.1, reso * 100)
  filt2 = Spinel_sphere(right, cutoff * 0.1, reso * 100)
  elseif selfilter=18 then
  filt1 = Small_Handbell(left, cutoff * 0.06, reso * 100)
  filt2 = Small_Handbell(right, cutoff * 0.06, reso * 100)
  elseif selfilter=19 then
  filt1 = Tibetan_bowl(left, cutoff * 0.03, reso * 100)
  filt2 = Tibetan_bowl(right, cutoff * 0.03, reso * 100)
  endif
  // section multifx
  fx1rt:k init 0.1   // fxrate
  fx2dt:k init 100   // fxdepth
  multifx:k init 0   // Multi effects
  drywet:k init 0    // Effects level

  fxrate:k = tonek(fx1rt, 10)
  fxdepth:k = tonek(fx2dt, 10)

  if multifx=0 then  // bypass

  fxL:a = filt1
  fxR:a = filt2
  elseif multifx=1 then

  cho1:a, cho2:a Stereo_chorus filt1, filt2, fxdepth / 100, fxrate
  fxL = filt1 * (1 - drywet) + cho1 * drywet
  fxR = filt2 * (1 - drywet) + cho2 * drywet
  elseif multifx=2 then

  delfl1:a = oscili:a(fxdepth / 10000, fxrate / 2000, 29)
  delfl2:a = oscili:a(fxdepth / 10000, fxrate / 1700, 29)
  delfl3:a = oscili:a(fxdepth / 10000, fxrate / 1400, 29)
  delfl4:a = oscili:a(fxdepth / 10000, fxrate / 1000, 29)
  feedfl:k = 0.5     // feedback
  fl1:a = flanger(filt1, delfl1, feedfl)
  fl2:a = flanger(filt2, delfl2, feedfl)
  fl3:a = flanger(filt1, delfl3, feedfl)
  fl4:a = flanger(filt2, delfl4, feedfl)
  fxL = filt1 * (1 - drywet) + (fl1 + fl3) * drywet
  fxR = filt2 * (1 - drywet) + (fl2 + fl4) * drywet
  elseif multifx=3 then

  ringmod:a = oscili:a(fxdepth / 1000, fxrate * 200, 29, -1)
  fxL = filt1 * ringmod
  fxR = filt2 * ringmod
  elseif multifx=4 then

  kpan:k = oscili:k(1, fxrate, 29)
  fxL, fxR pan2 (filt1 + filt2), kpan
  elseif multifx=5 then

  kpan = randomi:k(0, 1, fxrate)
  fxL, fxR pan2 (filt1 + filt2), kpan

  elseif multifx=6 then

  phl:a, phr:a Phaser2x filt1, filt2, fxrate * 0.5, fxdepth * 4
  fxL = filt1 * (1 - drywet) + phl * drywet
  fxR = filt2 * (1 - drywet) + phr * drywet
  // ;al,ar   Phaser2x   asig1,asig2,krate,kmod

  elseif multifx=7 then
  comb1:a = vcomb(filt1, fxdepth * 0.01, 0.1 + i(fxrate) * 0.01, 1, 1)
  comb2:a = vcomb(filt1, fxdepth * 0.01, 0.1 + i(fxrate) * 0.01, 1, 1)
  fxL = filt1 * (1 - drywet) + (comb1 * drywet) * 0.5
  fxR = filt2 * (1 - drywet) + (comb2 * drywet) * 0.5
  endif
  out1:a = clip(fxL, 0, 0.9)
  out2:a = clip(fxR, 0, 0.9)
  outs (out1 * kadsr) * 0.83, (out2 * kadsr) * 0.83

  outleta "scan_outL", out1 // bus uscita
  outleta "scan_outR", out2

endin

instr reverbx

  revlvl:k init 0.4  // reverb
  size:k init 0.8    // room
  filt:k init 8000   // revfilt

  a1:a = inleta("rev_outL") // segnale ingresso da instr scanned
  a2:a = inleta("rev_outR")
  onoff:k init 1     // On

  al:a, ar:a reverbsc a1, a2, size, filt, sr, 0.2, 0

  sigld:a = dcblock(al)
  sigrd:a = dcblock(ar)

  if onoff=1 then

  sigl:a = clip(sigld, 2, 0.9)
  sigr:a = clip(sigrd, 2, 0.9)

  elseif onoff=0 then

  sigl = a1 * 0
  sigr = a2 * 0
  endif
  outs (sigl * revlvl) * 0.83, (sigr * revlvl) * 0.83

endin

instr 99

  voices:k init 1    // Voices
  kinstr:k init 1
  kactive:k = active:k(kinstr)
  if kactive > voices then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds
// scanu

// Initial Condition/State

// Initial Masses
// f22222     0 128 -7 1 128 1
// f22222    0 128 -7 1 128 0
// f22222   0 128 -7 0 128 1
// f22222  0 128 -7 0 64 1 64 0

// Spring matrices
// f3333 0 16384 -23 "string-128"
// f3333 0 16384 -2 "circularstring-128"
// f3333 0 16384 -2 "grid-128x8"
// f3333 0 16384 -2 "cylinder-128x8"
// f3333 0 16384 -2 "torus-128x8"
// f3333 0 16384 -23 "full-128"

// spring cylinder grid torus circular

// Centering Force

// Damping
// Initial Velocity
// f6666 0 128 -7 0 128 0

// Trajectory

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "scanned" 0   0.57 48 100
i "scanned" 0.6 0.57 55 80
i "scanned" 1.2 0.57 60 90
i "scanned" 1.8 0.57 63 85
i "scanned" 2.4 0.57 67 95
i "scanned" 3   0.57 72 110
i "scanned" 3.6 0.57 70 90
i "scanned" 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
