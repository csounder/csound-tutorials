<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-random-bebop-modern.csd: Random Bebop
// Jonathan Bailey. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8, -2, .02, .04, .05, .07, .09, .10, .11, .12)  // table of offsets from "do" for bebop scale

instr blow
  amp:k = 10000
  cps:k = cpspch(p4)

  // set some default values for my call to the fmrhode instr, copied from ref
  kc1:k = 6
  kc2:k = 0
  vdepth:k = 0.01
  vrate:k = 3
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 2
  vfn:i = 1

  note:a = fmrhode(amp, cps, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  outall note / 14895

endin

// just loop a randomly played bebop scale at a given tempo
instr randbop

  key:k init 1       // key, 0 to 11: C | Db | D | Eb | E | F | Gb | G | Ab | A | Bb | B
  ktempo:k init 220  // bpm

  kcount:k init 0

  // convert key to an actual note value at initialization
  step:k = (key - 1) / 100
  note:k = 8.00 + step

  // figure out how long each note should last based on tempo
  dur:k = 60 / ktempo

  // figure out how many control cycles should loop between notes
  cycles:k = kr * dur

  if (kcount > cycles) then
  // pick a random note to play from my scale
  index:k = rand:k(int(7))
  offset:k = table:k(abs(index), 2)
  pch:k = note + offset

  event "i", "blow", 0, dur, pch
  kcount = 0
  else
  kcount = kcount + 1
  endif

endin
</CsInstruments>
<CsScore>
i "randbop" 0 20
e
</CsScore>
</CsoundSynthesizer>
