<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-pof3-modern.csd: A Singer Who Changes Vowels
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1

  inote:i = cpspch(p5)
  pnote:i = cpspch(p4)

  ivoice:i = p6
  vowel:i = p10

  form1freq:i = 0
  form2freq:i = 0
  form3freq:i = 0
  form4freq:i = 0
  form5freq:i = 0

  i1:i = 0

  igoto sel

pv:
  if i1 == 2 igoto numcrunch
  if i1 == 1 igoto nv

  pform1:i = form1freq
  pform2:i = form2freq
  pform3:i = form3freq
  pform4:i = form4freq
  pform5:i = form5freq

  i1 = 1
  vowel = p11
  igoto sel
nv:

  nform1:i = form1freq
  nform2:i = form2freq
  nform3:i = form3freq
  nform4:i = form4freq
  nform5:i = form5freq

  vowel = p7
  i1 = 2
  igoto sel

sel:
  if ivoice == 0 igoto bs
  if ivoice == 1 igoto tn
  if ivoice == 2 igoto ct
  if ivoice == 3 igoto al
  if ivoice == 4 igoto sp

  // vowel formant tables

bs:                // bass
  olaps:i = 4
  if vowel == 0 igoto ba
  if vowel == 1 igoto be
  if vowel == 2 igoto bi
  if vowel == 3 igoto bo
  if vowel == 4 igoto bu

ba:
  form1freq = 600  // Bass /a/
  form2freq = 1040
  form3freq = 2250
  form4freq = 2450
  form5freq = 2750

  form1amp:i = ampdb(84 + 0)
  form2amp:i = ampdb(84 + -7)
  form3amp:i = ampdb(84 + -9)
  form4amp:i = ampdb(84 + -9)
  form5amp:i = ampdb(84 + -20)

  form1band:i = 60
  form2band:i = 70
  form3band:i = 110
  form4band:i = 120
  form5band:i = 130
  igoto pv

be:
  form1freq = 400  // Bass /e/
  form2freq = 1620
  form3freq = 2400
  form4freq = 2800
  form5freq = 3100

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -12)
  form3amp = ampdb(84 + -9)
  form4amp = ampdb(84 + -12)
  form5amp = ampdb(84 + -18)

  form1band = 40
  form2band = 80
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

bi:
  form1freq = 250  // Bass /i/
  form2freq = 1750
  form3freq = 2600
  form4freq = 3050
  form5freq = 3340

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -30)
  form3amp = ampdb(84 + -16)
  form4amp = ampdb(84 + -22)
  form5amp = ampdb(84 + -28)

  form1band = 60
  form2band = 90
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

bo:
  form1freq = 400  // Bass /o/
  form2freq = 750
  form3freq = 2400
  form4freq = 2600
  form5freq = 2900

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -11)
  form3amp = ampdb(84 + -21)
  form4amp = ampdb(84 + -20)
  form5amp = ampdb(84 + -40)

  form1band = 40
  form2band = 80
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

bu:
  form1freq = 350  // Bass /u/
  form2freq = 600
  form3freq = 2400
  form4freq = 2675
  form5freq = 2950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -20)
  form3amp = ampdb(84 + -32)
  form4amp = ampdb(84 + -28)
  form5amp = ampdb(84 + -36)

  form1band = 40
  form2band = 80
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

tn:                // tenor
  olaps = 5
  if vowel == 0 igoto ta
  if vowel == 1 igoto te
  if vowel == 2 igoto ti
  if vowel == 3 igoto to
  if vowel == 4 igoto tu

ta:
  form1freq = 650  // Tenor /a/
  form2freq = 1080
  form3freq = 2650
  form4freq = 2900
  form5freq = 3250

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -6)
  form3amp = ampdb(84 + -7)
  form4amp = ampdb(84 + -8)
  form5amp = ampdb(84 + -22)

  form1band = 80
  form2band = 90
  form3band = 120
  form4band = 130
  form5band = 140
  igoto pv

te:
  form1freq = 400  // Tenor /e/
  form2freq = 1700
  form3freq = 2600
  form4freq = 3200
  form5freq = 3580

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -14)
  form3amp = ampdb(84 + -12)
  form4amp = ampdb(84 + -14)
  form5amp = ampdb(84 + -20)

  form1band = 70
  form2band = 80
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

ti:
  form1freq = 290  // Tenor /i/
  form2freq = 1870
  form3freq = 2800
  form4freq = 3250
  form5freq = 3540

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -15)
  form3amp = ampdb(84 + -18)
  form4amp = ampdb(84 + -20)
  form5amp = ampdb(84 + -30)

  form1band = 40
  form2band = 90
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

to:
  form1freq = 400  // Tenor /o/
  form2freq = 800
  form3freq = 2600
  form4freq = 2800
  form5freq = 3000

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -10)
  form3amp = ampdb(84 + -12)
  form4amp = ampdb(84 + -12)
  form5amp = ampdb(84 + -26)

  form1band = 40
  form2band = 80
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

