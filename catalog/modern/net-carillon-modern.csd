<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-carillon-modern.csd: Carillon
// Eastman School of Music. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab61@global:i = ftgen(61, 0, 65, 5, 1., 64, .01)  // expo down
Tab100@global:i = ftgen(100, 0, 1024, 10, 1)  // sine wave

// Csound orchestra code for carillon:
// from Eastman orchestra library

// csound header

// Functions needed: 61 100
// p fields:
// p7 attack hardness (.9-1.4) ; p9 = brightness (.5-1.4)
// p9 = % tremolo (c..07)      ; p10 = tremolo rate (c. 5.5-9.)

instr 34

  p4 = (p4 > 0 ? p4 : (abs(p4)) / 100)                    // for microtones: -Q00.050 = quarter tone above c
  i1:i = (p4 < 14.01 ? cpspch(p4) : p4)
  // i2       =         octpch(p4)
  i2:i = octcps(i1)
  i3:i = (18 - i2) * 0.1                                  // c4=1.,c3=1.1,c5=.9, etc.
  i4:i = (i3 + 1) / 2
  i4 = (i4 * p8 < 1.4 ? i4 : 1.4 / p8)                    // protection against bomb outs
  i5:i = ((12.75 - i2) * 0.4 * ((p7 + 1) / 2)) + 3.7      // duration is frequency dependent
  i5 = (i5 < p3 ? i5 : p3)                                // for shorter notes
  p5 = p5 * ((p7 + 1) / 2) * i4
  p6 = i3 * p6 / p7
  p8 = p8 * i4
  p10 = i4 * p10

  a1:a = linseg:a(0, p6, 1, ((2 / (p7 + 1)) * 0.05) - p6, (3 / (p7 + 2)) * i4 * 0.53, 0.1 * i5, i4 * 0.26, 0.15 * i5, i4 * 0.15, 0.25 * i5, i4 * 0.1, (0.5 * i5) - 0.05, 0, i5, 0)
  a1 = a1 * p5
  k1:k = rms(a1)
  k2:k = linseg:k(1000, p9, 0, p3, 0)                     // used only to avoid turning instr off at outset
  k2 = k2 + k1
  if k2 > 20 kgoto contin
  turnoff

  // tremolo
  p9 = p9 * i4
contin:
  k2 = k1 * p9                                            // % of tremolo
  a1 = a1 - k2
  p10 = p10 * (1 / i4)                                    // faster tremolo for higher notes
  k3:k = expon:k(1.2 * p10, p3, 0.6 * p10)
  // k4       randi     .07*k3,2.1
  k4:k = randi:k(0.09 * k3, 2.8)
  k2 = oscili:k(k2, k3 + k4, 100)
  // random amplitude deviation
  // k3       expseg    p7*.18,p9,p7*.09.i5-p6,.04
  // k3       randi     k3,50/i4
  // k3       expseg    p7*.19,p6,p7*.066,i5-p6,i4*.04
  k3 = expseg:k(p7 * 0.9, p6, p7 * 0.073, i5 - p6, i4 * 0.046)
  k3 = randi:k(k3, 30 / i4)
  a1 = a1 + k2 + (k3 * a1)                                // total amplitude

  // attack chiff
  k2 = expseg:k(p7 * i3, i4 * 0.1 * p6, i4, ((p7 + 1) / 2) * (0.65 * p6), 0.004, p3, 0.002)
  k2 = randi:k(k2 * 0.5 * i1, 999)
  k2 = k2 + i1
  k3 = expseg:k(p7 * (p8 * i2 * 300), p7 * 0.7 * p6, 0.01, p3, 0.01)
  a5:a = randi:a(k3, 800)                                 // 999 before
  a5 = a5 + (p8 * 420 * i2)
  k3 = expseg:k(p7 * 0.4, p7 * 0.65 * p9, 0.001, p3, 0.0001)
  a5 = oscili:a(k3 * a1, a5, 100)                         // attack chiff

  // pitch oscillators: 3 freq.  mod.  carriers & 1 sine wave oscillator (a4)
  i8:i = p7 * p8 * i4 * (i2 < 9 ? 1 : ((12.3 - i2) * 0.3))
  k4 = oscil1i(p7 * p8 * p6, i8 * 0.3, (i5 - p6) * i8 * 0.62, 61) // amplitude of carrier 2
  k5:k = oscil1i(p7 * p8 * p6, p8 * i4 * 0.28, (i5 - p6) * p8 * i3 * 0.23, 61) // amplitude of carrier 3

  k6:k = linseg:k(0.1, p6, 0.1, (0.38 * i5) - p6, 0.2, 0.6 * i5, 0.05) // amplitude for a4
  k6 = p8 * k6
  k7:k = expseg:k(p7 * i3 * 1.6, p6, i4 * 1.2 * p8, i5, i4 * p8) // filter multipier for attack chiff.

  // carrier 2
  k3 = expseg:k(p7 * 3, p6, 2.5, i4 * 0.07 * i5, 2., i4 * 0.1 * i5, 1.2, 0.8 * i5, 0.8)
  k3 = k3 * p8 * i4
  a2:a = foscili(k4 * a1, k2 + 0.5, 0.504, 0.498, k3, 100)
  a2 = reson(a2, 1.5 * i1, k7 * 3.5 * i1, 1)
  // carrier 3
  k3 = expseg:k(p7 * i4 * 2.8, p6, 1.8, i3 * p8 * 0.06 * i5, 1.2, i3 * p8 * 0.09 * i5, 1., p3, 0.1)
  k3 = k3 * p8 * i3

  i6:i = (4 * i1 < sr / 2 ? 3.996 : 2.996)                // foldover protection
  i7:i = (i1 < 1800 * (sr / 20000) ? 1. : 0)              // o = foldover protection
  a3:a = foscili(k5 * a1, k2 + 0.7, i6, 1.33, k3 * i7, 100)
  a3 = reson(a3, 5.33 * i1, k7 * 2.8 * i1, 1)

  a4:a = oscili:a(k6 * a1, 1.22 * k2, 100)
  // # - - carrier 1
  k3 = expseg:k(p7 * i4 * 2.8, p7 * 0.7 * p6, p7, 1 / p7 * 3 * p6, 2.2, 0.12 * i5, 1.6, 0.13 * i5, 1.2, 0.75 * i5 - p6, 0.3)
  k3 = k3 * p8 * i4
  a1 = foscili(a1 - ((k4 + k5 + k6) * a1), k2, 1, 1.004, k3, 100)
  a1 = reson(a1, 2.5 * i1, k7 * 3.1 * i1, 1)

  a1 = 1.7 * (a1 + a2 + a3 + a4)                          // restore gain lost in filters
  a1 = a1 + a5

  // standard out statement

  outall a1 / 38551
