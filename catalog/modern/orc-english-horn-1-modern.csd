<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-english-horn-1-modern.csd: English Horn 1: Short Phrases
// Magda Klapper. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 20480, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 15360)
Tab4@global:i = ftgen(4, 0, 256, 7, 1, 256, 1)
Tab5@global:i = ftgen(5, 0, 256, 7, 1, 230, 1, 2, 0, 24, 0)
Tab50@global:i = ftgen(50, 0, 4097, -10, 1235, 3537, 490, 3837, 5678, 3127, 689, 259, 540, 246, 250, 206, 93, 22, 59, 55, 197, 15, 192, 135, 71, 27, 31, 135, 73, 83, 10, 53, 66, 32)
Tab51@global:i = ftgen(51, 0, 4097, -10, 243, 607, 145, 66, 94, 25, 28, 62, 29, 18, 13, 22, 35, 18)
Tab52@global:i = ftgen(52, 0, 4097, -10, 349, 2098, 725, 425, 2909, 685, 145, 190, 84, 46, 24, 51, 53, 23, 3, 87, 121, 31, 48, 53, 39)
Tab53@global:i = ftgen(53, 0, 4097, -10, 1235, 3537, 490, 1937, 2578, 427, 289, 259, 240, 236, 20, 32)
Tab54@global:i = ftgen(54, 0, 4097, -10, 246, 700, 322, 597, 34)
Tab55@global:i = ftgen(55, 0, 4097, -10, 99, 56, 11, 6)
Tab56@global:i = ftgen(56, 0, 4097, -10, 5888, 11257, 5672, 804, 540, 122, 133, 345, 339, 207, 40, 52)
Tab57@global:i = ftgen(57, 0, 4097, -10, 99, 56, 11, 6)
Tab58@global:i = ftgen(58, 0, 4097, -10, 2420, 3244, 517, 428, 222, 45, 38)
Tab59@global:i = ftgen(59, 0, 4097, -10, 3376, 9148, 4514, 386, 87)
Tab60@global:i = ftgen(60, 0, 4097, -10, 1064, 272, 113, 92, 71)
Tab61@global:i = ftgen(61, 0, 4097, -10, 3263, 5744, 1181, 96, 30)
Tab62@global:i = ftgen(62, 0, 4097, -10, 6042, 8404, 1272, 130)
Tab63@global:i = ftgen(63, 0, 4097, -10, 2759, 137, 219, 48)
Tab64@global:i = ftgen(64, 0, 4097, -10, 324, 46, 57, 11)
Tab3@global:i = ftgen(3, 0, 256, 7, 0, 46, 0, 2, 1, 26, 1, 2, 0, 18, 0, 2, 1, 34, 1, 2, 0, 22, 0, 2, 1, 42, 1, 2, 0, 38, 0, 2, 1, 14, 1, 2, 0)

// orkiestra3

// mmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmm

gseed@global:i = 0.5
gwtsin@global:i = 1

gout1@global:a init 0
gout2@global:a init 0
gout3@global:a init 0
gout4@global:a init 0
gpiccolo@global:a init 0
gflute@global:a init 0
goboe@global:a init 0
genglhorn@global:a init 0
gclarinet@global:a init 0
gbassclar@global:a init 0
gbassoon@global:a init 0
gcontbass@global:a init 0
gsaxophone@global:a init 0

// mmmmmmmmmmmmmmmmmmmmmmmmmmmmmm

instr 13  // E N G L I S H H O R N

  // initial variables

  dur:i = p3
  ampscale:i = p4
  ifreq:i = p5
  ivibdepth:i = abs(ifreq * p6 / 100)
  attack:i = p7 * (1.1 - 0.2 * gseed)
  gseed = frac(gseed * 105.947)
  decay:i = p8 * (1.1 - 0.2 * gseed)
  gseed = frac(gseed * 105.947)
  filtcut:i = tablei:i(p9, 2)

  attack = (attack < 6 / kr ? 6 / kr : attack)
  decay = (decay < 6 / kr ? 6 / kr : decay)
  sustain:i = p3 - (attack + decay)
  p3 = (sustain < 5 / kr ? attack + decay + 5 / kr : p3)
  sustain = (sustain < 5 / kr ? 5 / kr : sustain)
  att:i = attack / 6
  sus:i = sustain / 4
  dec:i = decay / 6
  phase:i = gseed
  gseed = frac(gseed * 105.947)
  glisamp1:i = p10
  glisfn1:i = p11
  glisamp2:i = p12
  glisfn2:i = p13
  factor:i = p14
  ilosc:i = p15
  bezglob:i = p16
  ipan:i = p17

  // vibrato block

  kvibdepth:k = linseg:k(0.1, 0.8 * p3, 1, 0.2 * p3, 0.7)
  kvibdepth = kvibdepth + ivibdepth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed)
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = gseed
  gseed = frac(gseed * 105.947)

  if p6 < 0 goto vibrato1
  vibrate:k = linseg:k(2.5 + vibr1, p3, 4.5 + vibr2)
  goto vibrato2
