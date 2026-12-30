<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-ikenberry-stone-modern.csd: Stone
// Andrew Ikenberry. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -20, 1)

gverb@global:a init 0

// sine
instr 1

  dur:i = p3
  amp:i = p4
  frq:i = p5
  fun:i = p6
  atk:i = p7
  rel:i = p8
  verbsend:i = p9
  env:k = linen:k(amp, atk, dur, rel)
  sig:a = oscil:a(env, frq, fun)
  outs sig, sig
  gverb = gverb + sig * verbsend
endin

// saw
instr 2

  dur:i = p3
  frq:i = p5
  amp:i = p4
  fun:i = p6
  atk:i = p7
  rel:i = p8
  ifc:i = p9
  fc2:i = p10
  verbsend:i = p11
  env:k = linen:k(amp, atk, dur, rel)
  kfc:k = linseg:k(ifc, dur / 2, fc2, dur / 2, ifc)
  sig1:a = vco2(env, frq)
  filt1:a = moogladder(sig1, kfc, 0.2)
  outs filt1, filt1
  gverb = gverb + filt1 * verbsend
endin

// FM
instr 3

  dur:i = p3
  frq:i = p5
  amp:i = p4
  fun:i = p6
  atk:i = p7
  rel:i = p8
  car:i = p9
  mod:i = p10
  ndex:i = p11
  ifc:i = p12
  fc2:i = p13
  verbsend:i = p14
  env:k = linen:k(amp, atk, dur, rel)
  kfc:k = linseg:k(ifc, dur / 2, fc2, dur / 2, ifc)
  sig1:a = foscil(env, frq, car, mod, ndex, fun)
  filt1:a = moogladder(sig1, kfc, 0.4)
  outs filt1, filt1
  gverb = gverb + filt1 * verbsend
endin

// Granular
instr 4

  dur:i = p3
  frq:i = p5
  amp:i = p4
  fun:i = p6
  atk:i = p7
  rel:i = p8
  verbsend:i = p9
  density:i = p10
  env:k = linen:k(amp, atk, dur, rel)
  sig:a = grain(env, frq, density, 0.0003, 100, 0.03, 1, 2, 0.1)
  outs sig, sig
  gverb = gverb + sig * verbsend
endin

// Reverb
instr 10
  verbL:a, verbR:a reverbsc gverb, gverb, 0.9, 12000
  outs verbL, verbR
  gverb = 0
endin
</CsInstruments>
<CsScore>
// a 0 0 90

// Reverb
i 10 0 110

// instr strt dur amp frq fun atk rel verb

i 1 0 100 .458 40 1 .3 .3 .8

// instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 3 30 .214 80 1 10 5 400 700 .6

i 2 15 20 .183 360 1 10 5 100 500 .6
i 2 15 20 .183 720 1 10 5 100 500 .6

i 2 25 20 .214 80 1 10 5 400 500 .7

// instr strt dur amp frq fun atk rel car mod inde fc1 fc2 verb

i 3 8 15 .214 120 1 8 3 1 3 3 400 700 .3

i 3 15 15 .214 360 1 3 3 1 3 3 400 600 .3

// instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 33 10 .104 360 1 1 2 400 1300 .5

i 2 33 10 .104 400 1 1 2 500 1300 .5

//instr strt dur amp   freq fun atk rel verb density
i 4     34   10  .0488 360  1   2   3   0    17

i 4 34 10 .0488 720 1 2 3 0 17

// instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 35 30 .214 80 1 10 5 400 700 .6

// instr strt dur amp freq fun atk rel car mod index fc1 fc2 verb

i 3 37 30 .0916 100 1 4 3 1 3 10 300 800 0

// instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 51 5 .0854 360 1 1 2 400 1300 .5

i 2 51 5 .0854 400 1 1 2 500 1300 .5

//instr strt dur amp   freq fun atk rel verb density
i 4     51   5   .0427 720  1   1   1   0.6  40

i 4 51 5 .0427 360 1 1 1 0.6 40

// instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 53 20 .061 80 1 4 5 400 1000 .6

i 2 53 20 .061 100 1 3 5 400 1000 .6

// instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 60 10 .061 460 1 1 2 400 1300 .5

i 2 60 10 .061 500 1 1 2 500 1300 .5

//instr strt dur amp   freq fun atk rel verb density
i 4     60   10  .0366 460  1   3   3   0.2  16

i 4 60 10 .0366 820 1 3 3 0.2 16

// instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 63 30 .0916 80 1 10 5 400 1500 .6

i 2 63 30 .0916 100 1 10 5 400 1500 .7

// instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 70 30 .214 80 1 10 5 400 700 .6

// instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 73 10 .061 360 1 3 1 400 1500 .8

i 2 73 10 .061 360 1 3 1 400 1500 .8
</CsScore>
</CsoundSynthesizer>
