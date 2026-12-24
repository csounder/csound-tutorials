<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-tokbox-modern.csd: Talk Box
// Hans Mikelson. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // SINE WAVE
Tab11@global:i = ftgen(11, 0, 16, -2, 270, 390, 530, 660, 730, 570, 440, 300, 640, 490)
Tab12@global:i = ftgen(12, 0, 16, -2, 2290, 1990, 1840, 1720, 1090, 840, 1020, 870, 1190, 1350)
Tab13@global:i = ftgen(13, 0, 16, -2, 3010, 2550, 2480, 2410, 2440, 2410, 2240, 2240, 2390, 1690)
Tab14@global:i = ftgen(14, 0, 16, -2, 300, 375, 530, 620, 700, 610, 400, 350, 500, 400)
Tab15@global:i = ftgen(15, 0, 16, -2, 1950, 1810, 1500, 1490, 1200, 1000, 720, 640, 1200, 1150)
Tab16@global:i = ftgen(16, 0, 16, -2, 2750, 2500, 2500, 2250, 2600, 2600, 2500, 2550, 2675, 2500)
Tab17@global:i = ftgen(17, 0, 16, -2, 310, 430, 610, 860, 850, 590, 470, 370, 760, 500)
Tab18@global:i = ftgen(18, 0, 16, -2, 2790, 2480, 2330, 2050, 1220, 920, 1160, 950, 1400, 1640)
Tab19@global:i = ftgen(19, 0, 16, -2, 3310, 3070, 2990, 2850, 2810, 2710, 2680, 2670, 2780, 1960)
Tab20@global:i = ftgen(20, 0, 16, -2, 400, 475, 550, 600, 700, 625, 425, 400, 550, 450)
Tab21@global:i = ftgen(21, 0, 16, -2, 2250, 2100, 1750, 1650, 1300, 1240, 900, 800, 1300, 1350)
Tab22@global:i = ftgen(22, 0, 16, -2, 3300, 3450, 3250, 3000, 3250, 3250, 3375, 3250, 3250, 3050)
Tab23@global:i = ftgen(23, 0, 16, -2, 370, 530, 690, 1010, 1030, 680, 560, 430, 850, 560)
Tab24@global:i = ftgen(24, 0, 16, -2, 3200, 2730, 2610, 2320, 1370, 1060, 1410, 1170, 1590, 1820)
Tab25@global:i = ftgen(25, 0, 16, -2, 3730, 3600, 3570, 3320, 3170, 3180, 3310, 3260, 3360, 2160)
Tab26@global:i = ftgen(26, 0, 16, -2, -4, -3, -2, -1, -1, 0, -1, -3, -1, -5)
Tab27@global:i = ftgen(27, 0, 16, -2, -24, -23, -17, -12, -5, -7, -12, -19, -10, -15)
Tab28@global:i = ftgen(28, 0, 16, -2, -28, -27, -24, -22, -28, -34, -34, -43, -27, -20)
Tab30@global:i = ftgen(30, 0, 8, -2, 4, 4, 0, 0, 4, 4, 7, 7)
Tab31@global:i = ftgen(31, 0, 16, -2, 3, 3, 3, 3, 7, 7, 7, 7, 3, 3, 3, 3, 7, 7, 0, 0)
Tab32@global:i = ftgen(32, 0, 16, -2, 1, 1, 1, 1, 5, 5, 5, 5, 4, 0, 4, 0, 4, 0, 4, 0)

// talk box
// hans mikelson march 1999
zakinit 50, 50

// pluck
instr 2

  iamp:i = p4                          // amplitude
  fqc:i = cpspch(p5)                   // convert pitch to frequency
  ioutch:i = p6                        // output channel

  kamp:k = linseg:k(0, 0.002, iamp, p3 - 0.004, iamp, 0.002, 0) // Declick

  plk:a = pluck(kamp, fqc, fqc, 0, 1)  // pluck waveguide model
  zawm plk, ioutch                     // write to output
endin

// talk-box
instr 10

  dur:i = p3                           // duration
  xtab:i = p4                          // index table
  fmtab1:i = p5                        // formant table 1
  fmtab2:i = p6                        // formant table 2
  fmtab3:i = p7                        // formant table 3
  atab1:i = p8                         // amplitude table 1
  atab2:i = p9                         // amplitude table 2
  atab3:i = p10                        // amplitude table 3
  zin:i = p11                          // input channel

  ptime:i = dur / 16                   // time to slide half way to next formant set
  ibw:i = 8                            // bandwidth

  declick:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick
  formi:k = oscil:k(1, 1 / dur, xtab)  // read the formant index table

  kform1:k = table:k(formi, fmtab1)    // read the first formant frequency
  db1:k = table:k(formi, atab1)        // read the first formant dbs
  amp1:k = dbamp(60 + db1)             // convert from decibels to amplitude
  kform2:k = table:k(formi, fmtab2)    // read the second formant frequency
  db2:k = table:k(formi, atab2)        // read the second formant dbs
  amp2:k = dbamp(60 + db2)             // convert db to amp
  kform3:k = table:k(formi, fmtab3)    // read the third formant frequency
  db3:k = table:k(formi, atab3)        // read the third formnat dbs
  amp3:k = dbamp(60 + db3)             // convert db to amp

  frm1p:k = port(kform1, ptime, 300)   // portamento to the next formant
  amp1p:k = port(amp1, ptime, 0.15)    // portamento to the next amplitude
  frm2p:k = port(kform2, ptime, 2000)  // repeat for second
  amp2p:k = port(amp2, ptime, 0.15)
  frm3p:k = port(kform3, ptime, 4000)  // and again for the third
  amp3p:k = port(amp3, ptime, 0.15)

  sig:a = zar(zin)                     // output channel
  dist:a = tanh(sig / 4000) * 0.186

  aform1:a = butterbp(dist, frm1p, frm1p / ibw) // compute the three resonances
  aform2:a = butterbp(dist, frm2p, frm2p / ibw)
  aform3:a = butterbp(dist, frm3p, frm3p / ibw)

  aout:a = (aform1 * amp1p + aform2 * amp2p + aform3 * amp3p) / 5 // scale and sum

  outs aout * declick, aout * declick  // write to the output channel

endin

instr 99
  zacl 0, 50
endin
</CsInstruments>
<CsScore>
// TALK BOX

// Formants 0="ee", 1="i", 2="e", 3="ae", 4="ah", 5="aw", 6="u^", 7="oo", 8="u", 9="er"
// MALE FORMANTS SPOKEN
// MALE FORMANTS SUNG

// FEMALE FORMANTS SPOKEN
// FEMALE FORMANTS SUNG

// CHILD FORMANTS SPOKEN

// FORMANT AMPLITUDES

// AHHEEEAHHOOO

// TALK-BOX
//  Sta Dur Amp   Pitch OutCh
i 2 0   2   16000 5.10  1

//  Sta Dur Amp   Pitch OutCh
i 2 2   2   20000 7.05  2

//  Sta Dur Amp   Pitch OutCh
i 2 4   2   26000 8.00  3

//   Sta Dur I-Table FTab1 FTab2 FTab3 ATab1 ATab2 ATab3 InCh
i 10 0   2   30      11    12    13    26    27    28    1
i 10 2   2   31      20    21    22    26    27    28    2
i 10 4   2   32      23    24    25    26    27    28    3

// CLEAR THE ZAK CHANNEL
i 99 0 6
</CsScore>
</CsoundSynthesizer>
