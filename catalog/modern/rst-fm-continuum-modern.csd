<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fm-continuum-modern.csd: From Rhythm to Pitch with FM
// Aman Jagwani. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// instrument will be triggered by keyboard widget

instr 1                                              // FM synth
  atk:k init 0.1                                     // Amplitude envelope: Attack, 0 to 3
  dec:k init 0.1                                     // Amplitude envelope: Decay, 0 to 3
  sus:k init 0.8                                     // Amplitude envelope: Sustain, 0 to 1
  rel:k init 0.1                                     // Amplitude envelope: Release, 0 to 10
  iatk:k init 0.1                                    // Index envelope: I attack, 0 to 10
  idec:k init 0.1                                    // Index envelope: I decay, 0 to 10
  isus:k init 0.8                                    // Index envelope: I sustain, 0 to 1
  irel:k init 0.1                                    // Index envelope: I release, 0 to 3
  lfoamt:k init 0                                    // LFO: Amount, 0 to 5
  lfocps:k init 2                                    // LFO: Rate, 0.1 to 20
  gmodr@global:k init 1                              // FM parameters: Modulation ratio, 0 to 10
  maxrate:k init 2                                   // Random modulation: R rate, 0.1 to 20
  randon:k init 0                                    // Random modulation: Modulation
  index:k = 1                                        // FM parameters: Index, 0 to 10

  Env:k = madsr:k(i(atk), i(dec), i(sus), i(rel))    // amp envelope
  iEnv:k = madsr:k(i(iatk), i(idec), i(isus), i(irel)) // index envelope
  klfo:k = lfo:k(lfoamt, lfocps)
  krand:k = rspline:k(0, 10, 0.1, maxrate)

  cps:i = cpsmidinn(p4)
  modf:k = cps * gmodr

  index = (index * iEnv) + klfo
  index = abs(index)

  if randon == 1 then
  gindex@global:k = krand
  elseif randon == 0 then
  gindex = index
  endif

  mod:a = oscili:a(gindex * modf * iEnv, modf, -1, 0.25)
  car:a = oscili:a(0.05, cps + mod)
  outs (car * Env) * 5.7, (car * Env) * 5.7
endin

instr 2                                              // mapping index to rhythm ratio relating to loudest current harmonic

  ki:k init 0

  if gmodr == 1 then                                 // if mod ratio is 1 then all harmonics present
  if gindex > 0 && gindex < 1.30 then
  ki = 0
  elseif gindex > 2 && gindex < 2.7 then
  ki = 1
  elseif gindex > 2.7 && gindex < 3.5 then
  ki = 2
  elseif gindex > 3.5 && gindex < 4.89 then
  ki = 3
  elseif gindex > 4.89 && gindex < 6 then
  ki = 4
  elseif gindex > 6 && gindex < 8 then
  ki = 5
  elseif gindex > 8 && gindex < 8.3 then
  ki = 3
  elseif gindex > 8.3 && gindex < 8.6 then
  ki = 1
  elseif gindex > 8.6 && gindex < 9.5 then
  ki = 0
  elseif gindex > 9.5 && gindex < 10 then
  ki = 2
  endif
  endif

  gkrate@global:k[] = fillarray:k(1, 2, 1.5, 4, 5 / 4, 3 / 2, 7 / 4, 8) // array with different note rates
  gbpm@global:k = 150                                // base bpm for triggered instruments
  kmetro:k = gbpm * gkrate[ki]                       // metro running at rate selected from array
  gTrigger@global:k = metro(kmetro / 60)
  gdur@global:k = (60 / gbpm) / gkrate[ki]

endin

instr 6                                              // Kick
  env:a = expseg:a(1 * (rnd(0.9)), p3, 0.001)
  atkenv:k = expseg:k(0.3, p3 * 0.25, 0.001)
  atkfreq:i = 80
  filtenv:k = expseg:k(4000, p3, 20)
  anoise:a = rand:a(env)
  filt:a = reson(anoise, 80, 20 * (1 + gauss(0.05)), 2)
  katk:a = vco2(atkenv * 0.5, atkfreq, 2, 0.3)

  aout:a = moogvcf2(filt + katk, filtenv, 0.5)

  outs (aout * p4) * 5.7, (aout * p4) * 5.7

  gkickval@global:i = random:i(0, 1)
endin

instr 7                                              // hats
  freq:i = random:i(2000, 10000)
  freq = int(freq)
  env:k = expseg:k(0.7, p3, 0.001)
  anoise:a = noise(env, 0)
  filt:a = butterhp(anoise, 2000 * (1 + gauss(0.2)))
  alp:a = butterlp(filt, freq)
  outs (alp * rnd(0.4) * p4) * 5.7, (alp * rnd(0.4) * p4) * 5.7

  ghatsval@global:i = random:i(0, 1)
endin

instr 8                                              // snare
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
  outs (filt * p4) * 5.7, (filt * p4) * 5.7
endin

instr 5                                              // drum sequencer

  drums:k init 0                                     // Drums

  if gTrigger == 1 then
  drum:k = random:k(1, 4)
  else
  drum = 0
  endif

  drum = int(drum)

  if drum == 1 then
  snare:k = 1
  else
  snare = 0
  endif
  if drum == 2 then
  kick:k = 1
  else
  kick = 0
  endif
  if drum == 3 then
  hats:k = 1
  endif

  if drums == 1 then
  schedkwhen snare, 0, 1, 8, 0, gdur, 0.5
  schedkwhen hats, 0, 1, 6, 0, gdur, 0.5
  schedkwhen kick, 0, 1, 7, 0, gdur, 0.5
  endif
endin

instr 100                                            // trigger melody

  melody:k init 0                                    // Melody
  if melody == 1 then
  schedkwhen gTrigger, 0, 1, 20, 0, gdur, 0.8
  endif
endin

instr 97                                             // scales
  ScaleSelect:i = 2
  if ScaleSelect == 1 then
  giNotes@global:i[] = fillarray:i(0, 5, 5, 7, 9, 12, 14, 17) // Major
  elseif ScaleSelect == 2 then
  giNotes = fillarray:i(0, 3, 3, 7, 10, 12, 17, 19)  // minor
  elseif ScaleSelect == 3 then
  giNotes = fillarray:i(0, 0, 3, 17, 7, 9, 12, 19)   // Dorian
  endif

  gioffset@global:i[] = fillarray:i(-12, 0, 12)
endin

instr 20                                             // pluck melody
  index:i = random:i(0, 8)
  index = int(index)
  note1:k = giNotes[index] + 60

  env1:k = expseg:k(0.001, 0.01, 0.2 + rnd(0.2), p3, 0.0011) // pluck envelope
  env2:k = expseg:k(0.001, 0.1, 0.5 + rnd(0.2), p3 + 0.5, 0.0011) // flute envelope
  envf:k = expseg:k(14000, p3 / 2, 1000)
  sig:a = vco2(env1, cpsmidinn(note1), 4, 0.1)
  sig = butterlp(sig, envf)
  apluck:a = sig * p4 * 0.5

  outs (apluck * 0.6) * 5.7, (apluck * 0.6) * 5.7
endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

i 2   0 14
i 5   0 14
i 97  0 14
i 100 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
