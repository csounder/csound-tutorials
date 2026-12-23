<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// voiceswind-modern.csd: Voices = Wind
// Michael Berry. From The Csound Book, CD-ROM chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Air@global:i      = ftgen(2, 0, 2049, 6, 0, 2048, 1)  // how much treble the air lets through
Cosine@global:i   = ftgen(3, 0, 4097, 9, 1, 1, 90)  // cosine wave
Room@global:i     = ftgen(5, 0, 8, -2, 20, 20, 40, 20, .7)  // the four walls, and how much they reflect
ArcCos@global:i   = ftgen(50, 0, 33, -2, 90, 88.21, 86.42, 84.62, 82.82, 81.01, 79.19, 77.37, 75.52, 73.67, 71.79, 69.89, 67.98, 66.03, 64.06, 62.05, 60, 57.91, 55.77, 53.58, 51.32, 48.99, 46.57, 44.05, 41.41, 38.62, 35.66, 32.46, 28.96, 25.01, 20.36, 14.36, 0)  // arccosine
Formants@global:i = ftgen(101, 0, 8, -2, 0, 245, 106, 135, 130, 365, 220, 150)  // frequencies of the formants
Burst@global:i    = ftgen(102, 0, 2049, 9, .25, 1, 0)  // rise shape of the bursts
Table111@global:i = ftgen(111, 0, 16385, 9, 2, 1, 0, 5, .2, 0, 7, .251, 0, 14, .05, 0, 18, .025, 0)
Table112@global:i = ftgen(112, 0, 16385, 9, 5, 1, 0, 17, .355, 0, 23, .398, 0)
Table113@global:i = ftgen(113, 0, 8193, 9, 2, 1, 0, 17, .1, 0, 22, .158, 0)
Table114@global:i = ftgen(114, 0, 16385, 9, 4, 1, 0, 9, .251, 0, 18, .112, 0)
Table115@global:i = ftgen(115, 0, 8193, 9, 2, 1, 0, 3, .501, 0, 7, .251, 0)
Table116@global:i = ftgen(116, 0, 8193, 9, 2, 1, 0, 5, .251, 0, 10, .158, 0)
Table117@global:i = ftgen(117, 0, 16385, 9, 2, 1, 0, 6, .251, 0, 15, .0355, 0)
Table151@global:i = ftgen(151, 0, 2049, 5, .000001, 2049, 1)
Table152@global:i = ftgen(152, 0, 2049, 7, 0, 2049, 1)
Table153@global:i = ftgen(153, 0, 2049, 8, 0, 2049, 1)
Table154@global:i = ftgen(154, 0, 2049, 9, .25, 1, 0)
Table155@global:i = ftgen(155, 0, 2049, 3, 0, 1, 0, 4, 0, 9, 0, 2)
Table161@global:i = ftgen(161, 0, 2049, 9, .5, 1, 0)
Table162@global:i = ftgen(162, 0, 2049, 8, 0, 1024, 1, 1025, 0)
Table163@global:i = ftgen(163, 0, 2, -2, 1, 1)

// voices = wind
// 1995 michael berry

instr 1

  // sound input

  formq:i = table:i(p9, 101)                  // formant base fc.
  gen:i = p9 + 110                            // which formant table
  contr:i = p8 + 150                          // which pitch envl.
  ampfac:i = p10 * 0.885                      // amplitude multiplier
  dur:i = p3 - 0.1                            // duration incl. refl.
  range:i = (p6 == p7 ? 1 : abs(p6 - p7))     // diff. start + finish
  lowpit:i = (p6 > p7 ? p7 : p6)              // which is lower?
  ratio:i = p12
  tabctl:k = line:k(0, p3 - 0.1, 1)
  tabctl = tabctl * (p7 - p6) / range         // correct for direction
  pitlin:k = tablei:k(tabctl, contr, 1, 0, 1) // lookup pitch modifier
  pit:k = pitlin * range + lowpit             // make fund. pitch
  band:k = 40 - pit * 0.015                   // vary bandwidth
  imode:i = (dur > 0.3 ? p11 * 0.03 : p11 * dur * 0.1) // apply amp envelope modifier
  off:i = (dur > 0.3 ? p11 * 0.03 * ratio : p11 * dur * 0.1 * ratio)
  amp:k = linen:k(ampfac, imode, dur, off)    // amp envelope
  vib:k = randi:k(pit * 0.01, 5, 0.1)         // fundamental vibrato
  vib2:k = randi:k(pit * 0.01, 0.5, 0.2)      // fundamental slow vibrato
  pit = pit + vib + vib2
  forlin:k = line:k(formq, dur, p13 * formq)  // formant alterator
  formod:i = formq * 0.05
  forvib:k = randi:k(formod, 7, 0.3)          // formant vibrato
  form:k = forlin + forvib - 60               // make formant pitch
  sample:a = fof(amp, pit, form, 0, band, 0.005, 0.02, 0.007, 60, gen, 102, dur)

  // initial wavefront calculation

  id:i = p4                                   // start distance
  ang:i = p5                                  // start angle (full forward=0)
  ix:i = cos((ang - 90) / 57.2958) * id * -1  // start x coord
  iy:i = sin((ang - 90) / 57.2958) * id * -1  // start y coord;
  rxr:i = table:i(0, 5)                       // right wall dist.
  rxl:i = table:i(1, 5)                       // left wall dist.
  ryf:i = table:i(2, 5)                       // front wall dist.
  ryb:i = table:i(3, 5)                       // rear wall dist.
  refl:i = table:i(4, 5)                      // reflectivity (1=max)
  dismod:i = 1 / id                           // sets 1 foot speaker separation
  dismod = (dismod >= 1 ? 0.9999 : dismod)    // prevent pos. ampl.
  samp:a = dismod * sample                    // distance amp. calc.
  hzmod:i = table:i(dismod, 2, 1)
  hzmod = (hzmod * 19700) + 300
  samp = tone(samp, hzmod, 0)                 // distance rolloff

  // right pan and itd delay calculation

  tempr:i = (ang > 90 ? ang - 270 : ang + 90) * 0.5
  panr:i = table:i(tempr / 360, 3, 1, 0, 1)   // amp info right cos table
  sampr:a = panr * samp                       // pan ampl. diff.
  mainr:a = tone(sampr, 800, 0)               // unaffected by ITD
  delr:a = sampr - mainr                      // affected by ITD
  itdr:i = table:i((ang + 90) / 360, 3, 1, 0, 1)
  if itdr > -0.036 && itdr < 0.036 goto left
  itdr = abs(itdr) * 0.00063
  sigr:a = delay(delr, itdr)                  // stationary ITD
  sampr = mainr + sigr                        // recombine parts
left:

  // left pan and itd calculation

  templ:i = (ang < -90 ? ang + 270 : ang - 90) * 0.5
  panl:i = table:i(templ / 360, 3, 1, 0, 1)   // amp info left
  sampl:a = panl * samp
  mainl:a = tone(sampl, 800, 0)
  dell:a = sampl - mainl
  itdl:i = table:i((ang + 90) / 360, 3, 1, 0, 1)
  if itdl > -0.036 && itdl < 0.036 goto enda
  itdl = abs(itdl) * 0.00063
  sigl:a = delay(dell, itdl)
  sampl = mainl + sigl
