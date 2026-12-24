<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-genjam-1a-modern.csd: GenJam at 100
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .2)  // .2
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)  // .2 ;.2
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 512, -1, 512, 1)
Tab4@global:i = ftgen(4, 0, 1024, 7, 1, 1024, -1)  // SAW
Tab50@global:i = ftgen(50, 0, 1024, -19, 1, 0.5, 270, 0.5)
Tab20@global:i = ftgen(20, 0, 64, -2, 52, 60, 62, 67, 71)
Tab21@global:i = ftgen(21, 0, 64, -2, 51, 60, 62, 67, 71)
Tab40@global:i = ftgen(40, 0, 64, -2, 0, 4, 8)

gOutL@global:a init 0
gOutR@global:a init 0

// alwayson "metronome"
alwayson "sequence"
alwayson "Verb"
alwayson "chordchange"
alwayson "trigger"
alwayson "sequencer"
alwayson "clock"
seed 0

gtranspose@global:i = 0
instr 1999                                    // the end
  event_i "e", 0, 40
endin

instr clock                                   // master clock
  subdiv:i = 16
  gbpm@global:i = 100
  gidur@global:i = ((60 / gbpm) / subdiv)     // duration of each note at chosen subdiv
  kmetro:k = metro((gbpm / 60) * subdiv)      // Metro clocking at chosen subdivision (16th notes)

  // counter going up till isubdiv
RESET:
  gcount@global:k init 0
  if (kmetro == 1) then
  gcount += 1
  endif
  if (gcount == subdiv * 50) then
  reinit RESET
  endif
  rireturn

  gmetro@global:k = kmetro

endin

instr sequencer
  // triggering drums at chosen rate
  grate@global:k = 4
  if (gcount % grate == 0) then
  trig:k = 1
  else
  trig = 0
  endif

  // random values to weigh against chosen density of notes
  if trig == 1 then
  sinechance:k = random:k(0, 1)
  endif

  sinedensity:k = 0.2

  if sinechance < sinedensity then
  gtrigsine@global:k = 1
  elseif sinechance > sinedensity then
  gtrigsine = 0
  endif

  // printk2 gktrigsine

endin

instr trigger

  spline:k = rspline:k(0.1, 0.4, 0.01, 1)
  chordChange:k = metro(spline)
  schedkwhen chordChange, 0, 0, "chordchange", 0, 1

endin

instr chordchange

  ifn:i = 40
  chrdndx:i = random:i(0, 3)
  // kchrdndx phasor 2
  chrd:i = table:i(chrdndx, ifn)
  gtranspose = chrd
  // print gitranspose

endin

instr sequence

  note:i = random:i(40, 100)
  cps:i = cpsmidinn(int(note))
  amp:i = random:i(0, 127)

  spline:k = rspline:k(0, 4, 0.3, 15)
  trig_out:k = trigger(spline, 2, 2)

  phsrnd:i = random:i(0, 1)

  goscrng@global:k = oscili:k(1.25, 0.01, 3, phsrnd)
  goscrng = goscrng + 1.7
  // printk2 gkoscrng

  gkdur@global:k = rspline:k(0.1, 3, 0.01, 1)

  gmaxnum@global:k = rspline:k(1, 8, 0.01, 0.5)

  schedkwhennamed gtrigsine, 0, gmaxnum, "sine", 0, gkdur // , icps, 0.5

  // schedkwhennamed gkmetro, 0, 1, "Kick", 0, 1

endin

instr sine

  ipan:i = random:i(0, 1)

  // scale
  ifn:i = 20
  pchndx:i = random:i(0, 5)
  pch:i = table:i(pchndx, ifn)

  // ktone rspline 0, 0.5, 0.01, 0.3
  tonespline:k = rspline:k(0, 1, 0.01, 0.1)
  tonetrig:k = trigger(tonespline, 0.5, 1)
  // printk2 ktonetrig

  tonernd:k = trandom(tonetrig, -2, 1)

  kporttime:k = rspline:k(0.01, 0.1, 0.01, 0.2)
  iporttime:i = i(kporttime)

  ktone:k = port(tonernd, iporttime)

  // printk2 ktone

  brite:k = rspline:k(-2, 1, 0.002, 1)

  kattack:k = rspline:k(0.01, 0.05, 0.001, 0.1)
  // iattack = i(kattack)
  iattack:i = i(gkdur) * 0.1

  irelease:i = iattack * 2

  dur:i = i(gkdur) - iattack                  // -irelease

  Env:k = expsegr:k(0.01, iattack, 0.7, dur, 0.01, irelease, 0.01)
  // aSine oscili aEnv/8, cpsmidinn(ipch+gitranspose), 1
  aSine:a = hsboscil(Env / 8, ktone, brite, cpsmidinn(pch + gtranspose), 1, 50)

  outs (aSine * ipan) * 3.7, (aSine * (1 - ipan)) * 3.7

  rvbgain:i = 0.1

  gOutL = gOutL + (aSine * rvbgain)
  gOutR = gOutR + (aSine * rvbgain)

