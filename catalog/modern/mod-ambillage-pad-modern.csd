<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-ambillage-pad-modern.csd: Ambillage: Voices
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

chn_a "reverbsendl", 3
chn_a "reverbsendr", 3

chn_a "delaysend1", 3
chn_a "delaysend2", 3

seed 0

gBase@global:k init 65.84065

gGain@global:k init 0.1
gBase init 1
gLevel@global:k init 1
gMute@global:k init 0

instr 9, control

  kk:k init 0
  cnt:k init 0
  key:k init 0

  if kk == 1 goto new
  key, Press:k sense
  if changed(Press) != 1 goto ee
  if (Press != 1) goto ee

new:

  if (key == 93) then   // ascii 93 ']'
  if gGain < 3 then
  gGain *= 1.2
  endif
  kgoto ee
  endif
  if (key == 91) then   // ascii 91 '['
  gGain /= 1.2
  kgoto ee
  endif

  if (key == 117) then  // ascii 117 'u' ;; transpose UP
  if gBase < (10000) then
  gBase *= (16 / 15)
  endif
  kgoto ee
  endif
  if (key == 121) then  // ascii 121 'y' ;; transpose DOWN
  if gBase < (18) then
  gBase /= (16 / 15)
  endif
  kgoto ee
  endif

  if (key == 113) then  // ascii 113 'q'
  gMute = (gMute == 0) ? 1 : 0
  schedulek 41, 0, 8, 1, gMute
  cnt += 1
  kgoto ee
  endif

  if (key == 122) then  // ascii 122 'z'
  cnt += 1
  schedulek 41, 0, 1, 1, 1 // gkMute
  schedulek 50, 0, 1, 1, 1
  schedulek 60, 0, 1, 1, 1
  schedulek "exit", 8.1, 0
  kgoto ee
  endif

  if (key == 120) then  // ascii 120 'x'
  cnt += 1
  schedulek 1, 0, 3.0, 11, 0.1
  schedulek "exit", 3.01, 0
  kgoto ee
  endif

ee:

endin

instr 41, fader
  // ; kLevel init 1
  // ; p3 = duration of fade
  // ; p4 = who to fade
  // ; p5 = fade/unfade
  Level:k = linseg:k(p5, p3, (p5 == 0) ? 1 : 0)
  kk:k = lastcycle()
  if kk == 1 then
  Level = (p5 == 0) ? 1 : 0
  endif
  if p4 == 1 then
  gLevel = Level
  endif
endin

instr 99, exit
  event_i "e", 0        // exitnow
endin

instr 5
  gtempo5@global:k init 156
  gtick5@global:k = metrobpm(gtempo5)

  gschedrnd5@global:k = trandom(gtick5, 1, 3)
  if (int(gschedrnd5) == 1) then
  gsched5@global:k = 1
  else
  gsched5 = 0
  endif

  gdurrnd5@global:k = trandom(gtick5, 0.05, 0.1)
  schedkwhen gsched5, 0, 1, 50, 0, gdurrnd5
endin

instr 50
  giNotes@global:i[] = fillarray:i(10, 17, 20, 27, 30, 24, 11, 34)
  gioffset@global:i[] = fillarray:i(12, 0, -12)

  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.25

  cps:k = cpsmidinn(note + 72 + offset)
  modf:k = cps * rnd(20)

  dur:i = p3

  env:a = linseg:a(0, 0.3 * dur, 1, 0.24 * dur, 1, 0.26 * dur, 0)
  indx:a = linseg:a(0, 0.1, 8, 0.1 * dur + rnd(0.2), 2, 0.44 * dur, 1, 0.05 * dur, 2)
  mod:a = oscili:a(indx * modf, modf + rnd(1), -1, 0.25)
  car:a = oscili:a(1, (cps + mod) * gBase)

  breathcf:k = rspline:k(1000, 8000, 0.1, 4)

  breath:a = pinker()
  breath = butterlp(breath, breathcf)
  breath = butterhp(breath, 1000)

  aout:a = (car + (breath * rnd(0.74))) * amp * env

  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  al:a, ar:a pan2 aout, kpan

  al = al * gGain * gLevel
  ar = ar * gGain * gLevel

  outs (al * 0.2) * 30, (ar * 0.2) * 30

  chnmix (al + ar) * 0.65, "delaysend1"
  chnmix al * 0.22, "reverbsendl"
  chnmix ar * 0.22, "reverbsendr"

endin

instr 6
  gtempo6@global:k init 122
  gtick6@global:k = metrobpm(gtempo6)

  gschedrnd6@global:k = trandom(gtick6, 1, 3)
  if (int(gschedrnd6) == 1) then
  gsched6@global:k = 1
  else
  gsched6 = 0
  endif
  gdurrnd6@global:k = trandom(gtick6, 0.01, 0.04)
  schedkwhen gsched6, 0, 1, 60, 0, gdurrnd6
