<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-jagwani-pop-modern.csd: Generative Pop
// Aman Jagwani. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)
seed 0

chn_a "reverbsend", 3
chn_a "delaysend", 3

instr 99                                  // master clock
  subdiv:i = 16
  gbpm@global:i = 100
  gdur@global:i = ((60 / gbpm) / subdiv)  // duration of each note at chosen subdiv
  kmetro:k = metro((gbpm / 60) * subdiv)  // Metro clocking at chosen subdivision (16th notes)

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

instr 98                                  // sequencer
  // triggering drums at chosen rate
  grate@global:k = 4
  if (gcount % grate == 0) then
  trig:k = 1
  else
  trig = 0
  endif

  gpluckrate@global:k = 4
  if (gcount % gpluckrate == 0) then
  plucktrig:k = 1
  else
  plucktrig = 0
  endif

  if plucktrig == 1 then
  pluckchance:k = random:k(0, 1)
  endif

  // random values to weigh against chosen density of notes
  if trig == 1 then
  kickchance:k = random:k(0, 1)
  snarechance:k = random:k(0, 1)
  hatchance:k = random:k(0, 1)

  endif

  kickdensity:k = 0.3
  snaredensity:k = 0.2
  hatdensity:k = 0.5
  pluckdensity:k = 0.3

  if kickchance < kickdensity then
  trigkick:k = 1
  elseif kickchance > kickdensity then
  trigkick = 0
  endif
  if snarechance < snaredensity then
  trigsnare:k = 1
  elseif snarechance > snaredensity then
  trigsnare = 0
  endif
  if hatchance < hatdensity then
  trighat:k = 1
  elseif hatchance > hatdensity then
  trighat = 0
  endif
  if pluckchance < pluckdensity then
  trigp:k = 1
  elseif pluckchance > pluckdensity then
  trigp = 0
  endif

  schedkwhen trig, 0, 1, 1, 0, gdur * grate, trigkick
  schedkwhen trig, 0, 1, 2, 0, gdur * grate, trighat
  schedkwhen trig, 0, 1, 3, 0, gdur * grate, trigsnare
  schedkwhen plucktrig, 0, 1, 6, 0, gdur * gpluckrate, trigp

  gchordrate@global:k = 128
  if (gcount % gchordrate == 0) then
  chordtrig:k = 1
  else
  chordtrig = 0
  endif

  schedkwhen chordtrig, 0, 1, 4, 0, gdur * gchordrate

  gmelodyrate@global:k = 32
  if (gcount % gmelodyrate == 0) then
  meltrig:k = 1
  else
  meltrig = 0
  endif

  schedkwhen meltrig, 0, 1, 5, 0, gdur * gmelodyrate
  schedkwhen chordtrig, 0, 1, 5, 0, gdur * (gchordrate / 2)
endin

instr 90                                  // Note Arrays
  gkoffset@global:k[] = fillarray:k(0, 12, 12, 0, -12, -24, 0)

  gkmajor@global:k[] = fillarray:k(60, 65, 67, 69, 64, 69, 71, 72, 67, 72, 74, 76, 71, 76, 77, 79)
  gkdorian@global:k[] = fillarray:k(60, 65, 70, 62, 63, 69, 74, 65, 67, 72, 77, 69, 70, 77, 81, 72)
  gkaeolian@global:k[] = fillarray:k(60, 65, 68, 63, 63, 68, 72, 67, 67, 72, 75, 70, 70, 75, 79, 74)

  kswitch:k = metro(((gbpm / 2) * 0.125) / 60)

  if kswitch == 1 then
  kmode:k = random:k(1, 3)
  endif

  kmode = int(kmode)

  gmode@global:k[] init 16
  if kmode == 1 then
  gmode = gkmajor
  elseif kmode == 2 then
  gmode = gkdorian
  elseif kmode == 3 then
  gmode = gkaeolian
  endif
endin

