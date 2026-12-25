<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-mapping-modern.csd: Mapping: Vocoder, Partials and Chance
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .5, .333, .25)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)

// PlayBack
instr 001
  dur:i = p3
  amp:i = ampdbfs(p4)
  pch:i = cpspch(p5)
  atk:i = p6   // ----------
  rel:i = p7   // ----------
  asn:i = p8   // ----------
  itim:i = p9  // time modulation value
  mod:k = p10  // pitch modulation value
  bln:i = p11  // balance
  fun:i = p12  // ----------

  ktim:k = line:k(0, itim, 1)
  a001:a = pvoc(ktim, mod, "perotin.pvc")
  a002:a = a001 * amp

  outs a002 * bln, a002 * (1 - bln)

endin

// Vocoder
instr 002
  dur:i = p3
  amp:i = ampdbfs(p4)
  pch:i = cpspch(p5)
  atk:i = p6   // band discrete quality
  rel:i = p7   // --------------
  asn:i = p8   // mode selection
  itim:i = p9  // time modulation value
  mod:k = p10  // --------------
  bln:i = p11  // balance
  fun:i = p12  // f-table number

  ktim:k = line:k(0, itim, 1)

  frq1:k, amp1:k pvread ktim, "perotin.pvc", atk
  frq2:k, amp2:k pvread ktim, "perotin.pvc", atk * 2
  frq3:k, amp3:k pvread ktim, "perotin.pvc", atk * 3
  frq4:k, amp4:k pvread ktim, "perotin.pvc", atk * 4
  frq5:k, amp5:k pvread ktim, "perotin.pvc", atk * 5
  frq6:k, amp6:k pvread ktim, "perotin.pvc", atk * 6
  frq7:k, amp7:k pvread ktim, "perotin.pvc", atk * 7
  frq8:k, amp8:k pvread ktim, "perotin.pvc", atk * 8
  frq9:k, amp9:k pvread ktim, "perotin.pvc", atk * 9
  frq10:k, amp10:k pvread ktim, "perotin.pvc", atk * 10
  frq11:k, amp11:k pvread ktim, "perotin.pvc", atk * 11
  frq12:k, amp12:k pvread ktim, "perotin.pvc", atk * 12
  frq13:k, amp13:k pvread ktim, "perotin.pvc", atk * 13
  frq14:k, amp14:k pvread ktim, "perotin.pvc", atk * 14
  frq15:k, amp15:k pvread ktim, "perotin.pvc", atk * 15
  frq16:k, amp16:k pvread ktim, "perotin.pvc", atk * 16

  if (asn == 1) igoto cross
  if (asn == 2) kgoto pitch
  if (asn == 3) kgoto noise

cross:
  a101:a = oscil:a(amp1 * amp, frq1, fun)
  a102:a = oscil:a(amp2 * amp, frq2, fun)
  a103:a = oscil:a(amp3 * amp, frq3, fun)
  a104:a = oscil:a(amp4 * amp, frq4, fun)
  a105:a = oscil:a(amp5 * amp, frq5, fun)
  a106:a = oscil:a(amp6 * amp, frq6, fun)
  a107:a = oscil:a(amp7 * amp, frq7, fun)
  a108:a = oscil:a(amp8 * amp, frq8, fun)
  a109:a = oscil:a(amp9 * amp, frq9, fun)
  a110:a = oscil:a(amp10 * amp, frq10, fun)
  a111:a = oscil:a(amp11 * amp, frq11, fun)
  a112:a = oscil:a(amp12 * amp, frq12, fun)
  a113:a = oscil:a(amp13 * amp, frq13, fun)
  a114:a = oscil:a(amp14 * amp, frq14, fun)
  a115:a = oscil:a(amp15 * amp, frq15, fun)
  a116:a = oscil:a(amp16 * amp, frq16, fun)
  kgoto conti

pitch:
  a101 = oscil:a(amp1 * amp, pch * 1, fun)
  a102 = oscil:a(amp2 * amp, pch * 2, fun)
  a103 = oscil:a(amp3 * amp, pch * 3, fun)
  a104 = oscil:a(amp4 * amp, pch * 4, fun)
  a105 = oscil:a(amp5 * amp, pch * 5, fun)
  a106 = oscil:a(amp6 * amp, pch * 6, fun)
  a107 = oscil:a(amp7 * amp, pch * 7, fun)
  a108 = oscil:a(amp8 * amp, pch * 8, fun)
  a109 = oscil:a(amp9 * amp, pch * 9, fun)
  a110 = oscil:a(amp10 * amp, pch * 10, fun)
  a111 = oscil:a(amp11 * amp, pch * 11, fun)
  a112 = oscil:a(amp12 * amp, pch * 12, fun)
  a113 = oscil:a(amp13 * amp, pch * 13, fun)
  a114 = oscil:a(amp14 * amp, pch * 14, fun)
  a115 = oscil:a(amp15 * amp, pch * 15, fun)
  a116 = oscil:a(amp16 * amp, pch * 16, fun)
  kgoto conti

