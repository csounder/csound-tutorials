<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3706-modern.csd: A Gong, Read in All Directions
// Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Gong81@global:i = ftgen(81, 0, 524288, 1, "v81.flac", 0, 0, 0)  // GONG
Gong83@global:i = ftgen(83, 0, 524288, 1, "v83.flac", 0, 0, 0)  // HIGH GONG
Fn200@global:i  = ftgen(200, 0, 512, -7, 1, 205, .15, 51, .75, 51, .15, 205, 1)  // THE INDEX OF FIGURE 2
Fn201@global:i  = ftgen(201, 0, 512, -7, 0, 100, .5, 60, .1, 120, .8, 60, .35, 172, 1)  // ANOTHER PATH THROUGH THE SOUND

ggain@global:i = 2.4                  // level of the whole piece
instr 4                               // the table is read with a moving index
  idl:i = p4                          // p4: sound file length ( in sek.)
  roz1:i = p5                         // p5: index specification function length
  nr1:i = p6                          // p6: index specification function number
  roz2:i = p7                         // p7: sound file function length
  nr2:i = p8                          // p8: sound file function number
  famp:i = p9                         // p9: amplitude function (from 1 to 0)
  iamp:i = p10                        // p10: value of max amplitude (about 1)
  bal:i = p11                         // p11: panorama
  rev:i = p12                         // p12: add global reverb or not: 1 yes, 0 no
  filtr:i = p13                       // p13: add global filter or not: 1 yes, 0 no
  ind1:a = phasor:a(1 / idl)
  ind2:a = tablei:a(ind1 * roz1, nr1) // reading index
  aout:a = table:a(ind2 * roz2, nr2)  // reading sound
  if famp <= 1 goto contin1
  kamp:k = oscil:k(iamp, 1 / idl, famp) // amplitude
  goto contin2
contin1:
  kamp = famp
contin2:
  if filtr == 0 goto cont1
  gfiltr@global:a = aout
  goto cont2
cont1:
  ba1:k = bal * kamp
  ba2:k = (1 - bal) * kamp
  outch 1, ggain * (aout * ba1), 2, ggain * (aout * ba2)
cont2:
  if rev == 0 goto cont
  grev@global:a = aout
cont:
endin
</CsInstruments>
<CsScore>
// FIGURE 2, IN 12 SECONDS
//ins  strt  dur  len  ixlen  index  sndlen  sound  ampfn  amp  pan  rev  filt
i 4    0     12   12   512    200    316197  81     0.9    0    0.5  0    0

// TWO LEVELS: A LOW GONG, SLOW
//ins  strt  dur  len  ixlen  index  sndlen  sound  ampfn  amp  pan  rev  filt
i 4    13    45   45   512    200    316197  81     0.9    0    0.3  0    0

// ... AND A HIGH ONE, FASTER
//ins  strt  dur  len  ixlen  index  sndlen  sound  ampfn  amp  pan  rev  filt
i 4    15    22   11   512    201    270554  83     0.5    0    0.8  0    0
i 4    38    19   19   512    200    270554  83     0.5    0    0.8  0    0
</CsScore>
</CsoundSynthesizer>