instr 5                                   // melody
  index:i = random:i(0, 15)
  index = int(index)
  note1:k = gmode[index]

  env:k = linen:k(0.1, 0.4, p3, 0.2)
  env1:k = expseg:k(500, 2, 10000, 1, 3000)
  env2:k = expseg:k(500, 2 + rnd(1), 6000, 1 - rnd(1), 3000)

  sig:a = vco2(env, cpsmidinn(note1 - 12))
  sig2:a = vco2(env, cpsmidinn(note1 - 12) + rnd(0.5))
  sig = moogladder(sig, env1, 0.5)
  sig2 = moogladder(sig2, env2, 0.5)

  outs sig * 0.1, sig2 * 0.1

  chnmix (sig + sig2) * 0.01, "reverbsend"
  chnmix (sig + sig2) * 0.3, "delaysend"

endin

instr 6                                   // pluck
  index:i = random:i(0, 15)
  index = int(index)
  note1:k = gmode[index]

  env1:k = expseg:k(0.001, 0.01, 0.2 + rnd(0.2), p3, 0.0011) // pluck envelope
  env2:k = expseg:k(0.001, 0.1, 0.5 + rnd(0.2), p3 + 0.5, 0.0011) // flute envelope
  envf:k = expseg:k(14000, p3 / 2, 1000)
  sig:a = vco2(env1, cpsmidinn(note1), 4, 0.1)
  sig = butterlp(sig, envf)
  apluck:a = sig * p4 * 0.5

  outs apluck * 0.6, apluck * 0.6
  chnmix apluck * 0.3, "reverbsend"
  chnmix apluck, "delaysend"

endin

instr 4                                   // chords
  dur:i = p3

  index:i = random:i(0, 3)
  offsetindx:i = random:i(0, 6)
  index = int(index)
  offsetindx = int(offsetindx)
  revamt:k init 0.8
  delamt:k init 0.8

  note1:k = gmode[index]
  note2:k = gmode[index + 4]
  note3:k = gmode[index + 8]
  note4:k = gmode[index + 12]
  offset:k = gkoffset[offsetindx]

  env:k = linen:k(1, 1, p3, 1)
  detune:k = rspline:k(0.01, 0.08, 0.1, 0.5)
  mul:k = rspline:k(0.1, 0.9, 0.01, 0.5)
  amp:k = rspline:k(0.3, 0.8, 0.01, 3)
  a1:a = gbuzz(env * amp * 0.2, cpsmidinn(note1 - 12) + detune, 60, 1, mul, gsine)
  a2:a = gbuzz(env * amp * 0.2, cpsmidinn(note2 - 12) + detune, 60, 1, mul^2, gsine)
  a3:a = gbuzz(env * amp * 0.1, cpsmidinn(note3 + offset - 12) + detune, 40, 1, mul^3, gsine)
  a4:a = gbuzz(env * amp * 0.1, cpsmidinn(note4 + offset - 12) + detune, 40, 1, mul^4, gsine)

  a5:a = gbuzz(env * 0.05, cpsmidinn(note1 - 12 - 24), 20, 1, mul, gsine)

  cf1:i = random:i(4000, 10000)
  cf2:i = random:i(4000, 10000)
  cfmodrange:i = random:i(200, 1000)

  modcf:k = lfo:k(1, 0.5 + rnd(1))

  sum1:a = sum:a(a1, a3)
  filt1:a = moogladder(sum1, cf1 + (modcf * cfmodrange), 0.4)

  sum2:a = sum:a(a2, a4)
  filt2:a = moogladder(sum2, cf2 + (modcf * cfmodrange), 0.4)

  clip1:a = clip(filt1 + a5, 0, 0.8)
  clip2:a = clip(filt2 + a5, 0, 0.8)

  pan1:k = rspline:k(-1, 0, 0.1, 2)
  kpan2:k = rspline:k(0, 1, 0.1, 2)

  al1:a, ar1:a pan2 clip1, pan1
  al2:a, ar2:a pan2 clip2, pan1

  outs (al1 + al2) * 0.6, (ar1 + ar2) * 0.6

  chnmix (filt1 + filt2) * revamt, "reverbsend"
  chnmix (filt1 + filt2) * delamt, "delaysend"