enda:

  // early reflection calculation right wall

  ix1:i = 2 * rxr - ix
  id1:i = sqrt(iy * iy + ix1 * ix1)
  ang1a:i = tablei:i(ix1 / id1, 50, 1, 0, 0)  // arccos lookup
  ang1b:i = (ix1=id1 ? 0 : ang1a * iy / abs(iy))
  ang1:i = (ang1b < -90 ? ang1b + 270 : ang1b - 90)
  idelay1:i = (id1 - id) * 0.002066115
  if idelay1 > 0.1 || idelay1 < 0.000022675 goto wall2
  samp1:a = delay(sample, idelay1)
  dismo1:i = 1 / id1                          // sets 1 foot speaker separation
  dismo1 = (dismo1 >= 1 ? 0.9999 : dismo1)    // prevent pos. ampl.
  samp1 = dismo1 * samp1 * refl               // distance amp. calc.
  hzmod1:i = table:i(dismo1, 2, 1)
  hzmod1 = (hzmod1 * 19700) + 300
  samp1 = tone(samp1, hzmod1, 0)              // distance rolloff

  // right pan and itd delay calculation

  tempr1:i = (ang1 > 90 ? ang1 - 270 : ang1 + 90) * 0.5
  panr1:i = table:i(tempr1 * 0.002777, 3, 1, 0, 1) // amp info right cos table
  sampr1:a = panr1 * samp1                    // pan ampl. diff.
  mainr1:a = tone(sampr1, 800, 0)             // unaffected by ITD
  delr1:a = sampr1 - mainr1                   // affected by ITD
  itdr1:i = table:i((ang1 + 90) / 360, 3, 1, 0, 1)
  if itdr1 > -0.036 && itdr1 < 0.036 goto left1
  itdr1 = abs(itdr1) * 0.00063
  sigr1:a = delay(delr1, itdr1)               // stationary ITD
  sampr1 = mainr1 + sigr1                     // recombine parts
left1:

  // left pan and itd calculation

  templ1:i = (ang1 < -90 ? ang1 + 270 : ang1 - 90) * 0.5
  panl1:i = table:i(templ1 * 0.0027777, 3, 1, 0, 1) // amp info left
  sampl1:a = panl1 * samp1
  mainl1:a = tone(sampl1, 800, 0)
  dell1:a = sampl1 - mainl1
  itdl1:i = table:i((ang1 + 90) / 360, 3, 1, 0, 1)
  if itdl1 > -0.036 && itdl1 < 0.036 goto enda1
  itdl1 = abs(itdl1) * 0.00063
  sigl1:a = delay(dell1, itdl1)
  sampl1 = mainl1 + sigl1
enda1:
  sampr = sampr + sampr1
  sampl = sampl + sampl1
wall2:

  // early reflection calculation left wall

  ix2:i = -(2 * rxl + ix)
  id2:i = sqrt(iy * iy + ix2 * ix2)
  ang2a:i = tablei:i(-ix2 / id2, 50, 1, 0, 0) // arccos lookup
  ang2:i = (ix2=id2 ? 90 : 90 - (ang2a * iy / abs(iy)))
  delay2:i = (id2 - id) * 0.002066115
  if delay2 > 0.1 || delay2 < 0.000022675 goto wall3
  samp2:a = delay(sample, delay2)
  dismo2:i = 1 / id2                          // sets 1 foot speaker separation
  dismo2 = (dismo2 >= 1 ? 0.9999 : dismo2)    // prevent pos. ampl.
  samp2 = dismo2 * samp2 * refl               // distance amp. calc.
  hzmod2:i = table:i(dismo2, 2, 1)
  hzmod2 = (hzmod2 * 19700) + 300
  samp2 = tone(samp2, hzmod2, 0)              // distance rolloff

  // right pan and itd delay calculation

  tempr2:i = (ang2 > 90 ? ang2 - 270 : ang2 + 90) * 0.5
  panr2:i = table:i(tempr2 * 0.002777, 3, 1, 0, 1) // amp info right cos table
  sampr2:a = panr2 * samp2                    // pan ampl. diff.
  mainr2:a = tone(sampr2, 800, 0)             // unaffected by ITD
  delr2:a = sampr2 - mainr2                   // affected by ITD
  itdr2:i = table:i((ang2 + 90) / 360, 3, 1, 0, 1)
  if itdr2 > -0.036 && itdr2 < 0.036 goto left2
  itdr2 = abs(itdr2) * 0.00063
  sigr2:a = delay(delr2, itdr2)               // stationary ITD
  sampr2 = mainr2 + sigr2                     // recombine parts
left2:

  // left pan and itd calculation

  templ2:i = (ang2 < -90 ? ang2 + 270 : ang2 - 90) * 0.5
  panl2:i = table:i(templ2 * 0.0027777, 3, 1, 0, 1) // amp info left
  sampl2:a = panl2 * samp2
  mainl2:a = tone(sampl2, 800, 0)
  dell2:a = sampl2 - mainl2
  itdl2:i = table:i((ang2 + 90) / 360, 3, 1, 0, 1)
  if itdl2 > -0.036 && itdl2 < 0.036 goto enda2
  itdl2 = abs(itdl2) * 0.00063
  sigl2:a = delay(dell2, itdl2)
  sampl2 = mainl2 + sigl2
enda2:
  sampr = sampr + sampr2
  sampl = sampl + sampl2
wall3:

  // early reflection calculation front wall

  iy3:i = 2 * ryf - iy
  id3:i = sqrt(iy3 * iy3 + ix * ix)
  ang3a:i = tablei:i(iy3 / id3, 50, 1, 0, 0)  // arccos lookup
  ang3:i = (iy3=id3 ? 0 : -(ang3a * ix / abs(ix)))
  delay3:i = (id3 - id) * 0.002066115
  if delay3 > 0.1 || delay3 < 0.000022675 goto wall4
  samp3:a = delay(sample, delay3)
  dismo3:i = 1 / id3                          // sets 1 foot speaker separation
  dismo3 = (dismo3 >= 1 ? 0.9999 : dismo3)    // prevent pos. ampl.
  samp3 = dismo3 * samp3 * refl               // distance amp. calc.
  hzmod3:i = table:i(dismo3, 2, 1)
  hzmod3 = (hzmod3 * 19700) + 300
  samp3 = tone(samp3, hzmod3, 0)              // distance rolloff

  // right pan and itd delay calculation

  tempr3:i = (ang3 > 90 ? ang3 - 270 : ang3 + 90) * 0.5
  panr3:i = table:i(tempr3 * 0.002777, 3, 1, 0, 1) // amp info right cos table
  sampr3:a = panr3 * samp3                    // pan ampl. diff.
  mainr3:a = tone(sampr3, 800, 0)             // unaffected by ITD
  delr3:a = sampr3 - mainr3                   // affected by ITD
  itdr3:i = table:i((ang3 + 90) / 360, 3, 1, 0, 1)
  if itdr3 > -0.036 && itdr3 < 0.036 goto left3
  itdr3 = abs(itdr3) * 0.00063
  sigr3:a = delay(delr3, itdr3)               // stationary ITD
  sampr3 = mainr3 + sigr3                     // recombine parts
