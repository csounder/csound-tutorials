<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-fofchor-modern.csd: Choir for Five Voices, with fof
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 32, -2, 600, 1040, 2250, 2450, 2750, 400, 1620, 2400, 2800, 3100, 250, 1750, 2600, 3050, 3340, 400, 750, 2400, 2600, 2900, 350, 600, 2400, 2675, 2950)
Tab3@global:i = ftgen(3, 0, 32, -2, 0, -7, -9, -9, -20, 0, -12, -9, -12, -18, 0, -30, -16, -22, -28, 0, -11, -21, -20, -40, 0, -20, -32, -28, -36)
Tab4@global:i = ftgen(4, 0, 32, -2, 60, 70, 110, 120, 130, 40, 80, 100, 120, 120, 60, 90, 100, 120, 120, 40, 80, 100, 120, 120, 40, 80, 100, 120, 120)
Tab5@global:i = ftgen(5, 0, 32, -2, 650, 1080, 2650, 2900, 3250, 400, 1700, 2600, 3200, 3580, 290, 1870, 2800, 3250, 3540, 400, 800, 2600, 2800, 3000, 650, 600, 2700, 2900, 3300)
Tab6@global:i = ftgen(6, 0, 32, -2, 0, -6, -7, -8, -22, 0, -14, -12, -14, -20, 0, -15, -18, -20, -30, 0, -10, -12, -12, -26, 0, -20, -17, -14, -16)
Tab7@global:i = ftgen(7, 0, 32, -2, 80, 90, 120, 130, 140, 70, 80, 100, 120, 120, 40, 90, 100, 120, 120, 40, 80, 100, 120, 120, 40, 60, 100, 120, 120)
Tab8@global:i = ftgen(8, 0, 32, -2, 660, 1120, 2750, 3000, 3350, 440, 1800, 2700, 3000, 3300, 270, 1850, 2900, 3350, 3590, 430, 820, 2700, 3000, 3300, 370, 630, 2750, 3000, 3400)
Tab9@global:i = ftgen(9, 0, 32, -2, 0, -6, -23, -24, -38, 0, -14, -18, -20, -20, 0, -24, -24, -36, -36, 0, -10, -26, -22, -34, 0, -20, -23, -30, -34)
Tab10@global:i = ftgen(10, 0, 32, -2, 80, 90, 120, 130, 140, 70, 80, 100, 120, 120, 40, 90, 100, 120, 120, 40, 80, 100, 120, 120, 40, 60, 100, 120, 120)
Tab11@global:i = ftgen(11, 0, 32, -2, 800, 1150, 2800, 3500, 4950, 400, 1600, 2700, 3300, 4950, 350, 1700, 2700, 3700, 4950, 450, 800, 2830, 3500, 4950, 325, 700, 2530, 3500, 4950)
Tab12@global:i = ftgen(12, 0, 32, -2, 0, -4, -20, -36, -60, 0, -24, -30, -35, -60, 0, -20, -30, -36, -60, 0, -9, -16, -28, -55, 0, -12, -30, -40, -64)
Tab13@global:i = ftgen(13, 0, 32, -2, 80, 90, 120, 130, 140, 60, 80, 120, 150, 200, 50, 100, 120, 150, 200, 70, 80, 100, 130, 135, 50, 60, 170, 180, 200)
Tab14@global:i = ftgen(14, 0, 32, -2, 800, 1150, 2900, 3900, 4950, 350, 2000, 2800, 3600, 4950, 270, 2140, 2950, 3900, 4950, 450, 800, 2830, 3800, 4950, 325, 700, 2700, 3800, 4850)
Tab15@global:i = ftgen(15, 0, 32, -2, 0, -6, -32, -20, -50, 0, -20, -15, -40, -56, 0, -12, -26, -26, -44, -0, -11, -22, -22, -50, 0, -16, -35, -40, -60)
Tab16@global:i = ftgen(16, 0, 32, -2, 80, 90, 120, 130, 140, 60, 100, 120, 150, 200, 60, 90, 100, 120, 120, 70, 80, 100, 130, 135, 50, 60, 170, 180, 200)
Tab17@global:i = ftgen(17, 0, 1024, 19, .5, .5, 270, .5)