noise:
  a101 = randh:a(amp1 * amp, pch * 1, fun)
  a102 = randh:a(amp2 * amp, pch * 2, fun)
  a103 = randh:a(amp3 * amp, pch * 3, fun)
  a104 = randh:a(amp4 * amp, pch * 4, fun)
  a105 = randh:a(amp5 * amp, pch * 5, fun)
  a106 = randh:a(amp6 * amp, pch * 6, fun)
  a107 = randh:a(amp7 * amp, pch * 7, fun)
  a108 = randh:a(amp8 * amp, pch * 8, fun)
  a109 = randh:a(amp9 * amp, pch * 9, fun)
  a110 = randh:a(amp10 * amp, pch * 10, fun)
  a111 = randh:a(amp11 * amp, pch * 11, fun)
  a112 = randh:a(amp12 * amp, pch * 12, fun)
  a113 = randh:a(amp13 * amp, pch * 13, fun)
  a114 = randh:a(amp14 * amp, pch * 14, fun)
  a115 = randh:a(amp15 * amp, pch * 15, fun)
  a116 = randh:a(amp16 * amp, pch * 16, fun)
  kgoto conti

conti:
  a001:a = a101 + a102 + a103 + a104 + a105 + a106 + a107 + a108 + a109 + a110 + a111 + a112 + a113 + a114 + a115 + a116

  outs a001 * bln, a001 * (1 - bln)

  asn = 0

endin

// Randam Sound
instr 003
  dur:i = p3
  amp:i = ampdbfs(p4)
  pch:i = cpspch(p5)
  atk:i = p6   // band discrete quality
  rel:i = p7   // noise frequency
  asn:i = p8   // mode selection
  tim:i = p9   // envelope selection
  mod:k = p10  // pitch modulation value
  bln:i = p11  // balance
  fun:i = p12  // f-table number

  krnd:k = randh:k(1, rel)

  if (asn == 1) igoto randa
  if (asn == 2) kgoto pitch

randa:
  a002:a = randh:a(krnd, rel)
  a001:a = pvoc(krnd * krnd, mod, "perotin.pvc")
  a004:a = a002 * a001 * amp

  if (tim == 1) igoto contn
  if (tim == 2) kgoto expnt

contn:
  kgoto conti

expnt:
  kexp:k = expon:k(9, dur / 2, 1)
  a004 = a004 * kexp
  kgoto conti

pitch:
  frq1:k, amp1:k pvread krnd * krnd, "perotin.pvc", atk
  frq2:k, amp2:k pvread krnd * krnd, "perotin.pvc", atk * 2
  frq3:k, amp3:k pvread krnd * krnd, "perotin.pvc", atk * 3
  frq4:k, amp4:k pvread krnd * krnd, "perotin.pvc", atk * 4
  frq5:k, amp5:k pvread krnd * krnd, "perotin.pvc", atk * 5
  frq6:k, amp6:k pvread krnd * krnd, "perotin.pvc", atk * 6
  frq7:k, amp7:k pvread krnd * krnd, "perotin.pvc", atk * 7
  frq8:k, amp8:k pvread krnd * krnd, "perotin.pvc", atk * 8
  frq9:k, amp9:k pvread krnd * krnd, "perotin.pvc", atk * 9
  frq10:k, amp10:k pvread krnd * krnd, "perotin.pvc", atk * 10
  frq11:k, amp11:k pvread krnd * krnd, "perotin.pvc", atk * 11
  frq12:k, amp12:k pvread krnd * krnd, "perotin.pvc", atk * 12
  frq13:k, amp13:k pvread krnd * krnd, "perotin.pvc", atk * 13
  frq14:k, amp14:k pvread krnd * krnd, "perotin.pvc", atk * 14
  frq15:k, amp15:k pvread krnd * krnd, "perotin.pvc", atk * 15
  frq16:k, amp16:k pvread krnd * krnd, "perotin.pvc", atk * 16

  a101:a = oscil:a(amp1 * amp, pch * 1, fun)
  a102:a = oscil:a(amp2 * amp, pch * 2, fun)
  a103:a = oscil:a(amp3 * amp, pch * 3, fun)
  a104:a = oscil:a(amp4 * amp, pch * 4, fun)
  a105:a = oscil:a(amp5 * amp, pch * 5, fun)
  a106:a = oscil:a(amp6 * amp, pch * 6, fun)
  a107:a = oscil:a(amp7 * amp, pch * 7, fun)
  a108:a = oscil:a(amp8 * amp, pch * 8, fun)
  a109:a = oscil:a(amp9 * amp, pch * 9, fun)
  a110:a = oscil:a(amp10 * amp, pch * 10, fun)
  a111:a = oscil:a(amp11 * amp, pch * 11, fun)
  a112:a = oscil:a(amp12 * amp, pch * 12, fun)
  a113:a = oscil:a(amp13 * amp, pch * 13, fun)
  a114:a = oscil:a(amp14 * amp, pch * 14, fun)
  a115:a = oscil:a(amp15 * amp, pch * 15, fun)
  a116:a = oscil:a(amp16 * amp, pch * 16, fun)

  a004 = a101 + a102 + a103 + a104 + a105 + a106 + a107 + a108 + a109 + a110 + a111 + a112 + a113 + a114 + a115 + a116
  kgoto conti