vibrato1:
  vibr3:i = gseed
  gseed = frac(gseed * 105.947)
  vibrate = linseg:k(3.5 + vibr1, 0.1, 4.5 + vibr2, p3 - 0.1, 2.5 + vibr3)
vibrato2:
  vibrater:k = randi:k(0.1 * vibrate, 5, gseed)
  gseed = frac(gseed * 105.947)
  vibrate = vibrate + vibrater
  vib:k = oscil:k(kvibdepth, vibrate, gwtsin)

  fdev1:i = -0.005 * gseed
  gseed = frac(gseed * 105.947)
  fdev2:i = 0.005 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = -0.005 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = 0.007 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  glis1:k = oscil:k(glisamp1, 1 / p3, glisfn1)
  glis2:k = oscil:k(glisamp2, 1 / p3, glisfn2)

  kfreq:k = ifreq * (1 + freqr) + vib + glis1 * glis2

  if ifreq < 240.145 goto range1
  if ifreq < 337.9 goto range2
  if ifreq < 480.29 goto range3
  if ifreq < 675.8 goto range4
  goto range5

range1:
  // kamp1 linseg 0 , iatt/6, 0.004, iatt/6, 0.013, iatt/6, 0, iatt/6, -0.032, iatt/6, 0, iatt/6, 0.163, isus/4, 1.107, isus/4, 1.111, isus/4, 1.128, isus/4, 1.086, idec/6, 1.001, idec/6, 0.911, idec/6, 0.694, idec/6, 0.116, idec/6, 0.029, idec/6, 0
  // kamp2 linseg 0 , iatt/6, 0.082, iatt/6, 0.389, iatt/6, 1, iatt/6, 0.916, iatt/6, 0, iatt/6, -1.2, isus/4, -2.168, isus/4, -2.412, isus/4, -1.834, isus/4, -2.083, idec/6, -1.743, idec/6, -0.952, idec/6, -0.048, idec/6, -0.02, idec/6, -0.005, idec/6, 0
  // kamp3 linseg 0 , iatt/6, -0.011, iatt/6, -0.017, iatt/6, 0, iatt/6, 0.392, iatt/6, 1, iatt/6, 1.407, isus/4, 0.432, isus/4, 0.611, isus/4, 0.47, isus/4, 0.415, idec/6, 0.306, idec/6, 0.316, idec/6, 0.244, idec/6, 0.35, idec/6, 0.107, idec/6, 0
  iwt1:i = 50
  iwt2:i = 51
  iwt3:i = 52
  norm:i = 19538.9

range2:
  amp1:k = linseg:k(0, att / 6, 0, att / 6, 0.013, att / 6, 0.004, att / 6, 0, att / 6, 0.018, att / 6, 0.255, sus / 4, 0.933, sus / 4, 0.991, sus / 4, 1.007, sus / 4, 1.017, dec / 6, 1.013, dec / 6, 1.01, dec / 6, 0.851, dec / 6, 0.574, dec / 6, 0.233, dec / 6, 0)
  amp2:k = linseg:k(0, att / 6, 0, att / 6, 0.06, att / 6, 0.553, att / 6, 1.5, att / 6, 2.427, att / 6, 2.389, sus / 4, 0.214, sus / 4, 0.072, sus / 4, 0.078, sus / 4, 0.066, dec / 6, -0.066, dec / 6, -0.084, dec / 6, -0.125, dec / 6, -0.224, dec / 6, -0.31, dec / 6, 0)
  amp3:k = linseg:k(0, att / 6, 1, att / 6, 2.38, att / 6, 0.107, att / 6, 0, att / 6, -2.187, att / 6, -0.8, sus / 4, 0.261, sus / 4, 1.59, sus / 4, 0.294, sus / 4, -1.268, dec / 6, 0.485, dec / 6, 0.764, dec / 6, 0.666, dec / 6, 2.08, dec / 6, 2.4, dec / 6, 0)
  iwt1 = 53
  iwt2 = 54
  iwt3 = 55
  norm = 8397.55
  goto end