instr 1

  gbpv@global:i = 3
  gtpv@global:i = 3
  gcpv@global:i = 3
  gapv@global:i = 3
  gspv@global:i = 3

  gbpn@global:i = cpspch(6.00)
  gtpn@global:i = cpspch(6.00)
  gcpn@global:i = cpspch(7.00)
  gapn@global:i = cpspch(7.00)
  gspn@global:i = cpspch(8.00)
endin

instr 2

  inote:i = cpspch(p4)
  p3 = p3 + 1.7 * (1 / inote)
  // p2    =       p2 + ktdev - .1
  dur:i = p3
  phase:i = p12

  if p5 == 2 igoto pb
  if p5 == 5 igoto pt
  if p5 == 8 igoto pc
  if p5 == 11 igoto pa
  if p5 == 14 igoto ps
pb:
  pvowel:i = gbpv
  pnote:i = gbpn
  gbpn = inote
  gbpv = p6
  olaps:i = 4
  igoto cont
pt:
  pvowel = gtpv
  pnote = gtpn
  gtpn = inote
  gtpv = p6
  olaps = 5
  igoto cont
pc:
  pvowel = gcpv
  pnote = gcpn
  gcpn = inote
  gcpv = p6
  olaps = 6
  igoto cont
pa:
  pvowel = gapv
  pnote = gapn
  gapn = inote
  gapv = p6
  olaps = 7
  igoto cont
ps:
  pvowel = gspv
  pnote = gspn
  gspn = inote
  gspv = p6
  olaps = 8
  igoto cont

cont:

  ndex:i = 5 * p6
  ipindex:i = 5 * pvowel
  idb:i = 80

  form1freq:i = table:i(ndex, p5, 0)
  form1db:i = table:i(ndex, p5 + 1, 0)
  iform1amp:i = ampdb(idb + form1db)
  form1band:i = table:i(ndex, p5 + 2, 0)

  form2freq:i = table:i(ndex + 1, p5, 0)
  form2db:i = table:i(ndex + 1, p5 + 1, 0)
  iform2amp:i = ampdb(idb + form2db)
  form2band:i = table:i(ndex + 1, p5 + 2, 0)

  form3freq:i = table:i(ndex + 2, p5, 0)
  form3db:i = table:i(ndex + 2, p5 + 1, 0)
  iform3amp:i = ampdb(idb + form3db)
  form3band:i = table:i(ndex + 2, p5 + 2, 0)

  form4freq:i = table:i(ndex + 3, p5, 0)
  form4db:i = table:i(ndex + 3, p5 + 1, 0)
  iform4amp:i = ampdb(idb + form4db)
  form4band:i = table:i(ndex + 3, p5 + 2, 0)

  form5freq:i = table:i(ndex + 4, p5, 0)
  form5db:i = table:i(ndex + 4, p5 + 1, 0)
  iform5amp:i = ampdb(idb + form5db)
  form5band:i = table:i(ndex + 4, p5 + 2, 0)

  pform1:i = table:i(ipindex, p5, 0)
  pform2:i = table:i(ipindex + 1, p5, 0)
  pform3:i = table:i(ipindex + 2, p5, 0)
  pform4:i = table:i(ipindex + 3, p5, 0)
  pform5:i = table:i(ipindex + 4, p5, 0)

  pform1db:i = table:i(ipindex, p5 + 1, 0)
  pform2db:i = table:i(ipindex + 1, p5 + 1, 0)
  pform3db:i = table:i(ipindex + 2, p5 + 1, 0)
  pform4db:i = table:i(ipindex + 3, p5 + 1, 0)
  pform5db:i = table:i(ipindex + 4, p5 + 1, 0)

  pform1amp:i = ampdb(idb + pform1db)
  pform2amp:i = ampdb(idb + pform2db)
  pform3amp:i = ampdb(idb + pform3db)
  pform4amp:i = ampdb(idb + pform4db)
  pform5amp:i = ampdb(idb + pform5db)