tu:
  form1freq = 350  // Tenor /u/
  form2freq = 600
  form3freq = 2700
  form4freq = 2900
  form5freq = 3300

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -20)
  form3amp = ampdb(84 + -17)
  form4amp = ampdb(84 + -14)
  form5amp = ampdb(84 + -26)

  form1band = 40
  form2band = 60
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

ct:                // countertenor
  olaps = 6
  if vowel == 0 igoto cta
  if vowel == 1 igoto cte
  if vowel == 2 igoto cti
  if vowel == 3 igoto cto
  if vowel == 4 igoto ctu

cta:
  form1freq = 660  // Countertenor /a/
  form2freq = 1120
  form3freq = 2750
  form4freq = 3000
  form5freq = 3350

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -6)
  form3amp = ampdb(84 + -23)
  form4amp = ampdb(84 + -24)
  form5amp = ampdb(84 + -38)

  form1band = 80
  form2band = 90
  form3band = 120
  form4band = 130
  form5band = 140
  igoto pv

cte:
  form1freq = 440  // Countertenor /e/
  form2freq = 1800
  form3freq = 2700
  form4freq = 3000
  form5freq = 3300

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -14)
  form3amp = ampdb(84 + -18)
  form4amp = ampdb(84 + -20)
  form5amp = ampdb(84 + -20)

  form1band = 70
  form2band = 80
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

cti:
  form1freq = 270  // Countertenor /i/
  form2freq = 1850
  form3freq = 2900
  form4freq = 3350
  form5freq = 3590

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -24)
  form3amp = ampdb(84 + -24)
  form4amp = ampdb(84 + -36)
  form5amp = ampdb(84 + -36)

  form1band = 40
  form2band = 90
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

cto:
  form1freq = 430  // Countertenor /o/
  form2freq = 820
  form3freq = 2700
  form4freq = 3000
  form5freq = 3300

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -10)
  form3amp = ampdb(84 + -26)
  form4amp = ampdb(84 + -22)
  form5amp = ampdb(84 + -34)

  form1band = 40
  form2band = 80
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

ctu:
  form1freq = 370  // Countertenor /u/
  form2freq = 630
  form3freq = 2750
  form4freq = 3000
  form5freq = 3400

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -20)
  form3amp = ampdb(84 + -23)
  form4amp = ampdb(84 + -30)
  form5amp = ampdb(84 + -34)

  form1band = 40
  form2band = 60
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

al:                // alto
  olaps = 7
  if vowel == 0 igoto aa
  if vowel == 1 igoto ae
  if vowel == 2 igoto ai
  if vowel == 3 igoto ao
  if vowel == 4 igoto au

aa:
  form1freq = 800  // Alto /a/
  form2freq = 1150
  form3freq = 2800
  form4freq = 3500
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -4)
  form3amp = ampdb(84 + -20)
  form4amp = ampdb(84 + -36)
  form5amp = ampdb(84 + -60)

  form1band = 80
  form2band = 90
  form3band = 120
  form4band = 130
  form5band = 140
  igoto pv

ae:
  form1freq = 400  // Alto /e/
  form2freq = 1600
  form3freq = 2700
  form4freq = 3300
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -24)
  form3amp = ampdb(84 + -30)
  form4amp = ampdb(84 + -35)
  form5amp = ampdb(84 + -60)

  form1band = 60
  form2band = 80
  form3band = 120
  form4band = 150
  form5band = 200
  igoto pv

ai:
  form1freq = 350  // Alto /i/
  form2freq = 1700
  form3freq = 2700
  form4freq = 3700
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -20)
  form3amp = ampdb(84 + -30)
  form4amp = ampdb(84 + -36)
  form5amp = ampdb(84 + -60)

  form1band = 50
  form2band = 100
  form3band = 120
  form4band = 150
  form5band = 200
  igoto pv

ao:
  form1freq = 450  // Alto /o/
  form2freq = 800
  form3freq = 2830
  form4freq = 3500
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -9)
  form3amp = ampdb(84 + -16)
  form4amp = ampdb(84 + -28)
  form5amp = ampdb(84 + -55)

  form1band = 70
  form2band = 80
  form3band = 100
  form4band = 130
  form5band = 135
  igoto pv

au:
  form1freq = 325  // Alto /u/
  form2freq = 700
  form3freq = 2530
  form4freq = 3500
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -12)
  form3amp = ampdb(84 + -30)
  form4amp = ampdb(84 + -40)
  form5amp = ampdb(84 + -64)

  form1band = 50
  form2band = 60
  form3band = 170
  form4band = 180
  form5band = 200
  igoto pv

sp:                // soprano
  olaps = 8
  if vowel == 0 igoto sa
  if vowel == 1 igoto se
  if vowel == 2 igoto si
  if vowel == 3 igoto so
  if vowel == 4 igoto su

