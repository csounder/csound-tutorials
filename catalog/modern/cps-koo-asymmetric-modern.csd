<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-koo-asymmetric-modern.csd: Asymmetric Symmetry
// Jahwan Koo. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 1, 1, 1)  // SYNTH WAVE
Tab2@global:i = ftgen(2, 0, 4096, -19, 1, 0.5, 270, 0.5)  // BLENDING WINDOW
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)
Tab4@global:i = ftgen(4, 0, 4096, -7, 0, 2048, 1, 2048, 0)

// asymetric symetry by jahwan koo
// mar 1, 2000 comporch class sound object project

// endless glisando with comb set repeat itself every single sec

// hsboscil takes tonality and brightness as arguments, relative to a base
// frequency (ibasfreq). tonality is a cyclic parameter in the logarithmic octave,
// brightness is realized by mixing multiple weighted octaves. it is useful when
// tone space is understood in a concept of polar coordinates.
// making ktone a line, and kbrite a constant, produces risset's glissando.

ga1@global:a init 0
ga2@global:a init 0

instr 1
  env:k = linseg:k(0, 4, 1, p3 - 5, 1, 1, 0)              // initial envelope
  damp:k = linseg:k(0, 4, 1, p3 - 15, 1, 11, 0)           // additional env

  amp:i = ampdb(p4)

  // ioctcnt - number of octaves used for brightness blending. must be in the range 2 to 10. default is 3.
  octfn1:i = p9
  octfn2:i = p10

  // ktone - cyclic tonality parameter relative to ibasfreq in logarithmic octave, range 0 to 1, values > 1 can be used, and are internally reduced to frac(ktone).
  tona:k = linseg:k(p5, p3 - 1, p6, 1, p6)
  tonb:k = linseg:k(p7, p3 - 1, p8, 1, p8)

  sig:a = hsboscil(amp * env, tona, 0, 200, 1, octfn1, 10) // gliding upward
  sig1:a = hsboscil(amp * env, tonb, 0, 200, 1, octfn2, 10) // gliding downward

  // envelopes for combs
  env1:k = linseg:k(0, 20, 0, 10, 1, p3 - 30, 1)
  env2:k = linseg:k(0, 40, 0, 10, 1, p3 - 50, 1)
  env3:k = linseg:k(0, 55, 0, 10, 1, p3 - 65, 1)
  env4:k = linseg:k(0, 70, 0, 10, 1, p3 - 80, 1)
  env5:k = linseg:k(0, 80, 0, 10, 1, p3 - 90, 1)
  env6:k = linseg:k(0, 90, 0, 10, 1, p3 - 100, 1)
  env7:k = linseg:k(0, 95, 0, 10, 1, p3 - 105, 1)
  env8:k = linseg:k(0, 100, 0, 10, 1, p3 - 110, 1)

  // comb set foe asig
  ac1:a = comb(sig * env1, 5, 1 / 200)
  ac2:a = comb(sig * env2, 5, 1 / 303)
  ac3:a = comb(sig * env3, 5, 1 / 402)
  ac4:a = comb(sig * env4, 5, 1 / 516)
  ac5:a = comb(sig * env5, 5, 1 / 611)
  ac6:a = comb(sig * env6, 5, 1 / 708)
  ac7:a = comb(sig * env7, 5, 1 / 815)
  ac8:a = comb(sig * env8, 5, 1 / 924)
  acomb:a = (ac1 + ac2 + ac3 + ac4 + ac5 + ac6 + ac7 + ac8) / 10

  // comb set for ASIG1
  c11:a = comb(sig1 * env1, 5, 1 / 201)
  c12:a = comb(sig1 * env2, 5, 1 / 312)
  c13:a = comb(sig1 * env3, 5, 1 / 410)
  c14:a = comb(sig1 * env4, 5, 1 / 518)
  c15:a = comb(sig1 * env5, 5, 1 / 617)
  c16:a = comb(sig1 * env6, 5, 1 / 705)
  c17:a = comb(sig1 * env7, 5, 1 / 819)
  c18:a = comb(sig1 * env8, 5, 1 / 914)
  comb1:a = (c11 + c12 + c13 + c14 + c15 + c16 + c17 + c18) / 10

  // panning
  pan1:k = oscil:k(0.5, 3 / 110, 3)
  kpan:k = 0.5 + pan1
  pan3:k = oscil:k(0.5, 5.5 / 120, 3)
  kpan2:k = 0.5 + pan3

  left1:a = sig + (comb1 * kpan2 + acomb * (1 - kpan2)) / 2 * damp
  right1:a = sig1 + (acomb * kpan2 + comb1 * (1 - kpan2)) / 2 * damp

  // lo fq cut
  kcf:k = expseg:k(20, 40, 20, p3 - 100, 500, 20, 20, 40, 20)
  ahp:a = butterhp(left1, kcf)
  hp1:a = butterhp(right1, kcf)

  outs ((ahp * env) / 7992)*0.26, ((hp1 * env) / 7992)*0.26
  ga1 = (ga1 + ahp * env) * 0.7
  ga2 = (ga2 + hp1 * env) * 0.7
endin

instr 100                                                 // rev sounds only at the end
  env:k = expseg:k(0.001, 140, 0.001, 10, 1, p3 - 150, 0.001)
  rvb1:a = reverb2(ga1, 15, 0.7)
  rvb2:a = reverb2(ga2, 15, 0.7)
  outs ((rvb1 * env) / 7992)*0.26, ((rvb2 * env) / 7992)*0.26
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
// partial # strength phase DC offset