numcrunch:

  // pitch, vibrato and amplitude controls

  vibdepth:k = linseg:k(0, 1, 1, p3 - 1, 0)
  vib:k = oscil:k(4 * inote / 100 * vibdepth, 5, 1)

  rand1:k = randi:k(2 * inote / 100, 14)
  rand2:k = randi:k(0.6 * inote / 100, 1.6)
  rand3:k = randi:k(inote / 100, 125)
  krand:k = rand1 + rand2 + rand3 - 1.8
  fund:k = vib + krand

  env:k = linseg:k(p7, p9, 1, (p3 - 2 * p9), 1, p9, p8)
  rand3 = randi:k(0.2, 4)
  rand3 = port(rand3, 2)
  amp:k = env   // + krand3 - .1

  knote:k = expseg:k(pnote, p11, inote, (p3 - p11), inote)
  kpitch:k = knote + fund

  // /la/ formant function generators

  if p13 == 0 goto norms

  it:i = p9
  pform1 = 220  // /l/ formants
  pform2 = 1300
  pnote = inote

  // formant function generators

norms:

  it = 2 * p9

  kform1:k = linseg:k(pform1, it, form1freq, p3 - it, form1freq)
  kform2:k = linseg:k(pform2, it, form2freq, p3 - it, form2freq)
  kform3:k = linseg:k(pform3, it, form3freq, p3 - it, form3freq)
  kform4:k = linseg:k(pform4, it, form4freq, p3 - it, form4freq)
  kform5:k = linseg:k(pform5, it, form5freq, p3 - it, form5freq)

  // amplitude smoothing lines

  kform1amp:k = linseg:k(pform1amp, it, iform1amp, p3 - it, iform1amp)
  kform2amp:k = linseg:k(pform2amp, it, iform2amp, p3 - it, iform2amp)
  kform3amp:k = linseg:k(pform3amp, it, iform3amp, p3 - it, iform3amp)
  kform4amp:k = linseg:k(pform4amp, it, iform4amp, p3 - it, iform4amp)
  kform5amp:k = linseg:k(pform5amp, it, iform5amp, p3 - it, iform5amp)

  // formants
forms:
  // xamp             xfund   ffreqa  ffrb   oct tex  bnd         debat att
  aform1:a = fof(kform1amp * amp, kpitch, kform1, 0, form1band, 0.003, 0.02, 0.007, olaps, 1, 17, dur, phase)

  aform2:a = fof(kform2amp * amp, kpitch, kform2, 0, form2band, 0.003, 0.02, 0.007, olaps, 1, 17, dur, phase)

  aform3:a = fof(kform3amp * amp, kpitch, kform3, 0, form3band, 0.003, 0.02, 0.007, olaps, 1, 17, dur, phase)

  aform4:a = fof(kform4amp * amp, kpitch, kform4, 0, form4band, 0.003, 0.02, 0.007, olaps, 1, 17, dur, phase)

  aform5:a = fof(kform5amp * amp, kpitch, kform5, 0, form5band, 0.003, 0.02, 0.007, olaps, 1, 17, dur, phase)

  // summation of formants and output

  avx:a = (aform1 + aform2 + aform3 + aform4 + aform5) / p10
  outall avx / 32768
endin
</CsInstruments>
<CsScore>
t0 200

i 1 0 1

// Voice codes: bass:2 tenor:5 countertenor:8 alto:11 soprano:14
// Vowel codes: a:0 e:1 i:2 o:3 u:4