range3:
  amp1 = linseg:k(0, att / 6, 0.038, att / 6, 0.049, att / 6, 0.443, att / 6, 0.786, att / 6, 1.089, att / 6, 1.004, sus / 4, 1.408, sus / 4, 1.537, sus / 4, 1.727, sus / 4, 1.304, dec / 6, 1.048, dec / 6, 0.534, dec / 6, 0, dec / 6, -0.074, dec / 6, 0.013, dec / 6, 0)
  amp2 = linseg:k(0, att / 6, -0.571, att / 6, 4.673, att / 6, 18.341, att / 6, 14.954, att / 6, 11.111, att / 6, 4.215, sus / 4, -25.506, sus / 4, -23.944, sus / 4, -21.342, sus / 4, -16.457, dec / 6, -13.365, dec / 6, -7.754, dec / 6, 0, dec / 6, 7.672, dec / 6, 5.533, dec / 6, 0)
  amp3 = linseg:k(0, att / 6, 0.006, att / 6, 0.058, att / 6, -0.602, att / 6, -0.375, att / 6, -0.619, att / 6, -0.178, sus / 4, 0.698, sus / 4, 0.336, sus / 4, -0.206, sus / 4, 0.193, dec / 6, 0.36, dec / 6, 0.757, dec / 6, 1, dec / 6, 0.489, dec / 6, 0.007, dec / 6, 0)
  iwt1 = 56
  iwt2 = 57
  iwt3 = 58
  norm = 30031.7
  goto end

range4:
  amp1 = linseg:k(0, att / 6, 0.014, att / 6, 0, att / 6, 0, att / 6, -0.082, att / 6, 0, att / 6, 0.288, sus / 4, 1.031, sus / 4, 1.215, sus / 4, 1.309, sus / 4, 1.065, dec / 6, 0.734, dec / 6, 0.302, dec / 6, 0.079, dec / 6, 0.024, dec / 6, 0.003, dec / 6, 0)
  amp2 = linseg:k(0, att / 6, 0.081, att / 6, 0.306, att / 6, 1, att / 6, 0.916, att / 6, 0, att / 6, -1.764, sus / 4, -1.004, sus / 4, -0.441, sus / 4, -0.727, sus / 4, -0.248, dec / 6, -0.15, dec / 6, 0.006, dec / 6, 0.027, dec / 6, 0.008, dec / 6, 0.001, dec / 6, 0)
  amp3 = linseg:k(0, att / 6, -0.019, att / 6, 0.014, att / 6, 0, att / 6, 0.452, att / 6, 1, att / 6, 1.243, sus / 4, 0.284, sus / 4, -0.013, sus / 4, -0.051, sus / 4, -0.146, dec / 6, -0.102, dec / 6, -0.061, dec / 6, -0.022, dec / 6, -0.002, dec / 6, 0.001, dec / 6, 0)
  iwt1 = 59
  iwt2 = 60
  iwt3 = 61
  norm = 18974
  goto end

range5:
  amp1 = linseg:k(0, att / 6, 0, att / 6, 0.007, att / 6, 0.015, att / 6, 0, att / 6, 0.217, att / 6, 0.521, sus / 4, 1.228, sus / 4, 1.168, sus / 4, 0.956, sus / 4, 1.142, dec / 6, 1.083, dec / 6, 1.073, dec / 6, 0.796, dec / 6, 0.323, dec / 6, 0.039, dec / 6, 0)
  amp2 = linseg:k(0, att / 6, 0, att / 6, 0.166, att / 6, 0.384, att / 6, 1, att / 6, 1.337, att / 6, 1.132, sus / 4, -0.663, sus / 4, -0.606, sus / 4, 0.093, sus / 4, -0.563, dec / 6, -0.533, dec / 6, -0.922, dec / 6, -0.723, dec / 6, -0.036, dec / 6, 0.253, dec / 6, 0)
  amp3 = linseg:k(0, att / 6, 1, att / 6, 0.172, att / 6, -0.461, att / 6, 0, att / 6, -1.502, att / 6, -0.767, sus / 4, 0.814, sus / 4, 3.545, sus / 4, 7.278, sus / 4, 3.399, dec / 6, 1.418, dec / 6, 1.083, dec / 6, 0.435, dec / 6, -1.13, dec / 6, -0.64, dec / 6, 0)
  iwt1 = 62
  iwt2 = 63
  iwt3 = 64
  norm = 15836
  goto end

end:
  ampr1:k = randi:k(0.02 * amp3, 10, gseed)
  gseed = frac(gseed * 105.947)
  amp1 = amp1 + ampr1
  ampr2:k = randi:k(0.02 * amp2, 10, gseed)
  gseed = frac(gseed * 105.947)
  amp2 = amp2 + ampr2
  ampr3:k = randi:k(0.02 * amp3, 10, gseed)
  gseed = frac(gseed * 105.947)
  amp3 = amp3 + ampr3

  awt1:a = oscil:a(amp1, kfreq, iwt1, phase)
  awt2:a = oscil:a(amp2, kfreq, iwt2, phase)
  awt3:a = oscil:a(amp3, kfreq, iwt3, phase)
  sig:a = awt1 + awt2 + awt3
  sig = sig * (ampscale / norm)
  cut:k = linseg:k(0, attack, filtcut, sustain, filtcut, decay, 0)
  filt:a = tone(sig, cut)
  sig = balance(filt, sig)

  ka:k = linseg:k(1, dur - factor, 1, factor / 2, 0, factor / 2, 0)
  sig = sig * ka

  if (ilosc < 0) goto koniec
  outs (ipan * sig) / 1170, ((1 - ipan) * sig) / 1170
  if (bezglob == 0) goto kon
