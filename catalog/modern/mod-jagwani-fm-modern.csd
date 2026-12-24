<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-jagwani-fm-modern.csd: Generative FM
// Aman Jagwani. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

chn_a "reverbsendl", 3
chn_a "reverbsendr", 3
chn_a "delaysend", 3
seed 0

// This is a generative instrument consisting of fm-based sounds only.
// The instruments from John Chowning's paper were modified and adapted for this context. Some variations include adding breath textures, filters etc.
// The generative techniques here include varying note rates, call and response and interplay between harmonic structures
// The noise based wind instrument is also FM and it sometimes whistles in key with the piece

instr 99                                            // master clock
  subdiv:i = 4
  gbpm@global:i = 80
  gdur@global:i = ((60 / gbpm) / subdiv)            // duration of each note at chosen subdiv
  kmetro:k = metro((gbpm / 60) * subdiv)            // Metro clocking at chosen subdivision (16th notes)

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
endin

instr 98                                            // sequencer
  gswitch@global:k = metro((gbpm * 0.33) / 60)

  // Trigger two voices of brass instrument with varying rate
  gbrassrate@global:k = trandom(gswitch, 32, 95)
  gbrassrate = int(gbrassrate)
  if (gcount % gbrassrate == 0) then
  gbrasstrig@global:k = 1
  else
  gbrasstrig = 0
  endif
  schedkwhen gbrasstrig, 0, 2, 1, 0, gdur * gbrassrate
  schedkwhen gbrasstrig, 0, 2, 1, 0, gdur * gbrassrate

  // Trigger two voices of clarinet instrument with varying rate
  gwwrate@global:k = trandom(gswitch, 32, 95)
  gwwrate = int(gwwrate)
  if (gcount % gwwrate == 0) then
  gwwtrig@global:k = 1
  else
  gwwtrig = 0
  endif
  schedkwhen gwwtrig, 0, 2, 2, 0, gdur * gwwrate
  schedkwhen gwwtrig, 0, 2, 2, 0, gdur * gwwrate

  // Trigger marimba based on randomly generated number of brass events
  marchance:k = trandom(gswitch, 4, 10)
  marchance = int(marchance)
  mardur:k = trandom(gswitch, 3, 12)
  marcount:k init 0
  if gbrasstrig == 1 then
  marcount += 1
  endif
  if marcount % marchance == 0 then
  martrig:k = 1
  else
  martrig = 0
  endif
  schedkwhen martrig, 0, 1, 96, 0, mardur

  // Trigger fractal instrument based on randomly generated number of clarinet events
  fracchance:k = trandom(gswitch, 4, 10)
  fracchance = int(fracchance)
  fracdur:k = trandom(gswitch, 0, 3)
  fraccount:k init 0
  if gwwtrig == 1 then
  fraccount += 1
  endif
  if fraccount % fracchance == 0 then
  fractrig:k = 1
  else
  fractrig = 0
  endif
  schedkwhen fractrig, 0, 1, 95, 0, fracdur
endin

instr 96                                            // marimba seq
  kswitch:k = metro(gbpm / 60)
  marrate:k = trandom(kswitch, 1, 5)
  marrate = int(marrate)
  if (gcount % marrate == 0) then
  martrig:k = 1
  else
  martrig = 0
  endif
  schedkwhen martrig, 0, 1, 3, 0, gdur * marrate
endin

instr 95                                            // fractal seq
  kswitch:k = metro(gbpm / 60)
  fracrate:k = trandom(kswitch, 0, 5)
  fracrate = int(fracrate)
  if (gcount % fracrate == 0) then
  fractrig:k = 1
  else
  fractrig = 0
  endif
  schedkwhen fractrig, 0, 1, 4, 0, gdur * fracrate
endin

instr 97                                            // scales
  ScaleSelect:i = 2
  if ScaleSelect == 1 then
  giNotes@global:i[] = fillarray:i(0, 5, 5, 7, 9, 12, 14, 17) // Major
  elseif ScaleSelect == 2 then
  giNotes = fillarray:i(0, 3, 3, 7, 10, 12, 17, 19) // minor
  elseif ScaleSelect == 3 then
  giNotes = fillarray:i(0, 0, 3, 17, 7, 9, 12, 19)  // Dorian
  endif

  gioffset@global:i[] = fillarray:i(-12, 0, 12)
