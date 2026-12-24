<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-bowls-and-plates-modern.csd: Bowls, Plates and Bars
// Giorgio Zucco. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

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

  xout out2  // write output

endop

instr 1

  a1:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  a2:a = a1
  reso:k init 19 // Object: 0 membrane to 21 bowls, 0 to 21
  reso = int(reso)
  damp:k init 300 // Resonance, 10 to 2000

  frq:k init 220 // Pitch, 60 to 1000

  if (reso == 0) kgoto Membrane
  if (reso == 1) kgoto Chimetube1
  if (reso == 2) kgoto Chimetube2
  if (reso == 3) kgoto Chimetube3
  if (reso == 4) kgoto Chimetube4
  if (reso == 5) kgoto Potlit
  if (reso == 6) kgoto Jegoganbars
  if (reso == 7) kgoto Aluminumbar
  if (reso == 8) kgoto Woodenbar
  if (reso == 9) kgoto DouglasFirwood
  if (reso == 10) kgoto Redwood
  if (reso == 11) kgoto RedCedar
  if (reso == 12) kgoto Bayantabla
  if (reso == 13) kgoto Dahinatabla
  if (reso == 14) kgoto WineGlass
  if (reso == 15) kgoto Vibraphone1
  if (reso == 16) kgoto Vibraphone2
  if (reso == 17) kgoto Spinelsphere
  if (reso == 18) kgoto SmallHandbell
  if (reso == 19) kgoto Tibetanbowl
  if (reso == 20) kgoto Tibetanbowl2
  if (reso == 21) kgoto Tibetanbowl3

Membrane:

  filt1:a = Membrane(a1, frq, damp)
  filt2:a = Membrane(a2, frq, damp)
  kgoto output

Chimetube1:
  filt1 = Chime_tube1(a1, frq, damp)
  filt2 = Chime_tube1(a2, frq, damp)
  kgoto output

Chimetube2:
  filt1 = Chime_tube2(a1, frq, damp)
  filt2 = Chime_tube2(a2, frq, damp)
  kgoto output

Chimetube3:
  filt1 = Chime_tube3(a1, frq, damp)
  filt2 = Chime_tube3(a2, frq, damp)
  kgoto output

Chimetube4:
  filt1 = Chime_tube4(a1, frq, damp)
  filt2 = Chime_tube4(a2, frq, damp)
  kgoto output

Potlit:
  filt1 = Pot_lit(a1, frq * 0.8, damp)
  filt2 = Pot_lit(a2, frq * 0.8, damp)
  kgoto output

Jegoganbars:
  filt1 = Jegogan_bars(a1, frq, damp)
  filt2 = Jegogan_bars(a2, frq, damp)
  kgoto output

Aluminumbar:
  filt1 = Aluminum_bar(a1, frq * 0.6, damp)
  filt2 = Aluminum_bar(a2, frq * 0.6, damp)
  kgoto output

Woodenbar:
  filt1 = Wooden_bar(a1, frq, damp)
  filt2 = Wooden_bar(a2, frq, damp)
  kgoto output

DouglasFirwood:
  filt1 = Douglas_Fir_wood(a1, frq, damp)
  filt2 = Douglas_Fir_wood(a2, frq, damp)
  kgoto output

Redwood:
  filt1 = Redwood(a1, frq, damp)
  filt2 = Redwood(a2, frq, damp)
  kgoto output

RedCedar:
  filt1 = Red_Cedar(a1, frq, damp)
  filt2 = Red_Cedar(a2, frq, damp)
  kgoto output

Bayantabla:
  filt1 = Bayan_tabla(a1, frq, damp)
  filt2 = Bayan_tabla(a2, frq, damp)
  kgoto output

Dahinatabla:
  filt1 = Dahina_tabla(a1, frq, damp)
  filt2 = Dahina_tabla(a2, frq, damp)
  kgoto output

WineGlass:
  filt1 = Wine_Glass(a1, frq, damp)
  filt2 = Wine_Glass(a2, frq, damp)
  kgoto output

Vibraphone1:
  filt1 = Vibraphone1(a1, frq * 0.3, damp)
  filt2 = Vibraphone1(a2, frq * 0.3, damp)
  kgoto output

Vibraphone2:
  filt1 = Vibraphone2(a1, frq * 0.3, damp)
  filt2 = Vibraphone2(a2, frq * 0.3, damp)
  kgoto output

Spinelsphere:
  filt1 = Spinel_sphere(a1, frq, damp)
  filt2 = Spinel_sphere(a2, frq, damp)
  kgoto output

SmallHandbell:
  filt1 = Small_Handbell(a1, frq, damp)
  filt2 = Small_Handbell(a2, frq, damp)
  kgoto output

Tibetanbowl:
  filt1 = Tibetan_bowl(a1, frq * 0.7, damp)
  filt2 = Tibetan_bowl(a2, frq * 0.7, damp)
  kgoto output

Tibetanbowl2:
  filt1 = Tibetan_bowl2(a1, frq * 0.7, damp)
  filt2 = Tibetan_bowl2(a2, frq * 0.7, damp)
  kgoto output

Tibetanbowl3:
  filt1 = Tibetan_bowl3(a1, frq * 0.7, damp)
  filt2 = Tibetan_bowl3(a2, frq * 0.7, damp)
  kgoto output

output:

  outs filt1 * 0.78, filt2 * 0.78
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