left3:

  // left pan and itd calculation

  templ3:i = (ang3 < -90 ? ang3 + 270 : ang3 - 90) * 0.5
  panl3:i = table:i(templ3 * 0.0027777, 3, 1, 0, 1) // amp info left
  sampl3:a = panl3 * samp3
  mainl3:a = tone(sampl3, 800, 0)
  dell3:a = sampl3 - mainl3
  itdl3:i = table:i((ang3 + 90) / 360, 3, 1, 0, 1)
  if itdl3 > -0.036 && itdl3 < 0.036 goto enda3
  itdl3 = abs(itdl3) * 0.00063
  sigl3:a = delay(dell3, itdl3)
  sampl3 = mainl3 + sigl3
enda3:
  sampr = sampr + sampr3
  sampl = sampl + sampl3
wall4:

  // early reflection calculation rear wall

  iy4:i = -(2 * ryb + iy)
  id4:i = sqrt(iy4 * iy4 + ix * ix)
  ang4a:i = tablei:i(-iy4 / id4, 50, 1, 0, 0) // arccos lookup
  ang4b:i = (iy4=id4 ? 180 : ang4a * ix / abs(ix))
  ang4:i = (ang4b > 0 ? ang4b - 180 : ang4b + 180)
  delay4:i = (id4 - id) * 0.002066115
  if delay4 > 0.1 || delay4 < 0.000022675 goto wall5
  samp4:a = delay(sample, delay4)
  dismo4:i = 1 / id4                          // sets 1 foot speaker separation
  dismo4 = (dismo4 >= 1 ? 0.9999 : dismo4)    // prevent pos. ampl.
  samp4 = dismo4 * samp4 * refl               // distance amp. calc.
  hzmod4:i = table:i(dismo4, 2, 1)
  hzmod4 = (hzmod4 * 19700) + 300
  samp4 = tone(samp4, hzmod4, 0)              // distance rolloff

  // right pan and itd delay calculation

  tempr4:i = (ang4 > 90 ? ang4 - 270 : ang4 + 90) * 0.5
  panr4:i = table:i(tempr4 * 0.002777, 3, 1, 0, 1) // amp info right cos table
  sampr4:a = panr4 * samp4                    // pan ampl. diff.
  mainr4:a = tone(sampr4, 800, 0)             // unaffected by ITD
  delr4:a = sampr4 - mainr4                   // affected by ITD
  itdr4:i = table:i((ang4 + 90) / 360, 3, 1, 0, 1)
  if itdr4 > -0.036 && itdr4 < 0.036 goto left4
  itdr4 = abs(itdr4) * 0.00063
  sigr4:a = delay(delr4, itdr4)               // stationary ITD
  sampr4 = mainr4 + sigr4                     // recombine parts
left4:

  // left pan and itd calculation

  templ4:i = (ang4 < -90 ? ang4 + 270 : ang4 - 90) * 0.5
  panl4:i = table:i(templ4 * 0.0027777, 3, 1, 0, 1) // amp info left
  sampl4:a = panl4 * samp4
  mainl4:a = tone(sampl4, 800, 0)
  dell4:a = sampl4 - mainl4
  itdl4:i = table:i((ang4 + 90) / 360, 3, 1, 0, 1)
  if itdl4 > -0.036 && itdl4 < 0.036 goto enda4
  itdl4 = abs(itdl4) * 0.00063
  sigl4:a = delay(dell4, itdl4)
  sampl4 = mainl4 + sigl4
enda4:
  sampr = sampr + sampr4
  sampl = sampl + sampl4
wall5:
  outch 1, sampl, 2, sampr