endin

instr 1                                             // modified brass sound closer to flugelhorn
  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.2
  cps:k = cpsmidinn(note + 60 + offset)
  modf:k = cps
  dur:i = p3
  env:a = linseg:a(0, dur / 6, 1, dur / 6, 0.75, dur / 2, 0.65, dur / 6, 0)
  indx:a = linseg:a(0, (dur / 4) + rnd(0.3), 2, dur / 12, 1.5, dur / 2, 0.65, dur / 6, 0)
  beta:k = rspline:k(0.01, 0.3, 0.05, 0.5)
  breath:a = noise(amp * 0.07, 0.6 + beta)
  breath = butterhp(breath, 1000)

  mod:a = oscili:a(indx * modf, modf + rnd(2), -1, 0.25)
  car:a = oscili:a(1, cps + mod)

  aout:a = ((car * amp) + breath) * env
  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  al:a, ar:a pan2 aout, kpan

  outs (al * amp * 0.15) * 9.8, (ar * amp * 0.2) * 9.8
  chnmix al * 0.2, "reverbsendl"
  chnmix ar * 0.2, "reverbsendr"
endin

instr 2                                             // modified clarinet
  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.2

  cps:k = cpsmidinn(note + 48 + offset)
  modf:k = cps * (3)

  dur:i = p3
  env:a = linseg:a(0, 0.3 * dur, 1, 0.24 * dur, 1, 0.26 * dur, 0)
  indx:a = linseg:a(0, 0.1, 3, 0.1 * dur + rnd(0.2), 2, 0.44 * dur, 2, 0.05 * dur, 2)
  mod:a = oscili:a(indx * modf, modf + rnd(1), -1, 0.25)
  car:a = oscili:a(1, cps + mod)

  breathcf:k = rspline:k(3000, 12000, 0.1, 4)

  breath:a = pinker()
  breath = butterlp(breath, breathcf)
  breath = butterhp(breath, 1000)

  aout:a = (car + (breath * 0.6)) * amp * env

  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  al:a, ar:a pan2 aout, kpan

  outs (al * amp * 0.2) * 9.8, (ar * amp * 0.15) * 9.8
  chnmix al * 0.2, "reverbsendl"
  chnmix ar * 0.2, "reverbsendr"
endin

instr 3                                             // marimba
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.3 + rnd(0.5)
  dur:i = p3
  note = cpsmidinn(note + 60)

  indx:a = expon:a(50, dur / 2, 0.0001)
  env:a = expseg:a(0.001, 0.001, 0.05, dur, 0.0001)

  a1:a = oscili:a(1, note)
  a2:a = oscili:a(1, note + rnd(2))

  mod1:a = oscili:a(indx * (note * 4), note * 4, -1, 0.25)
  car1:a = oscili:a(1.5, note * 2)

  mod2:a = oscili:a(indx * (note * 4), note * 4, -1, 0.25)
  car2:a = oscili:a(1.5, (note * 2) + rnd(2))

  al:a = (a1 + car1) * env * amp
  ar:a = (a2 + car2) * env * amp

  outs (al * 0.6) * 9.8, (ar * 0.6) * 9.8
  chnmix al * 0.6, "reverbsendl"
  chnmix ar * 0.6, "reverbsendr"
  chnmix (al + ar) * 0.5, "delaysend"
endin