//  ST DUR AMP  KTONES  IOCTCNT
// P5 P6 P7 P8 P9 P10
i 1 0  150 60 0 1 1 0 2 2
i 1 5  145 60 1 0 0 1 . .
i 1 10 140 60 0 1 1 0 . .
i 1 15 135 60 1 0 0 1 . .
i 1 20 130 60 0 1 1 0 . .
i 1 24 126 60 1 0 0 1 . .
i 1 27 123 60 0 1 1 0 . .
i 1 29 121 60 1 0 0 1 . .
i 1 31 119 60 0 1 1 0 . .

i 1 33  117 60 1 0 0 1 . .
i 1 34  116 60 0 1 1 0 . .
i 1 35  115 60 1 0 0 1 . .
i 1 36  114 60 0 1 1 0 . .
i 1 37  113 60 1 0 0 1 . .
i 1 38  112 60 0 1 1 0 . .
i 1 39  111 60 1 0 0 1 . .
i 1 40  110 60 0 1 1 0 . .
i 1 41  109 60 1 0 0 1 . .
i 1 42  108 60 0 1 1 0 . .
i 1 43  107 60 1 0 0 1 . .
i 1 44  106 60 0 1 1 0 . .
i 1 45  105 60 1 0 0 1 . .
i 1 46  104 60 0 1 1 0 . .
i 1 47  103 60 1 0 0 1 . .
i 1 48  102 60 0 1 1 0 . .
i 1 49  101 60 1 0 0 1 . .
i 1 50  100 60 0 1 1 0 . .
i 1 51  99 60 1 0 0 1 . .
i 1 52  98 60 0 1 1 0 . .
i 1 53  97 60 1 0 0 1 . .
i 1 54  96 60 0 1 1 0 . .
i 1 55  95 60 1 0 0 1 . .
i 1 56  94 60 0 1 1 0 . .
i 1 57  93 60 1 0 0 1 . .
i 1 58  92 60 0 1 1 0 . .
i 1 59  91 60 1 0 0 1 . .
i 1 60  90 60 0 1 1 0 . .
i 1 61  89 60 1 0 0 1 . .
i 1 62  88 60 0 1 1 0 . .
i 1 63  87 60 1 0 0 1 . .
i 1 64  86 60 0 1 1 0 . .
i 1 65  85 60 1 0 0 1 . .
i 1 66  84 60 0 1 1 0 . .
i 1 67  83 60 1 0 0 1 . .
i 1 68  82 60 0 1 1 0 . .
i 1 69  81 .  1 0 0 1 . .
i 1 70  80 .  0 1 1 0 . .
i 1 71  79 .  1 0 0 1 . .
i 1 72  78 .  0 1 1 0 . .
i 1 73  77 .  1 0 0 1 . .
i 1 74  76 .  0 1 1 0 . .
i 1 75  75 .  1 0 0 1 . .
i 1 76  74 .  0 1 1 0 . .
i 1 77  73 .  1 0 0 1 . .
i 1 78  72 .  0 1 1 0 . .
i 1 79  71 .  1 0 0 1 . .
i 1 80  70 .  0 1 1 0 . .
i 1 81  69 60 1 0 0 1 . .
i 1 82  68 60 0 1 1 0 . .
i 1 83  67 60 1 0 0 1 . .
i 1 84  66 60 0 1 1 0 . .
i 1 85  65 60 1 0 0 1 . .
i 1 86  64 60 0 1 1 0 . .
i 1 87  63 60 1 0 0 1 . .
i 1 88  62 60 0 1 1 0 . .
i 1 89  61 60 1 0 0 1 . .
i 1 90  60 60 0 1 1 0 . .
i 1 91  59 60 1 0 0 1 . .
i 1 92  58 60 0 1 1 0 . .
i 1 93  57 60 1 0 0 1 . .
i 1 94  56 60 0 1 1 0 . .
i 1 95  55 60 1 0 0 1 . .
i 1 96  54 60 0 1 1 0 . .
i 1 97  53 60 1 0 0 1 . .
i 1 98  52 60 0 1 1 0 . .
i 1 99  51 60 1 0 0 1 . .
i 1 100 50 60 0 1 1 0 . .
i 1 101 49 60 1 0 0 1 . .
i 1 102 48 60 0 1 1 0 . .
i 1 103 47 60 1 0 0 1 . .
i 1 104 46 60 0 1 1 0 . .
i 1 105 45 60 1 0 0 1 . .
i 1 106 44 60 0 1 1 0 . .
i 1 107 43 60 1 0 0 1 . .
i 1 108 42 60 0 1 1 0 . .
i 1 109 41 60 1 0 0 1 . .
i 1 110 40 60 0 1 1 0 . .
i 1 111 39 60 1 0 0 1 . .
i 1 112 38 60 0 1 1 0 . .
i 1 113 37 60 1 0 0 1 . .
i 1 114 36 60 0 1 1 0 . .
i 1 115 35 60 1 0 0 1 . .
i 1 116 34 60 0 1 1 0 . .
i 1 117 33 60 1 0 0 1 . .
i 1 118 32 60 0 1 1 0 . .

i 1 121 29 60 1 0 0 1 . .
i 1 122 28 60 0 1 1 0 . .

i 1 125 25 60 1 0 0 1 . .
i 1 126 24 60 0 1 1 0 . .

i 1 129 21 60 1 0 0 1 . .

// REV
i 100 0 175
</CsScore>
</CsoundSynthesizer>
