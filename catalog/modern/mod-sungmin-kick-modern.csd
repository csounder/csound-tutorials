<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-sungmin-kick-modern.csd: Kick and Hat That Write Themselves
// Sungmin Park. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

seed 0

gBPM@global:k init 116

gRevL@global:a init 0
gRevR@global:a init 0
gDelL@global:a init 0
gDelR@global:a init 0

gKick@global:i = ftgen(1, 0, 0, -1, "kick1.aif", 0, 4, 1)
gHihat@global:i = ftgen(2, 0, 0, -1, "hihat1.aif", 0, 4, 1)
gWave1@global:i = ftgen(3, 0, 8192, 10, 1, 0.5, 0.3, 0.2, 0.3, 0.2, 0.4)

schedule "reverb", 0, -1
schedule "delay", 0, -1
schedule "schedule", 1, 0.1, 0
instr 1999  // the end
  event_i "e", 0, 45
endin

instr schedule
  beat:i = p4
  beatDur:i = 60 / i(gBPM)

  // ; Kick Drum

  if beat % 1 == 0 then
  schedule "sample_player", 0.0, 0.2, gKick, 0.3
  endif

  // ; Hihat Drum

  if rnd(1) < 0.7 then
  schedule "sample_player", 0.0, 0.02 * pow(2, int(random(0, 4))), gHihat, 0.13
  endif

  // ; Bass

  schedule "bass", 0.0, 0.1, 70 * (rnd(1) < 0.8 ? 1 : int(random(2, 5)))

  // ; Strings

  if beat % 4 == 0 then
  schedule "strings", 0.0, 4.0, cpsmidinn(61)
  schedule "strings", 0.0, 4.0, cpsmidinn(68)
  iNotes:i[] = fillarray:i(80, 81, 83)
  schedule "strings", 0.0, 4.0, cpsmidinn(iNotes[int(beat / 16) % lenarray(iNotes)])
  endif

  // ; Synth

  if beat % 0.5 == 0 then
  schedule "synth", 0.0, 0.5, 70
  endif

  if beat % 8 == 0 then
  schedule "synth", 0.0, 0.5, 190
  schedule "synth", 0.0, 0.5, 250
  schedule "synth", 0.0, 0.5, 670

  schedule "synth", beatDur * 1.75, 0.5, 190
  schedule "synth", beatDur * 1.75, 0.5, 250
  schedule "synth", beatDur * 1.75, 0.5, 400
  endif

  // ; Recursive call to schedule

  schedule "schedule", beatDur * 0.25, 0.1, beat + 0.25

endin

instr synth
  env:k = linseg:k(0.13, p3 * 0.9, 0.13, p3 * 0.1, 0.0)
  a1:a = vco2(env, p4)
  a2:a = vco2(env, p4 * pow(2, 7 / 12))
  sig:a = (a1 + a2) * 0.6
  cutoff:i = 200
  sig = moogladder2(sig, linseg:k(3400, p3 * 0.2, cutoff, p3 * 0.1, cutoff), 0.1)
  outs sig, sig

  gRevL += sig * 0.5
  gRevR += sig * 0.5
endin

instr strings
  env:a = linseg:a(0.0, p3 * 0.2, 0.1, p3 * 0.6, 0.1, p3 * 0.2, 0.0)
  env *= 0.2
  al:a = oscil:a(env, p4, gWave1)
  ar:a = oscil:a(env, p4 + 0.1, gWave1)
  cutoff:i = 1600
  outs moogladder(al, cutoff, 0.2), moogladder(ar, cutoff, 0.2)

  gRevL += al * 0.4
  gRevR += ar * 0.4
  gDelL += al * 0.3
  gDelR += ar * 0.3
endin

instr bass
  env:k = linseg:k(0.1, p3 * 0.9, 0.1, p3 * 0.1, 0.0)
  sig:a = vco2(env * 0.4, p4, 2, 0.5)
  outs sig, sig
  gDelL += sig * 0.2
  gDelR += sig * 0.2

endin

instr sample_player
  amp:i = p5
  indx:a = line:a(0.0, p3, ftsr(p4) * p3)
  sig:a = table:a(indx, p4)
  sig *= linseg:a(amp, p3 * 0.9, amp, p3 * 0.1, 0.0)
  outs sig, sig

endin

instr reverb
  al:a, ar:a reverbsc gRevL, gRevR, 0.9, 12000
  outs al, ar

  clear gRevL, gRevR
endin

instr delay
  al:a = vdelay(gDelL, 60 / gBPM * (1000 / 2), 4000)
  ar:a = vdelay(gDelR, 60 / gBPM * (1000 / 3), 4000)
  outs al, ar
  gDelL = al * 0.3
  gDelR = ar * 0.3
endin
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