// PART 1 COUNTERTENOR
//            note    voice   vowel   stamp   endamp  chtime  norm   portime iphase   /l/
i 2 0 4 7.07 8 0 0  .8 .3 3 .1 0 0
i 2 + 4 7.07 . . .8 .  .  . .  . 0
i 2 + 4 7.04 . . .  .  .  . .  . .
i 2 + 4 7.09 . . .  .  .  . .  . .
i 2 + 4 7.07 . . .  .  .  . .  . .
i 2 + 6 7.07 . . .  .  .  . .  . .
i 2 + 2 7.05 . . .  .  .  . .  . .
i 2 + 8 7.04 . . .  .  .  . .  . .
i 2 + 4 7.05 . . .  .  .  . .  . .
i 2 + 4 7.09 . . .  .  .  . .  . .
i 2 + 8 7.07 . . .  .  .  . .  . .
i 2 + 6 7.05 . . .  .  .  . .  . .
i 2 + 1 7.07 . . .  .  .  . .  . .
i 2 + 1 7.05 . . .  .  .  . .  . .
i 2 + 8 7.04 . . .  .  .  . .  . .

// PART 2 TENOR
//            note    voice   vowel   stamp   endamp  chtime  norm   portime iphase   /l/
i 2 2 2 7.04 5 0 0  .8 .3 3 .1 128 0
i 2 + 4 7.04 . . .8 .  .  . .  .   .
i 2 + 4 7.00 . . .  .  .  . .  .   .
i 2 + 4 7.05 . . .  .  .  . .  .   .
i 2 + 4 7.04 . . .  .  .  . .  .   .
i 2 + 2 7.02 . . .  .  .  . .  .   .
i 2 + 2 6.11 . . .  .  .  . .  .   .
i 2 + 2 7.00 . . .  .  .  . .  .   .
i 2 + 2 7.02 . . .  .  .  . .  .   .
i 2 + 8 7.00 . . .  .  .  . .  .   .
i 2 + 4 7.02 . . .  .  .  . .  .   .
i 2 + 4 7.05 . . .  .  .  . .  .   .
i 2 + 4 7.05 . . .  .  .  . .  .   .
i 2 + 4 7.04 . . .  .  .  . .  .   .
i 2 + 6 7.02 . . .  .  .  . .  .   .
i 2 + 2 7.02 . . .  .  .  . .  .   .
i 2 + 8 7.00 . . .  .  .  . .  .   .

// PART 3 BASS
//            note    voice   vowel   stamp   endamp  chtime  norm   portime iphase   /l/
i 2 6 2 6.07 2 0 .0 .8 .3 3 .1 200 0
i 2 + 2 7.00 . . .8 .  .  . .  .   .
i 2 + 2 6.10 . . .  .  .  . .  .   .
i 2 + 2 6.09 . . .  .  .  . .  .   .
i 2 + 2 6.11 . . .  .  .  . .  .   .
i 2 + 2 7.00 . . .  .  .  . .  .   .
i 2 + 1 7.02 . . .  .  .  . .  .   .
i 2 + 1 7.00 . . .  .  .  . .  .   .
i 2 + 2 6.11 . . .  .  .  . .  .   .
i 2 + 2 6.07 . . .  .  .  . .  .   .
i 2 + 2 6.09 . . .  .  .  . .  .   .
i 2 + 2 6.11 . . .  .  .  . .  .   .
i 2 + 2 7.00 . . .  .  .  . .  .   .
i 2 + 2 6.07 . . .  .  .  . .  .   .
i 2 + 2 7.00 . . .  .  .  . .  .   .
i 2 + 2 6.10 . . .  .  .  . .  .   .
i 2 + 6 6.09 . . .  .  .  . .  .   .
i 2 + 1 7.02 . . .  .  .  . .  .   .
i 2 + 1 7.00 . . .  .  .  . .  .   .
i 2 + 2 6.11 . . .  .  .  . .  .   .
i 2 + 2 6.07 . . .  .  .  . .  .   .
i 2 + 8 7.00 . . .  .  .  . .  .   .
i 2 + 4 6.11 . . .  .  .  . .  .   .
i 2 + 8 7.00 . . .  .  .  . .  .   .
</CsScore>
</CsoundSynthesizer>
