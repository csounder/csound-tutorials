<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bugs-incoming-modern.csd: Bugs, Incoming
// Darren Nelsen. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// "Bugs, Incoming"
// by Darren Nelsen
// An experiment in RM synthesis.
// Program note: Imagine giant, flying beetles coming in for a landing on your face.
// http://www.curiomusic.com
// Copyright 2008
// Licensed to the public under http://creativecommons.org/licenses/by-nc-sa/3.0/

instr RM
  tab_weird_pulse:i = chnget:i("com.curiomusic.global.weird.pulse")
  if (tab_weird_pulse == 0) then
  tab_weird_pulse = ftgen(0, 0, 65536, 10, 1, 0.75, 0.5, 0.25, 0.125, 0.0625)
  chnset tab_weird_pulse, "com.curiomusic.global.weird.pulse"
  endif

  dur:i = p3
  amp:i = p4
  carfrq:i = p5
  atk:i = p6
  dec:i = p7
  modfrq:k = linseg:k(2000, dur * 0.82, 1, dur * 0.09, 10, dur * 0.09, 10)
  ifn:i = tab_weird_pulse

  // panning
  ipan:i = p8
  kpan2:k = ipan * 3.14159265 * 0.5
  panl:k = cos(kpan2)
  panr:k = sin(kpan2)

  env:k = linen:k(amp, atk, dur, dec)                     // envelope
  carr:a = oscili:a(1, carfrq, ifn)                       // carrier
  mod:a = oscili:a(1, modfrq, ifn)                        // modulator
  sig:a = carr * mod                                      // modulation
  outs (env * sig * panl) / 32768, (env * sig * panr) / 32768 // output
endin
</CsInstruments>
<CsScore>
t 0 60

// p1 p2 p3 p4 p5 p6 p7 p8
//inst str dur amp   carr atk dec pan
i "RM" 0   60  13000 220  5   .01 .35
i "RM" 10  50  .     440  .   .   .65
i "RM" 20  40  .     660  .   .   .1
i "RM" 30  30  .     880  .   .   .9

e
</CsScore>
</CsoundSynthesizer>
