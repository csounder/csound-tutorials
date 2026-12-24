<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-franken-modern.csd: Frankenstein's Blender
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab10@global:i = ftgen(10, 0, 1024, -5, .6, 256, .01, 0, .6, 128, .6, 128, .025, 256, .3, 256, .4)
Tab11@global:i = ftgen(11, 0, 1024, -5, .6, 1024, .6)

zakinit 50, 50

// frankenstein's blender
instr 10

  dur:i = p3
  sndin:i = p4
  ilptim:i = p5
  offst:i = p6

  klptim:k = oscili:k(1, 1 / dur, ilptim)
  offs:k = rand:k(offst)
  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)

loop1:

  loop:i = rnd(i(klptim))

  amp:k = linseg:k(0, loop / 2, 1, loop / 2, 0)

  a1:a = diskin:a("hamlet.aif", 1, i(offs) + offst + 0.01)

  a2:a = a1
  out1:a = a1 * amp
  out2:a = a2 * amp

  // when the time runs out reinitialize
  timout 0, loop, cont1
  reinit loop1
cont1:
  outs out1 * dclick, out2 * dclick

endin

// frankenstein's blender stereo
instr 11

  dur:i = p3
  sndin:i = p4
  lptimtab:i = p5
  offst:i = p6
  chan:i = p7
  zero:a init 0
  icount:i = 0
  cntp1:i = 1

  offs:k = rand:k(offst)
  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)
  icount = frac((icount + 1) / 256) * 256
  cntp1 = frac((cntp1 + 1) / 256) * 256

loop1:
  // iloop    =         i(rnd(klptim))
  lptim1:i = table:i(icount, lptimtab)
  lptim:i = (lptim1 + 1) / 2
  lptmp11:i = table:i(cntp1, lptimtab)
  lptmp1:i = (lptmp11 + 1) / 2
  loop:i = lptim
  amp:k = linseg:k(0, 0.01, 1, loop - 0.02, 1, 0.01, 0)

  a1:a = diskin:a("hamlet.aif", 1, i(offs) + offst + 0.01)

  a2:a = a1
  a1 = (chan=0 ? a1 : zero)
  a2 = (chan=1 ? a2 : zero)
  out1:a = a1 * amp
  out2:a = a2 * amp

  // when the time runs out reinitialize
  timout 0, lptmp1, cont1
  reinit loop1
cont1:

  outs out1 * dclick, out2 * dclick

endin

// sampler effects
instr 7

  dur:i = p3
  iamp:i = p4
  fqc:i = p5
  rattab:i = p6
  ratrat:i = p7
  pantab:i = p8
  mixtab:i = p9
  lptab:i = p10
  sndin:i = p11

  kpan:k = oscil:k(1, 1 / dur, pantab)                    // Panning
  mix:k = oscil:k(1, 1 / dur, mixtab)                     // Fading
  loop:k = oscil:k(1, 1 / dur, lptab)                     // Looping

loop1:
  prate:k = oscil:k(1, ratrat / loop, rattab)             // Pulse Rate
  kamp:k = linseg:k(0, 0.01, 1, i(loop) - 0.02, 1, 0.01, 0)

  // Amp     Fqc
  // a1, a2   diskin      isndin, ifqc
  a1:a = soundin("hamlet.aif")
  a2:a = a1
  aout:a = (a1 + a2) / 2 * kamp

  // when the time runs out reinitialize
  timout 0, i(loop), cont1
  reinit loop1
cont1:

  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // Output pan & fade

endin
</CsInstruments>
<CsScore>
//   Sta Dur SoundFile    LoopTime OffSet Channel
i 11 0   8   "hamlet.aif" 11       9      0
i 11 0   8   "hamlet.aif" 10       9      1
// I11  0    24   5          10        100     1
// I11  8    24   4          10        100     1
// I11  8    24   5          10        100     0

// I11  4    4    4          10        1       0
// I11  12   4    5          10        100     1
// I11  16   4    4          10        100     1
// I11  20   4    5          10        100     0
</CsScore>
</CsoundSynthesizer>