koniec:
  ilosc = (ilosc < 0 ? (-1) * ilosc : ilosc)
  genglhorn = ilosc * sig
kon:

endin     // E N G L I S H H O R N

// mmmmmmmmmmmmmmmmmmmmmmmmmmmmmm

instr 27  // REVERB I , instr 28 - REVERB II

  dur:i = p3
  irevtime:i = p4
  chngtime:i = p5
  ireverb:i = p6
  ireverb = (ireverb > 0.5 ? 0.5 : ireverb)
  ring:i = 0
  ring = (irevtime >= chngtime ? irevtime : ring)
  ring = (chngtime > irevtime ? chngtime : ring)
  p3 = p3 + ring
  ipan:i = p7
  global:i = p8

  if (global == 1) goto out1
  if (global == 2) goto out2
  if (global == 3) goto out3
  if (global == 4) goto out4
  if (global == 10) goto piccolo
  if (global == 11) goto flute
  if (global == 12) goto oboe
  if (global == 13) goto englhorn
  if (global == 14) goto clarinet
  if (global == 15) goto bassclar
  if (global == 16) goto bassoon
  if (global == 17) goto contbass
  if (global == 18) goto saxophone
out1:
  gout:a = gout1
  goto cont
out2:
  gout = gout2
  goto cont
out3:
  gout = gout3
  goto cont
out4:
  gout = gout4
  goto cont
piccolo:
  gout = gpiccolo
  goto cont
flute:
  gout = gflute
  goto cont
oboe:
  gout = goboe
  goto cont
englhorn:
  gout = genglhorn
  goto cont
clarinet:
  gout = gclarinet
  goto cont
bassclar:
  gout = gbassclar
  goto cont
bassoon:
  gout = gbassoon
  goto cont
contbass:
  gout = gcontbass
  goto cont
saxophone:
  gout = gsaxophone
  goto cont

cont:
  krevtime:k = linseg:k(irevtime, dur, irevtime, ring, chngtime)
  rev:a = reverb(gout, krevtime)
  amp:k = linseg:k(1, dur, 1, ring - 0.1, 0)
  rev = amp * rev
  outs (ipan * ireverb * rev) / 1170, ((1 - ipan) * ireverb * rev) / 1170

endin
</CsInstruments>
<CsScore>
// wavetables for all instruments

// wavetables for the english horn

// P1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17
// ENGLISH HORN

i 13 .33  .35 1000 369.799 .45 .05 .05 9 0 1 0 1 .1 .8 1 .5
i 13 .61  .2  450  465.816 .   .   .07 . . . . . .  .  . .4
i 13 .95  .35 1500 586.722 .   .   .   . . . . . .  .  . .35
i 13 1.22 .2  450  465.816 .   .   .   . . . . . .  .  . .4
i 13 1.56 .2  .    522.785 .   .   .   . . . . . .  .  . .55
i 13 1.84 .35 1000 415.04  .   .   .   . . . . . .  .  . .3
i 13 2.13 .2  450  522.785 .45 .05 .05 9 0 1 0 1 .1 .8 1 .55
i 13 2.41 .2  .    658.5   .   .   .07 . . . . . .  .  . .6
i 13 2.75 .2  .    522.785 .   .   .   . . . . . .  .  . .5
i 13 3.02 .35 1200 586.722 .   .   .   . . . . . .  .  . .65
i 13 3.36 .2  450  465.816 .   .   .   . . . . . .  .  . .45
i 13 3.64 .2  .    369.799 .   .   .   . . . . . .  .  . .6
i 13 3.93 .2  .    465.816 .45 .05 .05 9 0 1 0 1 .1 .8 1 .45
i 13 4.21 .2  .    415.04  .   .   .07 . . . . . .  .  . .7
i 13 4.55 .2  .    522.785 .   .   .   . . . . . .  .  . .5
i 27 .2   2.8 2    2       .2  .5  13
i 13 4.84 2   100  465.816 .45 .5  .3  9 0 1 0 1 .1 1  1 .5
i 27 4.8  1.5 2    4       .4  .4  13

i 13 9.535 .2  1000 465.816 .45 .05 .07 9 0 1 0 1 .1 1 1 .5
i 13 9.76  .   1400 .       .   .   .   . . . . . .  . . .
i 13 9.985 .25 1800 .       .   .   .   . . . . . .  . . .

e
</CsScore>
</CsoundSynthesizer>
