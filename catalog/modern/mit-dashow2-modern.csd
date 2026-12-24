<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-dashow2-modern.csd: One Phrase from In Winter Shine
// James Dashow. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 10, 1, -.5, -.25, .1)
Tab3@global:i = ftgen(3, 0, 512, 10, 1, .05, -.5, .05, .5, .05, -.3, .05, 1)
Tab4@global:i = ftgen(4, 0, 128, 7, 0, 64, 1, 64, 0)
Tab5@global:i = ftgen(5, 0, 512, 10, 1, .05, -.6)
Tab6@global:i = ftgen(6, 0, 512, 10, 1, -.6, .15)
Tab7@global:i = ftgen(7, 0, 17, 5, 1, 16, 50)
Tab8@global:i = ftgen(8, 0, 17, 5, 1, 16, 16)
Tab9@global:i = ftgen(9, 0, 64, 5, .0001, 32, .16, 5, 1, 27, 1)
Tab10@global:i = ftgen(10, 0, 64, 5, 1, 16, 1000, 24, 1, 24, 1)

// jim dashow:  orchestra for beginning of in winter shine

ga15@global:a init 0
ga16@global:a init 0

instr 16                                       // oscilm...3, 5, or 7 oscils

  i7:i = int(frac(p12) * 100 + 0.5)            // nf sig init
  i8:i = (p6 < 0 ? (cpspch(abs(p6)) / 1.021975) - 1 : p6) // addintrval min
  p7 = (p6 < 0 ? (cpspch(p7) / 1.021975) - 1 : p7) // addint max
  kk7:k init i8                                // addhz init
  i22:i = p7 - i8                              // addhz dif
  p28 = (p28=0 ? 2 / int(p12) : p28 / int(p12)) // amp adjust
  p4 = p4 * p28
  i21:i = int(p12 + 0.5)                       // nosc

  // this code puts together zvfmult PCH table, rand control and
  // zvfmult rthm table, output of this is aimed at timout,envlpx,
  // and linseg; timout sets reinit. I5 thru I20, I35-I38,
  // KK1 thru KK6 are reserved for these units.  KK3, KK4 now unused.
  // KK5=stereo left, KK6=stereo right, I9=zvfmult output, A5 is envlpx
  // output;  K1 thru K4 reserved.

  i35:i = int(frac(abs(p10)) * 100 + 0.5)
  i20:i = (i35 - int(abs(p10)) - 0.02) * 0.5   // rand range init
  i5:i = int(abs(p10)) + i20                   // rnd center init
  i20 = i20 + 1
  i6:i = i35 + 1                               // old rnd num init
  i16:i = p3 / int(p14)                        // atax init
  i19:i = p4                                   // amp
  kk1:k = randi:k(i20, 431, frac(p11))
  // series zvfmult inits
  i10:i = int(abs(p10)) - 1                    // LOC1 pointer
  it1:i = int(frac(abs(p11)) * 100 + 0.5)
  i11:i = (it1=0 ? i10 : it1 - 1)              // recyc init
  // rthm zvfmult inits
  i12:i = int(p20) - 1                         // LOC2 pointer
  i13:i = (p21=0 ? i12 : p21 - 1)              // recyc init
  i14:i = 0                                    // atax
  i15:i = 0                                    // total
  // zvamph inits
  if p24 == 0 igoto env
  i18:i = int(p24) - 1                         // pointer init
  i17:i = ftlen(int(frac(p24) * 100 + 0.5))
  kk2:k init int(p24) / i17
  kk2 = phasor:k(p23 / p3, i(kk2))             // for pos p23 CPS
  // envlpx init
env:
  i36:i = (frac(p15)=0 ? 1 : frac(p15) * 10)   // atten factor of ss
  // nf zvfmult inits
  i23:i = int(p25) - 1
  i24:i = (p26=0 ? i23 : p26 - 1)              // recyc

rinit:

  i9:i = p10                                   // constant PCH init
  if p11 == 0 igoto j30
  if p11 > 0 igoto skp1
rnd:
  i10 = int(i5 + i(kk1))
  it1 = int(abs(p9))
  i10 = (i10 < it1 ? it1 : i10)
  i10 = i10 + (i10=i6 ? 1 : 0)
  i10 = (i10 > i35 ? it1 : i10)
  i6 = i10
skp1:
  i9 = table:i(i10, int(abs(p11)))
  i10 = i10 + 1
  if i10 < i35 igoto j30
  i10 = i11

j30:
  i9 = cpspch(i9)
  it1 = i8 * i9
  if p6 >= 0 igoto j33
  kk7 init it1                                 // min interval
  i22 = p7 * i9 - it1                          // intrval dif
j33:
  kk8:k init i9 + p5 * it1                     // init real PCH+offset

  // nfsig zvfmult

  if p27 == 0 igoto nt1
  i7 = table:i(i23, p27)
  i23 = i23 + 1
  i23 = (i23 < int(frac(abs(p25)) * 100 + 0.5) ? i23 : i24)

  // rthm zvfmult

nt1:
  if p22 == 0 igoto nt2
  // I16 must be init to p14 before here
skp2:
  it3:i = table:i(i12, p22)
  i12 = i12 + 1
  if i12 < int(frac(p20) * 100 + 0.5) igoto to2
  i12 = i13