endin

instr 1                                   // Kick
  env:a = expseg:a(1 * (rnd(0.9)), p3, 0.001)
  atkenv:k = expseg:k(0.3, p3 * 0.25, 0.001)
  atkfreq:i = 100
  filtenv:k = expseg:k(4000, p3, 20)
  anoise:a = rand:a(env)
  filt:a = reson(anoise, 80, 20 * (1 + gauss(0.05)), 2)
  katk:a = vco2(atkenv, atkfreq, 2, 0.3)

  aout:a = moogvcf2(filt + katk, filtenv, 0.5)

  outs aout * p4 * 0.8, aout * p4 * 0.8

  gkickval@global:i = random:i(0, 1)
endin

instr 2                                   // hats
  freq:i = random:i(2000, 10000)
  freq = int(freq)
  env:k = expseg:k(0.7, p3, 0.001)
  anoise:a = noise(env, 0)
  filt:a = butterhp(anoise, 2000 * (1 + gauss(0.2)))
  alp:a = butterlp(filt, freq)
  outs alp * rnd(0.15) * p4, alp * rnd(0.15) * p4

  ghatsval@global:i = random:i(0, 1)
endin

instr 3                                   // snare
  modcps:i = random:i(20, 200)
  noiselvl:k init 1
  env:k = expseg:k(1, p3, 0.001)
  envsn:k = expseg:k(0.09, p3, 0.001)
  filtenv:k = expseg:k(60, p3 * 0.25, 200)
  pitchenv:k = expseg:k(200 + rnd(200), p3 * 0.5, 150)
  sig:a = vco2(env, pitchenv, 4, 0.5)
  snare:a = fractalnoise(1, -1)
  snare = snare * envsn
  filt:a = butterhp(sig * (0.05 + rnd(0.3)) + snare, pitchenv)
  outs filt * p4 * 0.7, filt * p4 * 0.7
endin

instr 10                                  // reverbsc
  rev:a = chnget:a("reverbsend")
  kfb:k init 0.8
  kcf:k init 8000
  rev = butterhp(rev, 300)
  al:a, ar:a reverbsc rev, rev, kfb, kcf
  outs al * 0.8, ar * 0.8
  chnclear "reverbsend"
endin

instr 11                                  // delay

  del:a = chnget:a("delaysend")
  hpf:k init 300
  lpf:k init 6000
  lpfmod1:k = lfo:k(1000, 4)
  lpfmod2:k = lfo:k(1000, 5)
  kfb:k init 0.2
  irates:i[] = fillarray:i(1, 2, 4, 8, 16, 32, 64, 128, 256, 512)
  delayrate:k = 8
  afb:a init 0
  del = butterhp(del, hpf)
  kdelay:k = ((gdur * irates[delayrate]) * 100) * 2

  delayl:a = vdelay(del + afb, kdelay, 500)
  adelayr:a = vdelay(del + afb, kdelay * 0.75, 500)
  afb = ((delayl + adelayr) * 0.5) * kfb
  delayl = butterlp(delayl, lpf + lpfmod1)
  adelayr = butterlp(adelayr, lpf + lpfmod2)

  outl:a, outr:a freeverb delayl, adelayr, 0.8, 0.3

  al:a = ntrpol:a(delayl, outl, 0.7)
  ar:a = ntrpol:a(adelayr, outr, 0.7)

  outs al * 0.8, ar * 0.8

  chnclear "delaysend"

endin
</CsInstruments>
<CsScore>
i 99 0 36
i 98 0 36
i 90 0 36
i 10 0 36
i 11 0 36
</CsScore>
</CsoundSynthesizer>