sa:
  form1freq = 800  // Soprano /a/
  form2freq = 1150
  form3freq = 2900
  form4freq = 3900
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -6)
  form3amp = ampdb(84 + -32)
  form4amp = ampdb(84 + -20)
  form5amp = ampdb(84 + -50)

  form1band = 80
  form2band = 90
  form3band = 120
  form4band = 130
  form5band = 140
  igoto pv

se:
  form1freq = 350  // Soprano /e/
  form2freq = 2000
  form3freq = 2800
  form4freq = 3600
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -20)
  form3amp = ampdb(84 + -15)
  form4amp = ampdb(84 + -40)
  form5amp = ampdb(84 + -56)

  form1band = 60
  form2band = 100
  form3band = 120
  form4band = 150
  form5band = 200
  igoto pv

si:
  form1freq = 270  // Soprano /i/
  form2freq = 2140
  form3freq = 2950
  form4freq = 3900
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -12)
  form3amp = ampdb(84 + -26)
  form4amp = ampdb(84 + -26)
  form5amp = ampdb(84 + -44)

  form1band = 60
  form2band = 90
  form3band = 100
  form4band = 120
  form5band = 120
  igoto pv

so:
  form1freq = 450  // Soprano /o/
  form2freq = 800
  form3freq = 2830
  form4freq = 3800
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -11)
  form3amp = ampdb(84 + -22)
  form4amp = ampdb(84 + -22)
  form5amp = ampdb(84 + -50)

  form1band = 70
  form2band = 80
  form3band = 100
  form4band = 130
  form5band = 135
  igoto pv

su:
  form1freq = 325  // Soprano /u/
  form2freq = 700
  form3freq = 2700
  form4freq = 3800
  form5freq = 4950

  form1amp = ampdb(84 + 0)
  form2amp = ampdb(84 + -16)
  form3amp = ampdb(84 + -35)
  form4amp = ampdb(84 + -40)
  form5amp = ampdb(84 + -60)

  form1band = 50
  form2band = 60
  form3band = 170
  form4band = 180
  form5band = 200
  igoto pv

numcrunch:

  // pitch, vibrato and amplitude controls

  vibdepth:k = linseg:k(0, 4, 1, p3 - 4, 0)
  vib:k = oscil:k(2 * vibdepth, 5, 1)

  rand1:k = randi:k(0.7, 4)
  rand2:k = randi:k(0.3, 6)
  krand:k = rand1 + rand2
  fund:k = vib + krand

  env:k = linseg:k(p8, 0.1, 1.3, 0.1, 1, p3 - 0.4, 1, 0.2, p9)
  rand3:k = randi:k(0.2, 4)
  amp:k = env + rand3 - 0.1

  knote:k = expseg:k(pnote, 0.2, inote, p3 - 0.2, inote)
  kpitch:k = knote + fund

  // formant function generators

  kform1:k = linseg:k(pform1, p12 / 2, form1freq, p3 - p12, form1freq, p12 / 2, nform1)
  kform2:k = linseg:k(pform2, p12 / 2, form2freq, p3 - p12, form2freq, p12 / 2, nform2)
  kform3:k = linseg:k(pform3, p12 / 2, form3freq, p3 - p12, form3freq, p12 / 2, nform3)
  kform4:k = linseg:k(pform4, p12 / 2, form4freq, p3 - p12, form4freq, p12 / 2, nform4)
  kform5:k = linseg:k(pform5, p12 / 2, form5freq, p3 - p12, form5freq, p12 / 2, nform5)

  // formants

  aform1:a = fof(form1amp * amp, kpitch, kform1, 1, form1band, 0.003, 0.01, 0.007, olaps, 1, 1, p3 + p3 / inote)
  aform2:a = fof(form2amp * amp, kpitch, kform2, 1, form2band, 0.003, 0.01, 0.007, olaps, 1, 1, p3 + p3 / inote)
  aform3:a = fof(form3amp * amp, kpitch, kform3, 1, form3band, 0.003, 0.01, 0.007, olaps, 1, 1, p3 + p3 / inote)
  aform4:a = fof(form4amp * amp, kpitch, kform4, 1, form4band, 0.003, 0.01, 0.007, olaps, 1, 1, p3 + p3 / inote)
  aform5:a = fof(form5amp * amp, kpitch, kform5, 1, form5band, 0.003, 0.01, 0.007, olaps, 1, 1, p3 + p3 / inote)

  // summation of formants and output

  avx:a = (aform1 + aform2 + aform3 + aform4 + aform5) / p13
  outall avx / 47490
endin
</CsInstruments>
<CsScore>
t 0 120

// pnote note voice vowel stamp endamp pvowel nvowel chtime norm
i 1 0 3 2.00 6.00 0 1 0 1 0 2 1 1
i 1 + . 6.00 6.04 . 2 1 . 1 3 . .
i 1 + . 6.04 6.07 . 3 . . 2 4 . .
i 1 + . 6.07 7.00 . 4 . 0 3 0 . .
e
</CsScore>
</CsoundSynthesizer>