endin
</CsInstruments>
<CsScore>
// scorefile by John P. Lamar for
// carillon from Eastman orchestra library
// p fields
// p1 instrument
// p2 start time
// p3 duration
// p4 pitch (in pch or cps if greater then 13.)
// p5 amplitude
// p6 attack time (c. .005-.012)
//  p7 attack hardness  range: .8-1.4)
// p8 brightness (range: .5-1.4)
// p9 %tremolo (c .07)
// p10 tremolo rate (c.5.5-6)

//p1 p2 p3 p4    p5    p6   p7 p8 p9  p10
i 34 00 4  6.00  15000 .005 .8 1  .07 6
i 34 +  4  7.00  15000 .005 .8 1  .07 6
i 34 +  4  7.07  15000 .005 .8 1  .07 6
i 34 +  4  8.00  15000 .005 .8 1  .07 6
i 34 +  4  9.00  15000 .005 .8 1  .07 6
i 34 +  4  10.00 15000 .005 .8 1  .07 6
i 34 +  4  10.05 15000 .005 .8 1  .07 6
i 34 +  4  11.00 15000 .005 .8 1  .07 6
s
f 0 2
// various attacks hardness (p7)
//p1 p2 p3 p4   p5    p6   p7   p8   p9  p10
i 34 00 4  9.00 15000 .005 .80  1.25 .07 6
i 34 +  4  9.00 15000 .005 .90  1.25 .07 6
i 34 +  4  9.00 15000 .005 1.0  1.25 .07 6
i 34 +  4  9.00 15000 .005 1.15 1.25 .07 6
i 34 +  4  9.00 15000 .005 1.25 1.25 .07 6
i 34 +  4  9.00 15000 .005 1.50 1.25 .07 6
s
f 0 2
// various brightness (p8)
i 34 00 4 9.00 15000 .005 1.0 0.50 .07 6
i 34 +  4 9.00 15000 .005 1.0 0.75 .07 6
i 34 +  4 9.00 15000 .005 1.0 1.00 .07 6
i 34 +  4 9.00 15000 .005 1.0 1.25 .07 6
i 34 +  4 9.00 15000 .005 1.0 1.40 .07 6
s
f 0 2
// various tremolo rates p(p9)
i 34 00 4 9.00 15000 .005 1.0 1.00 .07 3
i 34 +  4 9.00 15000 .005 1.0 1.00 .07 4
i 34 +  4 9.00 15000 .005 1.0 1.00 .07 5
i 34 +  4 9.00 15000 .005 1.0 1.00 .07 6
s
f 0 2
// various attack times (p6)
i 34 00 4 9.00 15000 .005 1.0 1.00 .07 5
i 34 +  4 9.00 15000 .007 1.0 1.00 .07 5
i 34 +  4 9.00 15000 .008 1.0 1.00 .07 5
i 34 +  4 9.00 15000 .009 1.0 1.00 .07 5
i 34 +  4 9.00 15000 .010 1.0 1.00 .07 5
i 34 +  4 9.00 15000 .012 1.0 1.00 .07 5
i 34 +  4 9.00 15000 .015 1.0 1.00 .07 5
e
</CsScore>
</CsoundSynthesizer>
