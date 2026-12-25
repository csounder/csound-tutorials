<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-reinit-sequencer-modern.csd: A Sequencer from reinit
// Aidan Collins. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab61@global:i = ftgen(61, 0, 8, -2, 3, 0.07, 0.02, 0.00, 0, 0, 0, 0)
Tab62@global:i = ftgen(62, 0, 8, -2, 3, 0.07, 0.00, 0.02, 0, 0, 0, 0)
Tab63@global:i = ftgen(63, 0, 8, -2, 4, 0.07, 0.00, 0.02, 0.00, 0, 0, 0)
Tab71@global:i = ftgen(71, 0, 8, -2, 3, 1, 1, 1, 0, 0, 0, 0)
Tab72@global:i = ftgen(72, 0, 8, -2, 3, 1, 0.001, 1, 0, 0, 0, 0)
Tab73@global:i = ftgen(73, 0, 8, -2, 4, 1, 0.001, 1, 0.001, 0, 0, 0)
Tab30@global:i = ftgen(30, 0, 4096, 10, 1)
Tab31@global:i = ftgen(31, 0, 1024, 9, 1, 3, 0, 3, 1, 0, 9, .3333, 180)

// Aidan Collins
// 12.04, revised 2.25.05
// reinit table look up instrument.

grvb@global:a init 0

instr 1
  // get score information
  amp:i = p4
  fnotes:i = p5
  fdyn:i = p6
  oct:i = 8
  methp:i = p7  // parameter value of pluck opcode
  sndlvl:i = p8

  irt:i = 1     // change this value to a <1 to speed up, > 1 to slow

  // declicker
  envc:k = linen:k(1, 0.01, p3, 0.01)

  // lookup length of tables
  // The number at index 0 is the arbitrary set pattern length

  num:i = table:i(0, fnotes)
  numd:i = table:i(0, fdyn)

  idxn:i = 1
  dxr:i = 1

  // make slow shallow pan around placement location
  klfo:k = oscil:k(0.1, 0.2, 30)
  kpan:k = klfo + 0.7

  // read other tables at rate of 1/length
  kdxn:k init 0
  kdxd:k init 0

  kdxn = phasor:k((1 / num) * (1 / irt), 0)
  kdxd = phasor:k((1 / numd) * (1 / irt), 0)

start:

  // and just take an i rate of the phasors here

  // need to do i() in a seperate step, was messing up first loop of cycle when i() was in another expression

  ntemp:i = i(kdxn)
  dtemp:i = i(kdxd)

  idxn = ntemp * num + 1
  idxd:i = dtemp * numd + 1

  // get note
  iprint:i = ntemp
  note:i = table:i(idxn, fnotes)
  cps:i = cpspch(note + oct)

  // get dynamic table info
  lvl:i = table:i(idxd, fdyn)
  lvl = lvl

  // radomness for note env.
  irand:i = random:i(0.05, 0.2)

  // get gap time (rhythm)
  time:i = 1 * irt

  timout 0, time, resume
  reinit start

resume:

  kline:k = line:k(cps * 10, time, cps * 2)
  env:k = expseg:k(0.0001, time * 0.05, lvl, time * 0.9, lvl, time * 0.05, 0.001)
  env2:k = expseg:k(0.0001, time * irand, lvl, time * (1 - (2 * irand)), lvl, time * irand, 0.001)

  ap:a = pluck(amp * env, (cps), cps, 30, 3, methp)
  ap2:a = pluck(amp * env2, (cps * 0.5), cps * 0.99, 30, 3, methp)

  ap = butterlp(ap, kline)
  ap2 = butterlp(ap2, kline * 2)

  grvb = (ap + ap2) * 0.2 * envc * sndlvl

  outs (ap + ap2) * 0.5 * kpan * envc, (ap + ap2) * 0.5 * (1 - kpan) * envc
endin

instr 11

  ar:a = nreverb(grvb, 4, 1)

  outs ar, ar

  grvb = 0

endin
</CsInstruments>
<CsScore>
// note tables

// dynamics

// waveforms

//i start dur amp  note dyn meth  sndlvl
i 1 0     6   .854 61   71  0.001 .2
i . +     6   .    62   72  0.002 .3
i . +     8   .    63   73  0.003 .5

i 11 0 40
// f0 20000
</CsScore>
</CsoundSynthesizer>