instr 4                                             // FM spline fractals
  ioffset:i[] = fillarray:i(-12, 0, 12)
  randomoff:i = random:i(0, 2)
  randomoff = int(randomoff)
  off:i = ioffset[randomoff]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.01 + rnd(0.01)
  dur:i = p3
  cps:k = cpsmidinn(note + 60 + off)
  modf1:k = cps * 3
  modf2:k = cps
  indx1:a = rspline:a(0, 2, 0.1, 1)
  indx2:a = rspline:a(0, 2, 0.1, 1)
  env:a = expseg:a(0.001, dur * 0.2, amp, dur * 0.9, 0.001)
  mod1:a = oscili:a(indx1 * modf1, modf1 + rnd(1), -1, 0.25)
  mod2:a = oscili:a(indx1 * modf2, modf2 + rnd(1), -1, 0.25)
  car:a = oscili:a(env, cps + mod1 + mod2)

  kpan:k = rspline:k(-0.5, 0.5, 0.1, 0.4)
  al:a, ar:a pan2 car, kpan

  outs (al * 0.4) * 9.8, (ar * 0.4) * 9.8

  chnmix al, "reverbsendl"
  chnmix ar, "reverbsendr"
  chnmix (al + ar) * 0.5, "delaysend"
endin

instr 5                                             // FM noise
  kswitch:k = metro(gbpm / 60)
  index:k = trandom(kswitch, 0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.1
  cps:k = cpsmidinn(note + 72)
  modf:k = rspline:k(cps / 2, cps * 2, 0.2, 2)
  randrate:k = rspline:k(0.2, 1, 0.1, 0.4)

  // When these values approach 0, there will be echos of tonal notes
  rand1:k = randi:k(1, randrate)
  rand2:k = randi:k(1, randrate)

  mod1:a = randh:a(modf, 6000)
  mod2:a = randh:a(modf, 6000)
  car1:a = oscili:a(amp, cps + (mod1 * rand1))
  car2:a = oscili:a(amp, cps + (mod2 * rand2))

  car1 = butterhp(car1, 1000)
  car2 = butterhp(car2, 1000)

  freq1:k = rspline:k(0, 10000, 0.1, 1)
  freq2:k = rspline:k(0, 10000, 0.1, 1)
  car1 = reson(car1, 4000 + freq1, 1000, 1)
  car2 = reson(car2, 4000 + freq2, 1000, 1)

  env:a = linen:a(amp, 1, p3, 4)
  outs (car1 * env) * 9.8, (car2 * env) * 9.8
endin

instr 10                                            // reverbsc
  revl:a = chnget:a("reverbsendl")
  revr:a = chnget:a("reverbsendr")
  kfb:k init 0.8
  kcf:k init 8000
  revl = butterhp(revl, 300)
  revr = butterhp(revr, 300)
  al:a, ar:a reverbsc revl, revr, kfb, kcf
  outs (al * 0.5) * 9.8, (ar * 0.5) * 9.8
  chnclear "reverbsendl"
  chnclear "reverbsendr"
endin

instr 11                                            // delay
  del:a = chnget:a("delaysend")
  hpf:k init 300
  lpf:k init 8000
  lpfmod1:k = lfo:k(1000, 4)
  lpfmod2:k = lfo:k(1000, 5)
  kfb:k = randi:k(0.5, 2)
  irates:i[] = fillarray:i(1, 2, 4, 8, 16, 32, 64, 128, 256, 512)
  delayrate:k = 8
  afb:a init 0
  del = butterhp(del, hpf)
  kdelay:k = ((gdur * irates[delayrate])) * 4 * 100

  delayl:a = vdelay(del + afb, kdelay, 500)
  adelayr:a = vdelay(del + afb, kdelay * 0.75, 500)

  delayl = butterlp(delayl, lpf + lpfmod1)
  adelayr = butterlp(adelayr, lpf + lpfmod2)
  afb = ((delayl + adelayr) * 0.5) * kfb

  outl:a, outr:a freeverb delayl, adelayr, 0.4, 0.3

  al:a = ntrpol:a(delayl, outl, 0.5)
  ar:a = ntrpol:a(adelayr, outr, 0.5)

  outs (al * 0.6) * 9.8, (ar * 0.6) * 9.8

  chnclear "delaysend"
endin
</CsInstruments>
<CsScore>
i 99 0 36
i 97 0 36
i 98 0 36
i 5  0 36
i 11 0 36
i 10 0 36
</CsScore>
</CsoundSynthesizer>
