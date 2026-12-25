<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-boulanger-genthunder-modern.csd: Generative Thunder
// Richard Boulanger, René Nyffenegger. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// based on Thunder by ReneÌ Nyffenegger

gaL@global:a init 0
gaR@global:a init 0
instr 1

  len:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)

  k_feedback:k init 0

  // FM C
  // kfrqC   = 15
  frqC:k = expseg:k(4.0, len, 1.0)
  ampC:k = 0.09
  C_Cin:k = expseg:k(9.0, len, 4.0)
  C_Min:k = 1.41
  C_Iin:k = expseg:k(40.0, len, 20.0)

  aCout:a = foscili(ampC + k_feedback * 3, frqC + rnd(2), C_Cin, C_Min, C_Iin, 1)
  kCout:k = downsamp(aCout)

  // FM M
  // kfrqM      expseg   1.4, ilen,  1.0
  frqM:k = 1
  ampM:k = expseg:k(9.0, len, 4.0)
  M_Cin:k = expseg:k(14.0, len, 7.0)
  M_Min:k = 1
  M_Iin:k = 10

  aMout:a = foscili(ampM + k_feedback * 5, frqM + rnd(10), M_Cin, M_Min, M_Iin, 1)
  kMout:k = downsamp(aMout)

  // FM I
  frqI:k = 750
  ampI:k = expseg:k(55.0, len, 15.0)
  I_Cin:k = 1
  I_Min:k = expseg:k(10.0, len, 7.0)
  // kI_Iin    expseg 14.0, ilen,  2.0
  I_Iin:k = 7 + k_feedback * 7

  aIout:a = foscili(ampI, frqI + rnd(100), I_Cin, I_Min, I_Iin, 1)
  kIout:k = downsamp(aIout)

  // FM out
  O_Cin:k = 1
  O_Min:k = 3
  O_Iin:k = 7

  fmout:a = foscili(1, frq + rnd(33), O_Cin + kCout, O_Min + kMout, O_Iin + kIout, 1)

  // afmout_  rezzy  afmout, 90 , 90
  // afmout   balance afmout_,afmout

  afmout_:a = butterbp(fmout, frq, frq / 10)
  fmoutf1:a = balance(afmout_, fmout)

  afmout_ = butterlp(fmout, frq)  // , ifrq/20
  fmoutf2:a = balance(afmout_, fmout)

  fmout = fmoutf2 - fmoutf1

  kfmout_:k = downsamp(fmout)
  k_feedback = kfmout_

  afmout_ = delay(fmout, 0.009)

  env:k = linseg:k(0, 0.02, amp, 0.5, amp * 0.5, len - 0.52, 0)
  outs (env * fmout * 0.6) / 166335, (env * afmout_ * 0.6) / 166335

  gaL += fmout * (rnd(0.2)) * 0.6
  gaR += afmout_ * (rnd(0.2)) * 0.6
endin

instr verb
  denorm gaL, gaR
  aL:a, aR:a reverbsc gaL, gaR, 0.95, sr / 2
  outs aL / 166335, aR / 166335
  clear gaL, gaR
endin
</CsInstruments>
<CsScore>
i "verb" 0        117.23
i 1      0.0000   8.2453  81.7469 1.5723
i 1      2.3568   6.7762  94.3300 1.3196
i 1      9.1330   5.1031  77.1035 2.1170
i 1      10.2693  3.6512  96.6474 2.8651
i 1      14.2361  10.7736 77.9498 3.3647
i 1      16.3535  5.1646  92.2563 2.3194
i 1      25.0097  11.9088 86.9070 1.5047
i 1      27.2136  6.5703  94.5359 3.9744
i 1      36.9184  5.0725  81.7901 2.1550
i 1      38.2526  3.9016  95.7496 2.7935
i 1      42.1542  5.2707  75.0485 2.1846
i 1      43.5004  3.3963  87.4818 2.6050
i 1      47.4249  13.9664 76.3825 2.3973
i 1      50.3356  7.6509  89.4087 3.7804
i 1      61.3913  12.0189 76.0366 3.3782
i 1      63.5154  5.6880  94.8633 1.7457
i 1      73.4102  5.0396  82.8179 3.2029
i 1      74.9025  4.1105  91.3091 2.5790
i 1      79.0130  6.4197  75.6556 3.5837
i 1      80.8833  5.3294  90.0388 1.0807
i 1      86.2127  15.3362 80.5726 3.1235
i 1      89.0133  8.3056  92.5149 3.3844
i 1      101.5489 9.6788  82.1252 1.4862
i 1      103.2025 5.2110  92.4803 3.5634
</CsScore>
</CsoundSynthesizer>