conti:
  outs a004 * bln, a004 * (1 - bln)

  asn = 0
  tim = 0

endin
</CsInstruments>
<CsScore>
//ins_p1 str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
i 1      0      3      -24.9  0      0      0      0      1      1       .5      0
i 1      3      .      -28.9  .      .      .      .      1.4    1.2     .9      .
i 1      5      .      -24.9  .      .      .      .      2      1       .3      .
i 1      6      .      -30.9  .      .      .      .      1.2    1.11    .2      .
i 1      8      .      -24.9  .      .      .      .      1.7    1       .5      .

//ins_p1 str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
i 2      4      3      22.1   0      5      0      1      1      1       .5      1
i 2      6.5    .      .      .      15     .      .      1.4    .       .4      .
i 2      10     .      .      .      10     .      .      1      .       .9      .
i 2      11     .      .      .      20     .      .      1.4    .       .4      .
i 2      12.5   .      .      .      5      .      .      1      .       .5      .

//ins_p1 str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
i 3      7.5    1      -17.9  8.00   10     16     1      1      1       .2      1
i 3      14     .      -15.9  .      .      8      .      .      .       .8      .

//ins_p1 str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
i 2      15.5   3      17.1   8.00   10     0      2      1.2    1       .5      1
i 2      .      .      .      8.04   .      .      .      .      .       .1      .
i 2      .      .      .      8.11   .      .      .      .      .       .9      .

s

//ins_p1 str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
i 3      0      4      17.1   8.00   10     8      2      1      1       .5      1
i 3      +      .      .      .      .      .      .      .      .       .       .
i 3      +      .      .      .      .      .      .      .      .       .       .
i 3      +      .      .      .      .      .      .      .      .       .       .
i 3      +      .      .      .      .      .      .      .      .       .       .
i 3      +      .      .      .      .      .      .      .      .       .       .

i 3 0 4 17.1 8.04 10 8  2 1 1 .2 1
i 3 + . .    .    .  6  . . . .  .
i 3 + . .    .    .  .  . . . .  .
i 3 + . .    .    .  .  . . . .  .
i 3 + . .    .    .  7  . . . .  2
i 3 + . .    .    .  12 . . . .  1

i 3 0 4 17.1 8.11 10 8  2 1 1 .8 1
i 3 + . .    .    .  .  . . . .  .
i 3 + . .    .    .  9  . . . .  2
i 3 + . .    .    .  .  . . . .  1
i 3 + . .    .    .  10 . . . .  .
i 3 + . .    .    .  .  . . . .  .

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12

// b-1
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// Key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// b-2
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// bass

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// b01
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// Key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// chord

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// bass

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// b02
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// chord

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// bass

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// b03
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// chord

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// bass

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// b04
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// chord

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// bass

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// b01
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// Key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// chord

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// bass

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// b02
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// chord

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// bass

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// b03
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// chord

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// bass

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// b04
// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// key

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// chord

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// bass

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
// voice

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12

// ins_p1  str_p2 dur_p3 amp_p4 pch_p5 atk_p6 rel_p7 asn_p8 tim_p9 mod_p10 bln_p11 fun_p12
</CsScore>
</CsoundSynthesizer>