endin

instr 60
  giNotes = fillarray:i(10, 17, 20, 27, 30, 24, 11, 34)
  gioffset = fillarray:i(12, 0, 24)

  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.2

  cps:k = cpsmidinn(note + 48 + offset)
  modf:k = cps * rnd(10)

  dur:i = p3

  env:a = linseg:a(0, 0.3 * dur, 1, 0.24 * dur, 1, 0.26 * dur, 0)
  indx:a = linseg:a(0, 0.1, 8, 0.1 * dur + rnd(0.2), 2, 0.44 * dur, 1, 0.05 * dur, 2)
  mod:a = oscili:a(indx * modf, modf + rnd(10), -1, 0.25)
  car:a = oscili:a(1, (cps + mod) * gBase)

  breathcf:k = rspline:k(1000, 8000, 0.1, 4)

  breath:a = pinker()
  breath = butterlp(breath, breathcf)
  breath = butterhp(breath, 1000)

  aout:a = (car + (breath * rnd(0.74))) * amp * env

  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  al:a, ar:a pan2 aout, kpan

  al = al * gGain * gLevel
  ar = ar * gGain * gLevel

  outs (al * 0.2) * 30, (ar * 0.2) * 30

  chnmix (al + ar) * 0.15, "delaysend2"
  chnmix al * 0.22, "reverbsendl"
  chnmix ar * 0.22, "reverbsendr"
endin

instr 111
  del:a = chnget:a("delaysend1")
  hpf:k init 300
  lpf:k init 8000
  lpfmod1:k = lfo:k(1000, 4)
  lpfmod2:k = lfo:k(1000, 5)
  kfb:k = randi:k(0.5, 2)
  irates:i[] = fillarray:i(1, 2, 4, 8, 16, 32, 64, 128, 256, 512)
  delayrate:k = 8
  afb:a init 0
  del = butterhp(del, hpf)
  kdelay:k = ((gdurrnd5 * irates[delayrate])) * 4 * 100

  delayl:a = vdelay(del + afb, kdelay, 500)
  adelayr:a = vdelay(del + afb, kdelay * 0.75, 500)

  delayl = butterlp(delayl, lpf + lpfmod1)
  adelayr = butterlp(adelayr, lpf + lpfmod2)
  afb = ((delayl + adelayr) * 0.5) * kfb

  outl:a, outr:a freeverb delayl, adelayr, 0.4, 0.3

  al:a = ntrpol:a(delayl, outl, 0.5)
  ar:a = ntrpol:a(adelayr, outr, 0.5)

  outs (al * 0.2) * 30, (ar * 0.2) * 30

  chnclear "delaysend1"
endin

instr 112
  del:a = chnget:a("delaysend2")
  hpf:k init 300
  lpf:k init 8000
  lpfmod1:k = lfo:k(1000, 4)
  lpfmod2:k = lfo:k(1000, 5)
  kfb:k = randi:k(0.5, 2)
  irates:i[] = fillarray:i(1, 2, 4, 8, 16, 32, 64, 128, 256, 512)
  delayrate:k = 8
  afb:a init 0
  del = butterhp(del, hpf)
  kdelay:k = ((gdurrnd5 * irates[delayrate])) * 4 * 100

  delayl:a = vdelay(del + afb, kdelay, 500)
  adelayr:a = vdelay(del + afb, kdelay * 0.75, 500)

  delayl = butterlp(delayl, lpf + lpfmod1)
  adelayr = butterlp(adelayr, lpf + lpfmod2)
  afb = ((delayl + adelayr) * 0.5) * kfb

  outl:a, outr:a freeverb delayl, adelayr, 0.4, 0.3

  al:a = ntrpol:a(delayl, outl, 0.5)
  ar:a = ntrpol:a(adelayr, outr, 0.5)

  outs (al * 0.6) * 30, (ar * 0.6) * 30

  chnclear "delaysend2"
endin

instr 200
  revl:a = chnget:a("reverbsendl")
  revr:a = chnget:a("reverbsendr")
  kfb:k init 0.83
  kcf:k init 12000
  revl = butterhp(revl, 300)
  revr = butterhp(revr, 300)
  al:a, ar:a reverbsc revl, revr, kfb, kcf
  outs (al * 0.5) * 30, (ar * 0.5) * 30
  chnclear "reverbsendl"
  chnclear "reverbsendr"
endin
</CsInstruments>
<CsScore>
i 5         00 08
i 6         13 10
i 5         27 20
i 6         56 06
i 111       00 100
i 112       00 100
i 200       00 100
i "control" 00 100
</CsScore>
</CsoundSynthesizer>