to2:
  if i14 >= int(p14) igoto j35
  // loop for rthm values
  i15 = i15 + it3
  i14 = i14 + 1
  if i14 < int(p14) igoto skp2
  // exit from loop and set loc pointer for first attack
  i12 = int(p20) - 1
  igoto skp2
j35:
  i16 = p3 * it3 / i15                         // dur value sent to envlpx, timout, linseg

nt2:
  if p24 == 0 igoto nt3                        // zvamph
  i18 = i18 + 1
  if i18 < abs(p23) igoto j40
  i18 = int(p24)
j40:
  i18 = (p23 < 0 ? i18 : i17 * i(kk2))
  i19 = table:i(i18, frac(p24) * 100 + 0.5)
  i19 = i19 * p4                               // final amp

  // envlop
nt3:
  k2:k = linseg:k(0, p13, 0.25, i16 - p13, 1)  // env follower control
  a5:a = envlpx:a(i19, p13, i16, frac(p14) * 10, p15, i36, 1 / p16) // env table
  timout 0, i16, j50

  reinit rinit
  rireturn

j50:                                           // stereo control

  kk5:k init p17                               // left prop
  kk6:k init 1 - p17                           // right prop
  if p19 == 0 goto j60
  it1 = (p17=1 ? 1 : int(p17) * 0.1)
  i37:i = frac(p17)                            // min
  i38:i = it1 - i37                            // dif
  k4:k = oscil:k(i38, p18 / p3, frac(p19) * 100 + 0.5, int(p19)) // wrong phase
  kk5 = i37 + k4
  kk6 = 1 - kk5
  // at end of instr, write outs sig*KK5,sig*KK6

j60:
  if p9 == 0 goto j70
  i1:i = int(frac(p9) * 100 + 0.5)             // NF
  i2:i = ftlen(i1)
  // print i1,i2
  k5:k = phasor:k(p8 / p3, int(p9) / i2)
  k5 = (p8=0 ? k2 : k5)
  // display k5,.05
  k5 = table:k(k5 * i2, i1)
  kk7 = i8 + i22 * k5
  kk8 = i9 + p5 * kk7

j70:
  a1:a = oscili:a(a5, kk8, i7, 0)
  a2:a = oscili:a(a5, kk8 + kk7, i7, 0.3 / i21)
  a3:a = oscili:a(a5, kk8 + kk7 + kk7, i7, 0.6 / i21)
  a4:a = a1 + a2 + a3
  if i21 < 5 goto j80
  a1 = oscili:a(a5, kk8 + 3 * kk7, i7, 0.9 / i21)
  a2 = oscili:a(a5, kk8 + 4 * kk7, i7, 1.2 / i21)
  a4 = a4 + a1 + a2
  if i21 < 7 goto j80
  a1 = oscili:a(a5, kk8 + 5 * kk7, i7, 1.5 / i21)
  a2 = oscili:a(a5, kk8 + 6 * kk7, i7, 1.8 / i21)
  a4 = a4 + a1 + a2

j80:
  ga16 = ga16 + a4
  outs a4 * kk5, a4 * kk6
endin
</CsInstruments>
<CsScore>
//  jim dashow: in winter shine  ch 1-3   section 1   file = ws1.13f
// COMPILE I16 + I15 + I13
// This score currently has i13 (reverb) disabled (see below)

// f11 50   32    5     20   32   1
// F9  15   128   5    .001    50     .16   5    1   20   .8    7  .001   7   1
// 20   .8   7    .001    7   1 5    1
// F9 31    128   7    0   40   .1    24   1    40   .85   24   0
// F3 31    512    10    1   .15     -.6   .2   -.5  .3    -.4   .3    .3
// F9 39.5    64  7   1      30 1    2     0   30   0    2    1
// F12  46   64   7   0       12       .05      20   1    12  .9    20   0
f 14 0 64 -2 7.05 8.06 9.07 10.08 8.03 9.02 10.04 11.01 7.10 8.11 10.00 10.09 4 6 9 5 1 1 3 2 7 2 1
    2 2 9 4 7 3 2 2 4 2 8 3 7 6 5 2 1 1
c
// f-1 50
// f-5 50
// f-9 50
c
// ;i15   .11   2.39  16000 0     .33   0   .10     8.06  0     0    2.3807
// ; .01  1.219 7.01  50   1     0     0    0  0     0     0    0
// ;0     0     0       0
// ;i15   .22   2.28  .    .     .1    .    .  10.08 .     .    1.5808
// . 1.208 . . 0
c
// ;i15   6.0   6     12000 .     .15   .     .     1.08  .7038 14    6.5808
// ; .    36.005 7.005 70  1     3.3   .04   13.41 .     14    1     .08
c
// i15 . . . . . . . . .3078 . 2.5667
// . 31.005 . . . . 64.04 31.41 13
c
i 16 .44 13.56 .427 0 .04 .75 1 .09 8.06 0 7.02 3.5 1.007 8 70 1 0 0 0 0 0 0 0 0 0 0 0
// i16 . . . . . . . . 10.08 . 5.06
// . . . . 0
e
</CsScore>
</CsoundSynthesizer>
