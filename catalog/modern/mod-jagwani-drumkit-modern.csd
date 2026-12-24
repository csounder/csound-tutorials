<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-jagwani-drumkit-modern.csd: A Drum Kit That Plays Itself
// Aman Jagwani. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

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

endin

instr 1                                   // Kick
  env:a = expseg:a(1 * (rnd(0.9)), p3, 0.001)
  atkenv:k = expseg:k(0.3, p3 * 0.25, 0.001)
  atkfreq:i = 80
  filtenv:k = expseg:k(4000, p3, 20)
  anoise:a = rand:a(env)
  filt:a = reson(anoise, 80, 20 * (1 + gauss(0.05)), 2)
  katk:a = vco2(atkenv, atkfreq, 2, 0.3)

  aout:a = moogvcf2(filt + katk, filtenv, 0.5)

  outs (aout * p4 * rnd(0.65)) * 4.2, (aout * p4 * rnd(0.75)) * 4.2

  gkickval@global:i = random:i(0, 1)
endin

instr 2                                   // hats
  freq:i = random:i(5000, 15000)
  freq = int(freq)
  env:k = expseg:k(0.7, p3, 0.001)
  anoise:a = noise(env, 0)
  filt:a = butterhp(anoise, 2000 * (1 + gauss(0.2)))
  alp:a = butterlp(filt, freq)
  outs (alp * rnd(0.15) * p4) * 4.2, (alp * rnd(0.15) * p4) * 4.2

  ghatsval@global:i = random:i(0, 1)
endin

instr 3                                   // snare
  modcps:i = random:i(20, 80)
  noiselvl:k init 1
  env:k = expseg:k(1, p3, 0.001)
  envsn:k = expseg:k(0.09, p3, 0.001)
  filtenv:k = expseg:k(260, p3 * 0.25, 100)
  pitchenv:k = expseg:k(100 + rnd(100), p3 * 0.5, 150)
  sig:a = vco2(env, pitchenv, 4, 0.5)
  snare:a = pinker()
  snare = snare * envsn
  filt:a = butterhp(sig * (0.05 + rnd(0.3)) + snare, pitchenv)
  outs (filt * p4 * rnd(0.36)) * 4.2, (filt * p4 * rnd(0.36)) * 4.2
endin
</CsInstruments>
<CsScore>
i 99 0 36
i 98 0 36
</CsScore>
</CsoundSynthesizer>
