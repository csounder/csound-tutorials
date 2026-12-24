<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-wavestation-modern.csd: A Wavestation at Random
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab2@global:i = ftgen(2, 0, 2048, 10, 0, 1)
Tab3@global:i = ftgen(3, 0, 2048, 10, 0, 0, 1)
Tab4@global:i = ftgen(4, 0, 2048, 10, 0, 0, 0, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, .01, 513, 1)

// Korg Wavestation Simulation
// This implements a kind of vector synthesis,
// similar to that used in the Korg Wavestation,
// which mixes 4 sounds based on the position of
// a joystick, located on the front panel of the
// synth. In this simulation, the four sounds
// are simply 4 oscils containing 4 different
// wave functions. The 4 sounds are "located"
// in the 4 "corners of a room". Since we have
// no joystick, we generate a random x/y
// position in the "room" and create a mix
// of the 4 sounds, based on that position.
// The random x and y values are produced using
// two csound randi units, both running at 5Hz.
// This results in an x/y position that meanders
// around the room, causing a constantly shifting
// mix of the 4 sounds. This orchestra code was
// generated using Patchwork, which is why there
// are no line-by-line comments. (Sorry.)
// RP

instr 1
  iseed:i = p9
  fna:i = p12
  rise:i = p6
  ihz:i = cpspch(p4)
  decay:i = p7
  fnb:i = p13
  rndhz:i = p10
  evfn:i = p8
  fnc:i = p14
  panhz:i = p11
  fnd:i = p15
  env:k = envlpx:k(p5, rise, p3, decay, evfn, 1, 0.01)
  kpan:k = randi:k(0.5, panhz, iseed)
  kx:k = randi:k(0.5, rndhz, iseed)
  ky:k = randi:k(0.5, rndhz, 1 - iseed)
  kx = (kx) + (0.5)
  ky = (ky) + (0.5)
  kpan = (kpan) + (0.5)
  k1minx:k = (1) - (kx)
  k1miny:k = (1) - (ky)
  ka:k = (k1minx) * (k1miny)
  kb:k = (k1minx) * (ky)
  kd:k = (kx) * (k1miny)
  kc:k = (kx) * (ky)
  aw2:a = oscili:a(kb, ihz, fnb)
  aw1:a = oscili:a(ka, ihz, fna)
  aw4:a = oscili:a(kd, ihz, fnd)
  aw3:a = oscili:a(kc, ihz, fnc)
  aw5:a = (aw1) + (aw2)
  aw6:a = (aw3) + (aw4)
  w10:a = (aw5) + (aw6)
  aw7:a = (w10) * (env)
  aw8:a = (sqrt(kpan)) * (aw7)
  aw9:a = (aw7) * (sqrt(1 - kpan))
  outs aw8, aw9
endin
</CsInstruments>
<CsScore>
// Test score for the Wavestation Orchestra

// Four different sine tables, simply containing different partials

//   pch   amp    ris dec efn iseed rhz phz fa fb fc fd

i 1 0 20 9.00 .244 3 3 5 .0123 5 2 1 2 3 4

i 1 4 16 9.03 . . . . .1234

i 1 7 13 9.02 . . . . .2345

i 1 12 8 8.11 . . . . .3456

e
</CsScore>
</CsoundSynthesizer>
