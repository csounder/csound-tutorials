<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fm103-modern.csd: FM 103: Three Carriers
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// FM instrument

// three parallel carriers
// four independent envelope generators
// independent modulation index

instr 3

  dur:i = p3
  caramp:i = (ampdbfs(p4)) / 3  // scale the output of my three carriers
  car1freq:i = p5
  car2freq:i = p6
  car3freq:i = p7
  ndex:i = p8
  modfreq:i = p9
  modindex:i = modfreq * ndex
  carwave:i = 1
  modwave:i = 1
  modrise:i = p10
  moddec:i = p11
  car1rise:i = p12
  car1dec:i = p13
  car2rise:i = p14
  car2dec:i = p15
  car3rise:i = p16
  car3dec:i = p17
  ndexscale1:i = p18            // scale the modulation index by a percentage 1 = 100%
  ndexscale2:i = p19
  ndexscale3:i = p20

  modamp:k = linen:k(modindex, modrise, dur, moddec)
  mod:a = oscil:a(modamp, modfreq, modwave)

  car1amp:k = linen:k(caramp, car1rise, dur, car1dec)
  car1:a = oscil:a(car1amp, car1freq + (mod * ndexscale1), carwave)

  car2amp:k = linen:k(caramp, car2rise, dur, car2dec)
  car2:a = oscil:a(car2amp, car2freq + (mod * ndexscale2), carwave)

  car3amp:k = linen:k(caramp, car3rise, dur, car3dec)
  car3:a = oscil:a(car3amp, car3freq + (mod * ndexscale3), carwave)

  outall car1 + car2 + car3     // scaling the output
endin
</CsInstruments>
<CsScore>
// Fm instrument

// Three Parallel Carriers
// Four Independent Envelope Generators
// Independent Modulation Index

// idur = p3
// icaramp = (ampdb(p4))/3
// icar1freq = p5
// icar2freq = p6
// icar3freq = p7
// index = p8
// imodfreq = p9
// imodrise = p10
// imoddec = p11
// icar1rise = p12
// icar1dec = p13
// icar2rise = p14
// icar2dec = p15
// icar3rise = p16
// icar3dec = p17
// indexscale1 = p18
// indexscale2 = p19
// indexscale3 = p20

i 3 0 10 -1.4 100 103 98 5 100 5 1 .1 .5 4 2 7 1 1 1.5 2
s
i 3 0 10 -1.4 100 200 400 10 200 7 2 4 1 1 6 9 1 .5 1 .3
e
</CsScore>
</CsoundSynthesizer>
