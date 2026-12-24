<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-modal-bank-modern.csd: Twenty Objects to Strike
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// value_display_boxes    width | height | x | y

// sliders      min  | max | exp | type | disp | width | height | x | y
gkq@global:k init 500   // Q, 1 to 5000
grel@global:k init 0.1  // Release Time, 0.01 to 20

// counters     min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gtype@global:k init 0   // Type:, 0 to 20
// text boxes       type | font | size | width | height | x | y

// text boxes            type | font | size | width | height | x |  y

opcode dahina(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.89
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.95
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 6.99
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 8.01
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 9.02
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 6
  clear mix
endop

opcode banyan(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.0
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3.01
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.01
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.69
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5.63
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 6
  clear mix
endop

opcode xylophone(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3.932
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 9.538
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 16.688
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 24.566
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 31.147
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 6
  clear mix
endop

opcode tibetan_bowl_180(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.77828
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5.18099
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 8.16289
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 11.66063
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 15.63801
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 19.99
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 7
  clear mix
endop

opcode spinel_sphere(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.026513174725
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.4224916858532
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.4478690202098
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.4661959580455
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.499452545408
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.7891839345101
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.8768994627782
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.9645945254541
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.9786543873113
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.0334612432847
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.1452852391916
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.1561524686621
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.2533435661294
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.2905090816065
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.3331798413917
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.4567715528268
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.4925556408289
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.5661806088514
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.6055768738808
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.6692760296751
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.7140956766436
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.7543617293425
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.7710411870043
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 24
  clear mix
endop

opcode pot_lid(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3.2
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 6.23
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 6.27
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 9.92
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 14.15
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 6
  clear mix
endop

opcode red_cedar_wood_plate(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.47
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.09
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.56
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 4
  clear mix
endop

opcode tubular_bell(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 272 / 437
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 538 / 437
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 874 / 437
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1281 / 437
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1755 / 437
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2264 / 437
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2813 / 437
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3389 / 437
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4822 / 437
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5255 / 437
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 10
  clear mix
endop

opcode redwood_wood_plate(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.47
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.11
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.57
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 4
  clear mix
endop

opcode douglas_fir_wood_plate(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.42
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.11
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.47
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 4
  clear mix
endop

opcode uniform_wooden_bar(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.572
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.644
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 6.984
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 9.723
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 12
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 6
  clear mix
endop

opcode uniform_aluminium_bar(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.756
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5.423
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 8.988
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 13.448
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 18.680
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 6
  clear mix
endop

opcode vibraphone_1(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3.984
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 10.668
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 17.979
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 23.679
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 33.642
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 6
  clear mix
endop

opcode vibraphone_2(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3.997
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 9.469
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 15.566
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 20.863
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 29.440
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 6
  clear mix
endop

opcode chalandi_plates(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.72581
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5.80645
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 7.41935
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 13.91935
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 5
  clear mix
endop

opcode tibetan_bowl_152(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.66242
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.83757
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 7.51592
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 10.64012
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 14.21019
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 18.14027
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 7
  clear mix
endop

opcode tibetan_bowl_140(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.76515
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5.12121
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 7.80681
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 10.78409
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 5
  clear mix
endop

opcode wine_glass(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.32
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.25
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 6.63
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 9.38
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 5
  clear mix
endop

opcode small_hand_bell(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.0019054878049
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.7936737804878
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.8009908536585
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.5201981707317
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.5224085365854
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.9907012195122
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.9940548780488
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3.7855182926829
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3.8061737804878
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.5689024390244
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.5754573170732
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5.0296493902439
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5.0455030487805
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 6.0759908536585
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5.9094512195122
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 6.4124237804878
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 6.4430640243902
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 7.0826219512195
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 7.0923780487805
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 7.3188262195122
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 7.5551829268293
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 22
  clear mix
endop

opcode albert_clock_bell(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 2.043260
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.482916
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.000000
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3.328848
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.761811
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.477056
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 0.612007
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.661295
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.002793
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.023776
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 0.254139
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.043916
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.032463
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.659438
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 4.775560
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 5.500494
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3.331014
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 0.809697
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.391301
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 0.254098
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1.901476
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 2.366563
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 22
  clear mix
endop

opcode wood_block(ain:a, basfrq:k, kq:k):a
  mix:a init 0

  frq:k = basfrq * 915 / 915
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1540 / 915
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 1863 / 915
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  frq = basfrq * 3112 / 915
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, kq)
  mix = mix + sig
  endif
  xout mix / 4
  clear mix
endop

instr 1
  filt:i = 6 + p5 * (13 - (6)) / 127
  cps:i = cpsmidinn(p4)
  sig:a = mpulse(1, 0)
  sig = butlp(sig, cpsoct(filt))
  type:i = i(gtype)
  if type == 0 then
  aout:a = dahina(sig, cps, gkq)
  elseif type == 1 then
  aout = banyan(sig, cps, gkq)
  elseif type == 2 then
  aout = xylophone(sig, cps, gkq)
  elseif type == 3 then
  aout = tibetan_bowl_180(sig, cps, gkq)
  elseif type == 4 then
  aout = spinel_sphere(sig, cps, gkq)
  elseif type == 5 then
  aout = pot_lid(sig, cps, gkq)
  elseif type == 6 then
  aout = red_cedar_wood_plate(sig, cps, gkq)
  elseif type == 7 then
  aout = tubular_bell(sig, cps, gkq)
  elseif type == 8 then
  aout = redwood_wood_plate(sig, cps, gkq)
  elseif type == 9 then
  aout = douglas_fir_wood_plate(sig, cps, gkq)
  elseif type == 10 then
  aout = uniform_wooden_bar(sig, cps, gkq)
  elseif type == 11 then
  aout = uniform_aluminium_bar(sig, cps, gkq)
  elseif type == 12 then
  aout = vibraphone_1(sig, cps, gkq)
  elseif type == 13 then
  aout = vibraphone_2(sig, cps, gkq)
  elseif type == 14 then
  aout = chalandi_plates(sig, cps, gkq)
  elseif type == 15 then
  aout = tibetan_bowl_152(sig, cps, gkq)
  elseif type == 16 then
  aout = tibetan_bowl_140(sig, cps, gkq)
  elseif type == 17 then
  aout = wine_glass(sig, cps, gkq)
  elseif type == 18 then
  aout = small_hand_bell(sig, cps, gkq)
  elseif type == 19 then
  aout = albert_clock_bell(sig, cps, gkq)
  elseif type == 20 then
  aout = wood_block(sig, cps, gkq)
  endif
  env:a = linsegr:a(1, i(grel), 0)
  outall aout * env
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
