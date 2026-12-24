<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fm101-modern.csd: FM 101: One Pair
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// simple FM instrument with envelope generators.

instr 1

  dur:i = p3
  icaramp:i = p4
  carfreq:i = p5
  carwave:i = p6
  imodamp:i = p7
  modfreq:i = p8
  modwave:i = p9
  carrise:i = p10
  cardec:i = p11
  modrise:i = p12
  moddec:i = p13

  // output  unitgen    amplitude   frequency waveshape

  kmodamp:k = linen:k(imodamp, modrise, dur, moddec)
  mod:a = oscil:a(kmodamp, modfreq, modwave)

  kcaramp:k = linen:k(icaramp, carrise, dur, cardec)
  car:a = oscil:a(kcaramp, carfreq + mod, carwave)

  // unitgen input
  outall car
endin
</CsInstruments>
<CsScore>
// Simple FM Pair with Independnet Envelope Generators
// idur = p3
// icaramp = p4
// icarfreq = p5
// icarwave = p6
// index = p7
// imodfreq = p8
// imodindex = imodfreq * index
// imodwave = p9
// icarrise = p10
// icardec = p11
// imodrise = p12
// imoddec = p13

//  func#   start    size           gen routine    arguments

// f1 = sine wave

f 2 1 4096 10 1 0 .3 0 .5 0 .7 0

f 3 1 4096 10 .1 .3 .4 .5 .6 .1 .8 .1

f 0 2

i 1 0 .5 .458 220 1 2000 220 1 .1 .0 0 .5

s

f 0 2

i 1 0 .5 .458 300 1 2000 300 1 .1 .0 0 .5

s
f 0 2

i 1 2 .5 .458 280 1 2000 280 1 .1 .5 2 .5

s
f 0 2

i 1 03 3 .458 240 1 2000 240 1 .1 .5 2 .5

s

e
</CsScore>
</CsoundSynthesizer>