endin
</CsInstruments>
<CsScore>
//ins  strt    dur   dist  angle  pch1   pch2  envl  form  amp   attk  ratio   fmove
i 1    0       60    25    60     200    202   12    5     .8    300   1       1
i 1    0       60    25    75     200    205   3     5     .8    300   1       1.2
i 1    0       60    25    45     200    196   3     5     .8    300   1       .85
i 1    20      50    25    60     100    100   13    5     .5    200   1       .5
i 1    45      60    15    -40    200    204   12    5     .8    300   1       1
i 1    45      60    15    -25    200    210   3     5     .8    300   1       1.2
i 1    45      60    15    -55    200    192   3     5     .8    300   1       .85
i 1    65      50    15    -40    100    100   13    5     .6    200   1       1.6
i 1    65      50    15    -5     100    100   13    5     .5    200   1       .5
i 1    90      75    5     0      200    203   11    5     .8    300   1       1
i 1    93      77    5     5      200    210   2     5     .8    300   1       .9
i 1    95      72    5     -5     200    190   2     5     .8    200   1       1.1
i 1    98      77    5     15     200    230   2     5     .8    200   1       1.2
i 1    101     74    5     -15    200    180   2     5     .8    200   1       .8
i 1    150     60    10    80     50     50    13    7     1     200   1       2
i 1    160     50    10    -80    50     50    13    7     1     200   1       .8
i 1    115     125   20    -45    3.125  3.3   13    3     1     100   1       2
i 1    115     125   20    45     6.25   8     11    3     1     100   1       .5
i 1    120     90    20    30     100    120   1     1     1     200   .001    1
i 1    120     90    20    15     100    120   2     1     1     200   .001    1.05
i 1    120     90    20    0      100    120   3     1     1     200   .001    .95
i 1    120     90    20    -15    100    120   4     1     1     200   .001    1.02
i 1    120     90    20    -30    100    120   5     1     1     200   .001    .98
i 1    150     90    5     -60    200    198   12    5     .6    300   1       1
i 1    153     87    5     -50    200    230   4     7     .6    300   1       1.3
i 1    155     85    5     -70    200    180   4     6     .6    300   1       .7
i 1    158     82    5     -40    200    240   4     1     .6    300   1       1.6
i 1    161     79    5     -80    200    175   4     2     .6    300   1       .8
i 1    180     60    10    60     75     77    1     7     1     300   1       .75
i 1    190     50    10    60     75     73.5  1     6     1     300   1       1.2
i 1    208     3     20    80     400    400   13    2     1.5   .1    100     2
i 1    210     3     20    80     400    400   13    2     1.5   .1    100     2
i 1    212     3     19    77     400    400   13    2     1.5   .1    100     2
i 1    214     3     18    74     400    400   13    2     1.5   .1    100     2
i 1    216     3     17    71     400    400   13    2     1.5   .1    100     2
i 1    218     3     16    68     400    400   13    2     1.5   .1    100     2
i 1    220     3     15    65     400    400   13    2     1.5   .1    100     2
i 1    222     3     14    62     400    400   13    2     1.5   .1    100     2
i 1    224     3     13    59     400    400   13    2     1.5   .1    100     2
i 1    226     3     12    56     400    400   13    2     1.5   .1    100     2
i 1    208     .5    20    80     800    400   1     7     1.5   1     1       1
i 1    210     .5    20    80     800    400   1     7     1.5   1     1       1
i 1    212     .5    19    77     800    400   1     7     1.5   1     1       1
i 1    214     .5    18    74     800    400   1     7     1.5   1     1       1
i 1    216     .5    17    71     800    400   1     7     1.5   1     1       1
i 1    218     .5    16    68     800    400   1     7     1.5   1     1       1
i 1    220     .5    15    65     800    400   1     7     1.5   1     1       1
i 1    222     .5    14    62     800    400   1     7     1.5   1     1       1
i 1    224     .5    13    59     800    400   1     7     1.5   1     1       1
i 1    226     .5    12    56     800    400   1     7     1.5   1     1       1
i 1    230     60    5     0      85     90    5     1     1     300   0       1.1
i 1    230     60    5     3      85     91    5     1     1     300   0       1.15
i 1    230     60    5     6      85     92    5     1     1     300   0       1.2
i 1    230     60    5     9      85     93    5     1     1     300   0       1.25
i 1    240     80    .5    90     2.656  2.7   11    6     .05   1     1       .75
i 1    240     80    .5    -90    2.656  2.8   11    6     .05   1     1       .75
i 1    250     40    5     -30    42.5   44    1     1     1     200   1       .9
i 1    255     35    5     -35    42.5   44    1     1     1     200   1       .9
i 1    260     30    5     -40    42.5   44    1     1     1     200   1       .9
i 1    280     60    20    -45    85     80    2     7     1     100   1       .8
i 1    280     1     30    20     800    400   1     3     1     0     1       2
i 1    283     1     30    -20    800    400   1     3     1     0     1       2
i 1    285     1     30    20     800    400   1     3     1     0     1       2
i 1    288     1     30    -20    800    400   1     3     1     0     1       2
i 1    291     1     30    20     800    400   1     3     1     0     1       2
i 1    295     1     30    -20    800    400   1     3     1     0     1       2
i 1    290     2     30    20     800    200   1     3     .7    0     1       2.2
i 1    297     4     30    -20    800    100   1     3     .5    0     1       2.5
i 1    305     30    30    20     800    40    1     3     .3    .001  100000  3
i 1    335     155   30    45     40     39    12    3     1     100   10      1
i 1    335     155   30    -45    40     41    12    3     1     100   10      1
i 1    355     100   30    0      38     37.5  12    3     1     100   0       1.1
i 1    360     96    30    -20    38     38.5  12    3     1     100   0       .9
i 1    365     92    30    20     38     37    2     3     1     100   0       1.1
i 1    370     88    30    -40    38     39    2     3     1     100   0       .9
i 1    375     84    30    40     38     36.5  2     3     1     100   0       .9
i 1    380     80    25    -45    38     39.5  2     3     1     100   0       1.1
i 1    385     76    25    45     38     36    2     3     1     100   0       .9
i 1    390     72    20    -45    38     39    2     3     1     100   0.05    1.1
i 1    395     68    20    45     38     39.5  2     3     1     100   0.05    .9
i 1    400     64    15    45     38     37    2     3     1     100   0.05    1.1
i 1    405     62    15    -45    38     38.5  2     3     1     100   0.05    .9
i 1    410     60    10    45     38     36.5  2     3     1     200   0.5     .9
i 1    415     58    5     -20    38     37    2     3     1     200   1       1.1
i 1    420     56    5     20     38     36    2     3     1     200   2       1.1
i 1    425     54    5     0      38     38    2     3     1     200   3       1
i 1    467     12    20    85     200    200   13    5     1     50    1       1.2
i 1    472     12    20    85     210    210   13    5     1     50    1       1.2
i 1    477     10    20    85     220    220   13    5     1     50    1       1.2
i 1    482     5     20    85     230    230   13    5     1     20    1       1.2
i 1    484     5     20    85     240    240   13    5     1     20    1       1.2
i 1    486     5     20    85     250    250   13    5     1     20    1       1.2
i 1    487     3     20    85     260    260   13    5     1     10    1       1.2
i 1    488     3     20    85     270    270   13    5     1     10    1       1.2
i 1    489     3     20    85     280    280   13    5     1     10    1       1.2
i 1    489.5   3     20    85     290    290   13    5     1     10    1       1.2
i 1    490     7     20    85     300    300   13    5     1     10    1       1.2
i 1    487     12    20    65     200    200   13    5     1     50    1       1.2
i 1    492     12    20    65     210    210   13    5     1     50    1       1.2
i 1    497     10    20    65     220    220   13    5     1     50    1       1.2
i 1    502     5     20    65     230    230   13    5     1     20    1       1.2
i 1    504     5     20    65     240    240   13    5     1     20    1       1.2
i 1    506     5     20    65     250    250   13    5     1     20    1       1.2
i 1    507     3     20    65     260    260   13    5     1     10    1       1.2
i 1    508     3     20    65     270    270   13    5     1     10    1       1.2
i 1    509     3     20    65     280    280   13    5     1     10    1       1.2
i 1    509.5   3     20    65     290    290   13    5     1     10    1       1.2
i 1    510     7     20    65     300    300   13    5     1     10    1       1.2
i 1    502     12    23    45     200    200   13    5     .9    50    1       1.2
i 1    507     12    23    45     210    210   13    5     .9    50    1       1.2
i 1    512     10    23    45     220    220   13    5     .9    50    1       1.2
i 1    517     5     23    45     230    230   13    5     .9    20    1       1.2
i 1    519     5     23    45     240    240   13    5     .9    20    1       1.2
i 1    521     5     23    45     250    250   13    5     .9    20    1       1.2
i 1    522     3     23    45     260    260   13    5     .9    10    1       1.2
i 1    523     3     23    45     270    270   13    5     .9    10    1       1.2
i 1    524     3     23    45     280    280   13    5     .9    10    1       1.2
i 1    524.5   3     23    45     290    290   13    5     .9    10    1       1.2
i 1    525     7     23    45     300    300   13    5     .9    10    1       1.2
i 1    512     10    26    25     200    200   13    5     .8    50    1       1.2
i 1    517     10    26    25     210    210   13    5     .8    50    1       1.2
i 1    522     10    26    25     220    220   13    5     .8    50    1       1.2
i 1    527     5     26    25     230    230   13    5     .8    20    1       1.2
i 1    529     5     26    25     240    240   13    5     .8    20    1       1.2
i 1    531     5     26    25     250    250   13    5     .8    20    1       1.2
i 1    532     3     26    25     260    260   13    5     .8    10    1       1.2
i 1    533     3     26    25     270    270   13    5     .8    10    1       1.2
i 1    534     3     26    25     280    280   13    5     .8    10    1       1.2
i 1    534.5   3     26    25     290    290   13    5     .8    10    1       1.2
i 1    535     7     26    25     300    300   13    5     .8    10    1       1.2
i 1    517     10    29    5      200    200   13    5     .7    50    1       1.2
i 1    522     10    29    5      210    210   13    5     .7    50    1       1.2
i 1    527     10    29    5      220    220   13    5     .7    50    1       1.2
i 1    532     5     29    5      230    230   13    5     .7    20    1       1.2
i 1    534     5     29    5      240    240   13    5     .7    20    1       1.2
i 1    536     5     29    5      250    250   13    5     .7    20    1       1.2
i 1    537     3     29    5      260    260   13    5     .7    10    1       1.2
i 1    538     3     29    5      270    270   13    5     .7    10    1       1.2
i 1    539     3     29    5      280    280   13    5     .7    10    1       1.2
i 1    539.5   3     29    5      290    290   13    5     .7    10    1       1.2
i 1    540     7     29    5      300    300   13    5     .7    10    1       1.2
i 1    527     10    32    -5     200    200   13    5     .6    50    1       1.2
i 1    532     10    32    -5     210    210   13    5     .6    50    1       1.2
i 1    537     10    32    -5     220    220   13    5     .6    50    1       1.2
i 1    542     5     32    -5     230    230   13    5     .6    20    1       1.2
i 1    544     5     32    -5     240    240   13    5     .6    20    1       1.2
i 1    546     5     32    -5     250    250   13    5     .6    20    1       1.2
i 1    547     3     32    -5     260    260   13    5     .6    10    1       1.2
i 1    548     3     32    -5     270    270   13    5     .6    10    1       1.2
i 1    549     3     32    -5     280    280   13    5     .6    10    1       1.2
i 1    549.5   3     32    -5     290    290   13    5     .6    10    1       1.2
i 1    550     7     32    -5     300    300   13    5     .6    10    1       1.2
i 1    537     10    35    -25    200    200   13    5     .5    50    1       1.2
i 1    542     10    35    -25    210    210   13    5     .5    50    1       1.2
i 1    547     10    35    -25    220    220   13    5     .5    50    1       1.2
i 1    552     5     35    -25    230    230   13    5     .5    20    1       1.2
i 1    554     5     35    -25    240    240   13    5     .5    20    1       1.2
i 1    556     5     35    -25    250    250   13    5     .5    20    1       1.2
i 1    557     3     35    -25    260    260   13    5     .5    10    1       1.2
i 1    558     3     35    -25    270    270   13    5     .5    10    1       1.2
i 1    559     3     35    -25    280    280   13    5     .5    10    1       1.2
i 1    559.5   3     35    -25    290    290   13    5     .5    10    1       1.2
i 1    560     7     35    -25    300    300   13    5     .5    10    1       1.2
i 1    547     10    38    -45    200    200   13    5     .3    50    1       1.2
i 1    552     10    38    -45    210    210   13    5     .3    50    1       1.2
i 1    557     10    38    -45    220    220   13    5     .3    50    1       1.2
i 1    562     5     38    -45    230    230   13    5     .3    20    1       1.2
i 1    564     5     38    -45    240    240   13    5     .3    20    1       1.2
i 1    566     5     38    -45    250    250   13    5     .3    20    1       1.2
i 1    567     3     38    -45    260    260   13    5     .3    10    1       1.2
i 1    568     3     38    -45    270    270   13    5     .3    10    1       1.2
i 1    569     3     38    -45    280    280   13    5     .3    10    1       1.2
i 1    569.5   3     38    -45    290    290   13    5     .3    10    1       1.2
i 1    570     7     38    -45    300    300   13    5     .3    10    1       1.2
i 1    557     10    40    -65    200    200   13    5     .2    50    1       1.2
i 1    562     10    40    -65    210    210   13    5     .2    50    1       1.2
i 1    567     10    40    -65    220    220   13    5     .2    50    1       1.2
i 1    572     5     40    -65    230    230   13    5     .2    20    1       1.2
i 1    574     5     40    -65    240    240   13    5     .2    20    1       1.2
i 1    576     5     40    -65    250    250   13    5     .2    20    1       1.2
i 1    577     3     40    -65    260    260   13    5     .2    10    1       1.2
i 1    578     3     40    -65    270    270   13    5     .2    10    1       1.2
i 1    579     3     40    -65    280    280   13    5     .2    10    1       1.2
i 1    579.5   3     40    -65    290    290   13    5     .2    10    1       1.2
i 1    580     10    40    -65    300    300   13    5     .1    10    1       1.2
i 1    567     10    40    -85    200    200   13    5     .1    50    1       1.2
i 1    572     10    40    -85    210    210   13    5     .1    50    1       1.2
i 1    577     10    40    -85    220    220   13    5     .1    50    1       1.2
i 1    582     5     40    -85    230    230   13    5     .1    20    1       1.2
i 1    584     5     40    -85    240    240   13    5     .1    20    1       1.2
i 1    586     5     40    -85    250    250   13    5     .1    20    1       1.2
i 1    587     3     40    -85    260    260   13    5     .1    10    1       1.2
i 1    588     3     40    -85    270    270   13    5     .1    10    1       1.2
i 1    589     3     40    -85    280    280   13    5     .1    10    1       1.2
i 1    589.5   3     40    -85    290    290   13    5     .1    10    1       1.2
i 1    590     10    40    -85    300    300   13    5     .05   10    1       1.2
i 1    577     10    40    -85    200    200   13    5     .04   50    1       1.2
i 1    582     10    40    -85    210    210   13    5     .04   50    1       1.2
i 1    587     10    40    -85    220    220   13    5     .04   50    1       1.2
i 1    592     5     40    -85    230    230   13    5     .04   20    1       1.2
i 1    594     5     40    -85    240    240   13    5     .04   20    1       1.2
i 1    596     5     40    -85    250    250   13    5     .04   20    1       1.2
i 1    597     3     40    -85    260    260   13    5     .04   10    1       1.2
i 1    598     3     40    -85    270    270   13    5     .04   10    1       1.2
i 1    599     3     40    -85    280    280   13    5     .04   10    1       1.2
i 1    599.5   3     40    -85    290    290   13    5     .04   10    1       1.2
i 1    600     10    40    -85    300    300   13    5     .04   10    1       1.2
i 1    587     10    40    -85    200    200   13    5     .025  50    1       1.2
i 1    592     10    40    -85    210    210   13    5     .025  50    1       1.2
i 1    597     10    40    -85    220    220   13    5     .025  50    1       1.2
i 1    602     5     40    -85    230    230   13    5     .025  20    1       1.2
i 1    604     5     40    -85    240    240   13    5     .025  20    1       1.2
i 1    606     5     40    -85    250    250   13    5     .025  20    1       1.2
i 1    607     3     40    -85    260    260   13    5     .025  10    1       1.2
i 1    608     3     40    -85    270    270   13    5     .025  10    1       1.2
i 1    609     3     40    -85    280    280   13    5     .025  10    1       1.2
i 1    609.5   3     40    -85    290    290   13    5     .025  10    1       1.2
i 1    610     10    40    -85    300    300   13    5     .025  10    1       1.2
i 1    457     5     30    45     40     39    12    3     1     0     0       1
i 1    457     5     30    -45    40     41    12    3     1     0     0       1
i 1    457.01  4.99  30    0      38     37.5  12    3     1     0     0       1.1
i 1    457.01  4.99  30    -20    38     38.5  12    3     1     0     0       .9
i 1    457.02  4.98  30    20     38     37    2     3     1     0     0       1.1
i 1    457.02  4.98  30    -40    38     39    2     3     1     0     0       .9
i 1    457.03  4.97  30    40     38     36.5  2     3     1     0     0       .9
i 1    457.03  4.97  25    -45    38     39.5  2     3     1     0     0       1.1
i 1    457.04  4.96  25    45     38     36    2     3     1     0     0       .9
i 1    457.04  4.96  20    -45    38     39    2     3     1     0     0       1.1
i 1    457.05  4.95  20    45     38     39.5  2     3     1     0     0       .9
i 1    457.05  4.95  15    45     38     37    2     3     1     0     0       1.1
i 1    457.06  4.94  15    -45    38     38.5  2     3     1     0     0       .9
i 1    457.06  4.94  10    45     38     36.5  2     3     1     0     0       .9
i 1    457.07  4.93  5     -20    38     37    2     3     1     0     0       1.1
i 1    457.07  4.93  5     20     38     36    2     3     1     0     0       1.1
i 1    457.08  4.92  5     0      38     38    2     3     1     0     0       1
i 1    464     1     30    45     40     39    12    3     .9    0     0       1
i 1    464     1     30    -45    40     41    12    3     .9    0     0       1
i 1    464.01  .99   30    0      38     37.5  12    3     .9    0     0       1.1
i 1    464.01  .99   30    -20    38     38.5  12    3     .9    0     0       .9
i 1    464.02  .98   30    20     38     37    2     3     .9    0     0       1.1
i 1    464.02  .98   30    -40    38     39    2     3     .9    0     0       .9
i 1    464.03  .97   30    40     38     36.5  2     3     .9    0     0       .9
i 1    464.03  .97   25    -45    38     39.5  2     3     .9    0     0       1.1
i 1    464.04  .96   25    45     38     36    2     3     .9    0     0       .9
i 1    464.04  .96   20    -45    38     39    2     3     .9    0     0       1.1
i 1    464.05  .95   20    45     38     39.5  2     3     .9    0     0       .9
i 1    464.05  .95   15    45     38     37    2     3     .9    0     0       1.1
i 1    464.06  .94   15    -45    38     38.5  2     3     .9    0     0       .9
i 1    464.06  .94   10    45     38     36.5  2     3     .9    0     0       .9
i 1    464.07  .93   5     -20    38     37    2     3     .9    0     0       1.1
i 1    464.07  .93   5     20     38     36    2     3     .9    0     0       1.1
i 1    464.08  .92   5     0      38     38    2     3     .9    0     0       1
i 1    466     1     30    45     40     39    12    3     .8    0     0       1
i 1    466     1     30    -45    40     41    12    3     .8    0     0       1
i 1    466.01  .99   30    0      38     37.5  12    3     .8    0     0       1.1
i 1    466.01  .99   30    -20    38     38.5  12    3     .8    0     0       .9
i 1    466.02  .98   30    20     38     37    2     3     .8    0     0       1.1
i 1    466.02  .98   30    -40    38     39    2     3     .8    0     0       .9
i 1    466.03  .97   30    40     38     36.5  2     3     .8    0     0       .9
i 1    466.03  .97   25    -45    38     39.5  2     3     .8    0     0       1.1
i 1    466.04  .96   25    45     38     36    2     3     .8    0     0       .9
i 1    466.04  .96   20    -45    38     39    2     3     .8    0     0       1.1
i 1    466.05  .95   20    45     38     39.5  2     3     .8    0     0       .9
i 1    466.05  .95   15    45     38     37    2     3     .8    0     0       1.1
i 1    466.06  .94   15    -45    38     38.5  2     3     .8    0     0       .9
i 1    466.06  .94   10    45     38     36.5  2     3     .8    0     0       .9
i 1    466.07  .93   5     -20    38     37    2     3     .8    0     0       1.1
i 1    466.07  .93   5     20     38     36    2     3     .8    0     0       1.1
i 1    466.08  .92   5     0      38     38    2     3     .8    0     0       1
i 1    467.5   .5    30    45     40     39    12    3     .7    0     0       1
i 1    467.5   .5    30    -45    40     41    12    3     .7    0     0       1
i 1    467.51  .49   30    0      38     37.5  12    3     .7    0     0       1.1
i 1    467.51  .49   30    -20    38     38.5  12    3     .7    0     0       .9
i 1    467.52  .48   30    20     38     37    2     3     .7    0     0       1.1
i 1    467.52  .48   30    -40    38     39    2     3     .7    0     0       .9
i 1    467.53  .47   30    40     38     36.5  2     3     .7    0     0       .9
i 1    467.53  .47   25    -45    38     39.5  2     3     .7    0     0       1.1
i 1    467.54  .46   25    45     38     36    2     3     .7    0     0       .9
i 1    467.54  .46   20    -45    38     39    2     3     .7    0     0       1.1
i 1    467.55  .45   20    45     38     39.5  2     3     .7    0     0       .9
i 1    467.55  .45   15    45     38     37    2     3     .7    0     0       1.1
i 1    467.56  .44   15    -45    38     38.5  2     3     .7    0     0       .9
i 1    467.56  .44   10    45     38     36.5  2     3     .7    0     0       .9
i 1    467.57  .43   5     -20    38     37    2     3     .7    0     0       1.1
i 1    467.57  .43   5     20     38     36    2     3     .7    0     0       1.1
i 1    467.58  .42   5     0      38     38    2     3     .7    0     0       1
i 1    468.5   1     30    45     40     39    12    3     .6    0     0       1
i 1    468.5   1     30    -45    40     41    12    3     .6    0     0       1
i 1    468.51  .99   30    0      38     37.5  12    3     .6    0     0       1.1
i 1    468.51  .99   30    -20    38     38.5  12    3     .6    0     0       .9
i 1    468.52  .98   30    20     38     37    2     3     .6    0     0       1.1
i 1    468.52  .98   30    -40    38     39    2     3     .6    0     0       .9
i 1    468.53  .97   30    40     38     36.5  2     3     .6    0     0       .9
i 1    468.53  .97   25    -45    38     39.5  2     3     .6    0     0       1.1
i 1    468.54  .96   25    45     38     36    2     3     .6    0     0       .9
i 1    468.54  .96   20    -45    38     39    2     3     .6    0     0       1.1
i 1    468.55  .95   20    45     38     39.5  2     3     .6    0     0       .9
i 1    468.55  .95   15    45     38     37    2     3     .6    0     0       1.1
i 1    468.56  .94   15    -45    38     38.5  2     3     .6    0     0       .9
i 1    468.56  .94   10    45     38     36.5  2     3     .6    0     0       .9
i 1    468.57  .93   5     -20    38     37    2     3     .6    0     0       1.1
i 1    468.57  .93   5     20     38     36    2     3     .6    0     0       1.1
i 1    468.58  .92   5     0      38     38    2     3     .6    0     0       1
i 1    470     .3    30    45     40     39    12    3     .5    0     0       1
i 1    470     .3    30    -45    40     41    12    3     .5    0     0       1
i 1    470.01  .29   30    0      38     37.5  12    3     .5    0     0       1.1
i 1    470.01  .29   30    -20    38     38.5  12    3     .5    0     0       .9
i 1    470.02  .28   30    20     38     37    2     3     .5    0     0       1.1
i 1    470.02  .28   30    -40    38     39    2     3     .5    0     0       .9
i 1    470.03  .27   30    40     38     36.5  2     3     .5    0     0       .9
i 1    470.03  .27   25    -45    38     39.5  2     3     .5    0     0       1.1
i 1    470.04  .26   25    45     38     36    2     3     .5    0     0       .9
i 1    470.04  .26   20    -45    38     39    2     3     .5    0     0       1.1
i 1    470.05  .25   20    45     38     39.5  2     3     .5    0     0       .9
i 1    470.05  .25   15    45     38     37    2     3     .5    0     0       1.1
i 1    470.06  .24   15    -45    38     38.5  2     3     .5    0     0       .9
i 1    470.06  .24   10    45     38     36.5  2     3     .5    0     0       .9
i 1    470.07  .23   5     -20    38     37    2     3     .5    0     0       1.1
i 1    470.07  .23   5     20     38     36    2     3     .5    0     0       1.1
i 1    470.08  .22   5     0      38     38    2     3     .5    0     0       1
i 1    470.3   .3    30    45     40     39    12    3     .4    0     0       1
i 1    470.3   .3    30    -45    40     41    12    3     .4    0     0       1
i 1    470.31  .29   30    0      38     37.5  12    3     .4    0     0       1.1
i 1    470.31  .29   30    -20    38     38.5  12    3     .4    0     0       .9
i 1    470.32  .28   30    20     38     37    2     3     .4    0     0       1.1
i 1    470.32  .28   30    -40    38     39    2     3     .4    0     0       .9
i 1    470.33  .27   30    40     38     36.5  2     3     .4    0     0       .9
i 1    470.33  .27   25    -45    38     39.5  2     3     .4    0     0       1.1
i 1    470.34  .26   25    45     38     36    2     3     .4    0     0       .9
i 1    470.34  .26   20    -45    38     39    2     3     .4    0     0       1.1
i 1    470.35  .25   20    45     38     39.5  2     3     .4    0     0       .9
i 1    470.35  .25   15    45     38     37    2     3     .4    0     0       1.1
i 1    470.36  .24   15    -45    38     38.5  2     3     .4    0     0       .9
i 1    470.36  .24   10    45     38     36.5  2     3     .4    0     0       .9
i 1    470.37  .23   5     -20    38     37    2     3     .4    0     0       1.1
i 1    470.37  .23   5     20     38     36    2     3     .4    0     0       1.1
i 1    470.38  .22   5     0      38     38    2     3     .4    0     0       1
i 1    470.6   .3    30    45     40     39    12    3     .3    0     0       1
i 1    470.6   .3    30    -45    40     41    12    3     .3    0     0       1
i 1    470.61  .29   30    0      38     37.5  12    3     .3    0     0       1.1
i 1    470.61  .29   30    -20    38     38.5  12    3     .3    0     0       .9
i 1    470.62  .28   30    20     38     37    2     3     .3    0     0       1.1
i 1    470.62  .28   30    -40    38     39    2     3     .3    0     0       .9
i 1    470.63  .27   30    40     38     36.5  2     3     .3    0     0       .9
i 1    470.63  .27   25    -45    38     39.5  2     3     .3    0     0       1.1
i 1    470.64  .26   25    45     38     36    2     3     .3    0     0       .9
i 1    470.64  .26   20    -45    38     39    2     3     .3    0     0       1.1
i 1    470.65  .25   20    45     38     39.5  2     3     .3    0     0       .9
i 1    470.65  .25   15    45     38     37    2     3     .3    0     0       1.1
i 1    470.66  .24   15    -45    38     38.5  2     3     .3    0     0       .9
i 1    470.66  .24   10    45     38     36.5  2     3     .3    0     0       .9
i 1    470.67  .23   5     -20    38     37    2     3     .3    0     0       1.1
i 1    470.67  .23   5     20     38     36    2     3     .3    0     0       1.1
i 1    470.68  .22   5     0      38     38    2     3     .3    0     0       1
i 1    471.1   .3    30    45     40     39    12    3     .25   0     0       1
i 1    471.1   .3    30    -45    40     41    12    3     .25   0     0       1
i 1    471.11  .29   30    0      38     37.5  12    3     .25   0     0       1.1
i 1    471.11  .29   30    -20    38     38.5  12    3     .25   0     0       .9
i 1    471.12  .28   30    20     38     37    2     3     .25   0     0       1.1
i 1    471.12  .28   30    -40    38     39    2     3     .25   0     0       .9
i 1    471.13  .27   30    40     38     36.5  2     3     .25   0     0       .9
i 1    471.13  .27   25    -45    38     39.5  2     3     .25   0     0       1.1
i 1    471.14  .26   25    45     38     36    2     3     .25   0     0       .9
i 1    471.14  .26   20    -45    38     39    2     3     .25   0     0       1.1
i 1    471.15  .25   20    45     38     39.5  2     3     .25   0     0       .9
i 1    471.15  .25   15    45     38     37    2     3     .25   0     0       1.1
i 1    471.16  .24   15    -45    38     38.5  2     3     .25   0     0       .9
i 1    471.16  .24   10    45     38     36.5  2     3     .25   0     0       .9
i 1    471.17  .23   5     -20    38     37    2     3     .25   0     0       1.1
i 1    471.17  .23   5     20     38     36    2     3     .25   0     0       1.1
i 1    471.18  .22   5     0      38     38    2     3     .25   0     0       1
i 1    471.6   .3    30    45     40     39    12    3     .23   0     0       1
i 1    471.6   .3    30    -45    40     41    12    3     .23   0     0       1
i 1    471.61  .29   30    0      38     37.5  12    3     .23   0     0       1.1
i 1    471.61  .29   30    -20    38     38.5  12    3     .23   0     0       .9
i 1    471.62  .28   30    20     38     37    2     3     .23   0     0       1.1
i 1    471.62  .28   30    -40    38     39    2     3     .23   0     0       .9
i 1    471.63  .27   30    40     38     36.5  2     3     .23   0     0       .9
i 1    471.63  .27   25    -45    38     39.5  2     3     .23   0     0       1.1
i 1    471.64  .26   25    45     38     36    2     3     .23   0     0       .9
i 1    471.64  .26   20    -45    38     39    2     3     .23   0     0       1.1
i 1    471.65  .25   20    45     38     39.5  2     3     .23   0     0       .9
i 1    471.65  .25   15    45     38     37    2     3     .23   0     0       1.1
i 1    471.66  .24   15    -45    38     38.5  2     3     .23   0     0       .9
i 1    471.66  .24   10    45     38     36.5  2     3     .23   0     0       .9
i 1    471.67  .23   5     -20    38     37    2     3     .23   0     0       1.1
i 1    471.67  .23   5     20     38     36    2     3     .23   0     0       1.1
i 1    471.68  .22   5     0      38     38    2     3     .23   0     0       1
i 1    472.1   .3    30    45     40     39    12    3     .2    0     0       1
i 1    472.1   .3    30    -45    40     41    12    3     .2    0     0       1
i 1    472.11  .29   30    0      38     37.5  12    3     .2    0     0       1.1
i 1    472.11  .29   30    -20    38     38.5  12    3     .2    0     0       .9
i 1    472.12  .28   30    20     38     37    2     3     .2    0     0       1.1
i 1    472.12  .28   30    -40    38     39    2     3     .2    0     0       .9
i 1    472.13  .27   30    40     38     36.5  2     3     .2    0     0       .9
i 1    472.13  .27   25    -45    38     39.5  2     3     .2    0     0       1.1
i 1    472.14  .26   25    45     38     36    2     3     .2    0     0       .9
i 1    472.14  .26   20    -45    38     39    2     3     .2    0     0       1.1
i 1    472.15  .25   20    45     38     39.5  2     3     .2    0     0       .9
i 1    472.15  .25   15    45     38     37    2     3     .2    0     0       1.1
i 1    472.16  .24   15    -45    38     38.5  2     3     .2    0     0       .9
i 1    472.16  .24   10    45     38     36.5  2     3     .2    0     0       .9
i 1    472.17  .23   5     -20    38     37    2     3     .2    0     0       1.1
i 1    472.17  .23   5     20     38     36    2     3     .2    0     0       1.1
i 1    472.18  .22   5     0      38     38    2     3     .2    0     0       1
i 1    472.6   .3    30    45     40     39    12    3     .17   0     0       1
i 1    472.6   .3    30    -45    40     41    12    3     .17   0     0       1
i 1    472.61  .29   30    0      38     37.5  12    3     .17   0     0       1.1
i 1    472.61  .29   30    -20    38     38.5  12    3     .17   0     0       .9
i 1    472.62  .28   30    20     38     37    2     3     .17   0     0       1.1
i 1    472.62  .28   30    -40    38     39    2     3     .17   0     0       .9
i 1    472.63  .27   30    40     38     36.5  2     3     .17   0     0       .9
i 1    472.63  .27   25    -45    38     39.5  2     3     .17   0     0       1.1
i 1    472.64  .26   25    45     38     36    2     3     .17   0     0       .9
i 1    472.64  .26   20    -45    38     39    2     3     .17   0     0       1.1
i 1    472.65  .25   20    45     38     39.5  2     3     .17   0     0       .9
i 1    472.65  .25   15    45     38     37    2     3     .17   0     0       1.1
i 1    472.66  .24   15    -45    38     38.5  2     3     .17   0     0       .9
i 1    472.66  .24   10    45     38     36.5  2     3     .17   0     0       .9
i 1    472.67  .23   5     -20    38     37    2     3     .17   0     0       1.1
i 1    472.67  .23   5     20     38     36    2     3     .17   0     0       1.1
i 1    472.68  .22   5     0      38     38    2     3     .17   0     0       1
i 1    473.1   .3    30    45     40     39    12    3     .14   0     0       1
i 1    473.1   .3    30    -45    40     41    12    3     .14   0     0       1
i 1    473.11  .29   30    0      38     37.5  12    3     .14   0     0       1.1
i 1    473.11  .29   30    -20    38     38.5  12    3     .14   0     0       .9
i 1    473.12  .28   30    20     38     37    2     3     .14   0     0       1.1
i 1    473.12  .28   30    -40    38     39    2     3     .14   0     0       .9
i 1    473.13  .27   30    40     38     36.5  2     3     .14   0     0       .9
i 1    473.13  .27   25    -45    38     39.5  2     3     .14   0     0       1.1
i 1    473.14  .26   25    45     38     36    2     3     .14   0     0       .9
i 1    473.14  .26   20    -45    38     39    2     3     .14   0     0       1.1
i 1    473.15  .25   20    45     38     39.5  2     3     .14   0     0       .9
i 1    473.15  .25   15    45     38     37    2     3     .14   0     0       1.1
i 1    473.16  .24   15    -45    38     38.5  2     3     .14   0     0       .9
i 1    473.16  .24   10    45     38     36.5  2     3     .14   0     0       .9
i 1    473.17  .23   5     -20    38     37    2     3     .14   0     0       1.1
i 1    473.17  .23   5     20     38     36    2     3     .14   0     0       1.1
i 1    473.18  .22   5     0      38     38    2     3     .14   0     0       1
i 1    473.6   .3    30    45     40     39    12    3     .11   0     0       1
i 1    473.6   .3    30    -45    40     41    12    3     .11   0     0       1
i 1    473.61  .29   30    0      38     37.5  12    3     .11   0     0       1.1
i 1    473.61  .29   30    -20    38     38.5  12    3     .11   0     0       .9
i 1    473.62  .28   30    20     38     37    2     3     .11   0     0       1.1
i 1    473.62  .28   30    -40    38     39    2     3     .11   0     0       .9
i 1    473.63  .27   30    40     38     36.5  2     3     .11   0     0       .9
i 1    473.63  .27   25    -45    38     39.5  2     3     .11   0     0       1.1
i 1    473.64  .26   25    45     38     36    2     3     .11   0     0       .9
i 1    473.64  .26   20    -45    38     39    2     3     .11   0     0       1.1
i 1    473.65  .25   20    45     38     39.5  2     3     .11   0     0       .9
i 1    473.65  .25   15    45     38     37    2     3     .11   0     0       1.1
i 1    473.66  .24   15    -45    38     38.5  2     3     .11   0     0       .9
i 1    473.66  .24   10    45     38     36.5  2     3     .11   0     0       .9
i 1    473.67  .23   5     -20    38     37    2     3     .11   0     0       1.1
i 1    473.67  .23   5     20     38     36    2     3     .11   0     0       1.1
i 1    473.68  .22   5     0      38     38    2     3     .11   0     0       1
i 1    474.1   .3    30    45     40     39    12    3     .08   0     0       1
i 1    474.1   .3    30    -45    40     41    12    3     .08   0     0       1
i 1    474.11  .29   30    0      38     37.5  12    3     .08   0     0       1.1
i 1    474.11  .29   30    -20    38     38.5  12    3     .08   0     0       .9
i 1    474.12  .28   30    20     38     37    2     3     .08   0     0       1.1
i 1    474.12  .28   30    -40    38     39    2     3     .08   0     0       .9
i 1    474.13  .27   30    40     38     36.5  2     3     .08   0     0       .9
i 1    474.13  .27   25    -45    38     39.5  2     3     .08   0     0       1.1
i 1    474.14  .26   25    45     38     36    2     3     .08   0     0       .9
i 1    474.14  .26   20    -45    38     39    2     3     .08   0     0       1.1
i 1    474.15  .25   20    45     38     39.5  2     3     .08   0     0       .9
i 1    474.15  .25   15    45     38     37    2     3     .08   0     0       1.1
i 1    474.16  .24   15    -45    38     38.5  2     3     .08   0     0       .9
i 1    474.16  .24   10    45     38     36.5  2     3     .08   0     0       .9
i 1    474.17  .23   5     -20    38     37    2     3     .08   0     0       1.1
i 1    474.17  .23   5     20     38     36    2     3     .08   0     0       1.1
i 1    474.18  .22   5     0      38     38    2     3     .08   0     0       1
i 1    474.6   .3    30    45     40     39    12    3     .05   0     0       1
i 1    474.6   .3    30    -45    40     41    12    3     .05   0     0       1
i 1    474.61  .29   30    0      38     37.5  12    3     .05   0     0       1.1
i 1    474.61  .29   30    -20    38     38.5  12    3     .05   0     0       .9
i 1    474.62  .28   30    20     38     37    2     3     .05   0     0       1.1
i 1    474.62  .28   30    -40    38     39    2     3     .05   0     0       .9
i 1    474.63  .27   30    40     38     36.5  2     3     .05   0     0       .9
i 1    474.63  .27   25    -45    38     39.5  2     3     .05   0     0       1.1
i 1    474.64  .26   25    45     38     36    2     3     .05   0     0       .9
i 1    474.64  .26   20    -45    38     39    2     3     .05   0     0       1.1
i 1    474.65  .25   20    45     38     39.5  2     3     .05   0     0       .9
i 1    474.65  .25   15    45     38     37    2     3     .05   0     0       1.1
i 1    474.66  .24   15    -45    38     38.5  2     3     .05   0     0       .9
i 1    474.66  .24   10    45     38     36.5  2     3     .05   0     0       .9
i 1    474.67  .23   5     -20    38     37    2     3     .05   0     0       1.1
i 1    474.67  .23   5     20     38     36    2     3     .05   0     0       1.1
i 1    474.68  .22   5     0      38     38    2     3     .05   0     0       1
</CsScore>
</CsoundSynthesizer>