endin

instr MIDI

  gFreqCC@global:k init 63.5                  // controller 77, 0 to 127
  gMdwhl@global:k init 0                      // controller 1, 0 to 127

  cps:i = cpsmidinn(p4)
  amp:i = 0.15                                // p5/127
  gampsynth@global:i = amp
  gcpssynth@global:k = cps                    // set global variable for oscillator frequency to MIDI freq.
  // coexisting notes are piled up so that the lasat note played will dictate the value of gkcps
  // gkpb    init 0
  // midipitchbend gkpb, 0.5, 2
  gpbsynth@global:k = pchbend:k(1, 2)
  // gkpbsynth   portk   gkpbsynth, 0.01
  // gkpbs    scale2 gkpb, mtof(-2), mtof(2), -1, 1, 0.001
  // printk2 gkpb
  // kcps    =    kcps+kpb

  // printk2 gkFreqCC

  // only turn instr 2 on for the first note of a legato phrase
  if active:i(p1) == 1 then
  alwayson "synthlead"
  endif

endin

instr synthlead

  rvbgain:i = 0.2

  // kGS     gainslider gkMdwhl
  Mdwhl:k = scale2:k(gMdwhl, 0, 1, 0, 127, 0.01)
  Vibdpth:k = scale2:k(Mdwhl, 0, 0.05, 0, 1, 0.01)

  Rate:k = 10
  RtRnge:k = scale(Mdwhl, Rate, 0)
  Vib:k = poscil:k(Vibdpth, RtRnge)

  // oscillator

  ifn:i = 1

  porttime:k = 0.005
  kport:k = porttime * linseg:k(0, 0.001, 1)  // change 0.05 for longer or shorter portamento times
  cps:k = portk(gcpssynth, kport)

  iA:i = 0.02
  iD:i = 4
  iS:i = 1
  iR:i = 0.1

  Env:a = expsegr:a(0.01, iA, 1, iD, iS, iR, 0.01)
  Env = Env * gampsynth
  a1:a = poscil:a(Env, (cps + (cps * gpbsynth)) * (1 + Vib), ifn)
  a1 *= linsegr:a(0, 0.01, 1, 0.01, 0)

  // filter

  icf:i = 15000 * gampsynth

  kcf:k = 15000
  res:k = 0.1
  // kcf     expsegr   0.01, iatt, icf, idec, islev, irel, 0.001

  Filt1:a = moogladder(a1, kcf * Env, res)

  kgainslider:k = gainslider(gFreqCC)
  scaled:k = scale2:k(kgainslider, 50, 20000, 0, 1, 0.015)

  Filt2:a = moogvcf2(Filt1, scaled, 0.1)

  aL:a = Filt2                                // *gaSC
  aR:a = Filt2                                // *gaSC

  outs aL * 3.7, aR * 3.7

  gOutL = gOutL + (Filt2 * rvbgain)
  gOutR = gOutR + (Filt2 * rvbgain)

  // when all MIDI notes (instr 1) have been released, turn this instrument off
  if active:k("MIDI") == 0 then
  turnoff2 "synthlead", 0, 0.3
  endif

endin

instr kick

  Env:a = expsegr:a(0.01, 0.01, 1, 1, 0.01, 0.1, 0.01)
  Amp:i = 0.8

  PchEnv:a = expsegr:a(0.01, 0.01, 1, 0.1, 0.01, 0.1, 0.01)

  aKick:a = oscili:a(Env * Amp, cpsmidinn(34) * (1 + (PchEnv * 2)), 2)

  outs aKick * 3.7, aKick * 3.7

endin

instr Verb

  // reverb

  rvbtime:i = 0.7

  aL:a, aR:a reverbsc gOutL, gOutR, rvbtime, 5000

  // aCL compress2 aL,

  outs aL * 3.7, aR * 3.7

  gOutL = 0
  gOutR = 0

endin
</CsInstruments>
<CsScore>
i 1999 0 40  // stops after 40 seconds
// WAVEFORMS

// SCALES

// CHORD PROGRESSIONS

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "MIDI" 0   0.57 48 100
i "MIDI" 0.6 0.57 55 80
i "MIDI" 1.2 0.57 60 90
i "MIDI" 1.8 0.57 63 85
i "MIDI" 2.4 0.57 67 95
i "MIDI" 3   0.57 72 110
i "MIDI" 3.6 0.57 70 90
i "MIDI" 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
