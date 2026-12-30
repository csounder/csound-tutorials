<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-ambillage-chords2-modern.csd: Ambillage: Chords, Second Version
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

gGain@global:k init 0.05
gBase init 1
gLevel@global:k init 0.5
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
  schedulek 41, 0, 8, 1, 1 // gkMute
  schedulek "exit", 8.1, 0
  kgoto ee
  endif

  if (key == 120) then  // ascii 120 'x'
  cnt += 1
  schedulek 1, 0, 5.0, 11, 0.1
  schedulek "exit", 5.01, 0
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
  // else
  // gkLevelc = kLevel
  endif
endin

instr 99, exit
  event_i "e", 0        // exitnow
endin

instr 1
  gtempo1@global:k init 76
  gtick1@global:k = metrobpm(gtempo1)

  gschedrnd1@global:k = trandom(gtick1, 1, 5)
  // printks2 "trand: %i\n", int(gkschedrnd1)
  if (int(gschedrnd1) == 1) then
  gsched1@global:k = 1
  else
  gsched1 = 0
  endif
  gdurrnd1@global:k = trandom(gtick1, 3, 7)
  // printks2 "dur: %f\n", gkdurrnd1

  schedkwhen gsched1, 0, 1, 10, 0, 1 + gdurrnd1 + 9
  schedkwhen gsched1, 0, 1, 10, 0, 1 + gdurrnd1 + 9
  schedkwhen gsched1, 0, 1, 10, 0, 1 + gdurrnd1 + 9
endin

instr 10

  giNotes@global:i[] = fillarray:i(12, 12, 16, 16, 7, 19, 0, 9)
  gioffset@global:i[] = fillarray:i(12, 0, 24)
  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.15
  cps:k = cpsmidinn(note + 24 + offset)
  modf:k = cps * 2

  dur:i = random:i(5, 12)
  env:a = linseg:a(0, 0.3 * dur, 1, 0.24 * dur, 1, 0.26 * dur, 0)
  indx:a = linseg:a(0, 0.1, 1, 0.1 * dur + rnd(0.2), 4, 0.44 * dur, 2, 0.05 * dur, 1)
  mod:a = oscili:a(indx * modf, modf + rnd(1) * gBase, -1, 0.25)
  car:a = oscili:a(1, (cps + mod) * i(gBase))

  breathcf:k = rspline:k(2000, 7000, 0.1, 4)

  breath:a = pinker()
  breath = butterlp(breath, breathcf)
  breath = butterhp(breath, 1000)

  aout:a = (car + (breath * rnd(0.34))) * amp * env

  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  aL:a, aR:a pan2 aout, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 24, aR * 24

  chnmix aL * 0.5, "delaysend1"
  chnmix aR * 0.6, "delaysend2"
  chnmix aL * 0.4, "reverbsendl"
  chnmix aR * 0.6, "reverbsendr"

endin

instr 2
  gtempo2@global:k init 77
  gtick2@global:k = metrobpm(gtempo2)

  gschedrnd2@global:k = trandom(gtick2, 1, 8)
  // printks2 "trand: %i\n", int(gkschedrnd2)
  if (int(gschedrnd2) == 1) then
  gsched2@global:k = 1
  else
  gsched2 = 0
  endif
  gdurrnd2@global:k = trandom(gtick2, 4, 11)
  // printks2 "dur: %f\n", gkdurrnd2

  schedkwhen gsched2, 0, 1, 20, 0, gdurrnd2 + 7
  schedkwhen gsched2, 0, 1, 20, 0, gdurrnd2 + 9
  schedkwhen gsched2, 0, 1, 20, 0, gdurrnd2 + 11
endin

instr 20

  giNotes = fillarray:i(12, 14, 0, 0, 12, 7, 0, 22)
  gioffset = fillarray:i(-12, 0, 12)

  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.15

  cps:k = cpsmidinn(note + 36 + offset)
  modf:k = cps

  dur:i = random:i(4, 12)
  env:a = linseg:a(0, 0.3 * dur, 1, 0.24 * dur, 0.6, 0.26 * dur, 0)
  indx:a = linseg:a(0, 0.1, 4, 0.1 * dur + rnd(0.2), 6, 0.44 * dur, 2, 0.05 * dur, 2)
  mod:a = oscili:a(indx * modf, modf + rnd(1) * gBase, -1, 0.25)
  car:a = oscili:a(1, (cps + mod) * i(gBase))

  breathcf:k = rspline:k(3000, 6000, 0.1, 4)

  breath:a = pinker()
  breath = butterlp(breath, breathcf)
  breath = butterhp(breath, 1000)

  aout:a = (car + (breath * rnd(1.01))) * amp * env

  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  aL:a, aR:a pan2 aout, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 24, aR * 24

  chnmix aL * 0.4, "delaysend1"
  chnmix aR * 0.4, "delaysend2"
  chnmix aL * 0.4, "reverbsendl"
  chnmix aR * 0.4, "reverbsendr"

endin

instr 3
  gtempo3@global:k init 70
  gtick3@global:k = metrobpm(gtempo3)

  gschedrnd3@global:k = trandom(gtick3, 1, 4)
  // printks2 "trand: %i\n", int(gkschedrnd3)
  if (int(gschedrnd3) == 1) then
  gsched3@global:k = 1
  else
  gsched3 = 0
  endif
  gdurrnd3@global:k = trandom(gtick3, 4, 11)
  // printks2 "dur: %f\n", gkdurrnd3

  schedkwhen gsched3, 0, 1, 30, 0, gdurrnd3 + 4
  schedkwhen gsched3, 0, 1, 30, 0, gdurrnd3 + 6
  schedkwhen gsched3, 0, 1, 30, 0, gdurrnd3 + 9
endin

instr 30
  giNotes = fillarray:i(12, 7, 0, 14, 22, 18, 24, 20)
  gioffset = fillarray:i(-12, 0, 12)

  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.15

  cps:k = cpsmidinn(note + 48 + offset)
  modf:k = cps * 0.5

  dur:i = random:i(3, 13)
  env:a = linseg:a(0, 0.3 * dur, 1, 0.24 * dur, 1, 0.26 * dur, 0)
  indx:a = linseg:a(0, 0.1, 7, 0.1 * dur + rnd(0.2), 2, 0.44 * dur, 9, 0.05 * dur, 2)
  mod:a = oscili:a(indx * modf, modf * gBase, -1, 0.25)
  car:a = oscili:a(1, (cps + mod) * i(gBase))

  breathcf:k = rspline:k(1000, 8000, 0.1, 4)

  breath:a = pinker()
  breath = butterlp(breath, breathcf)
  breath = butterhp(breath, 1000)

  aout:a = (car + (breath * rnd(0.4))) * amp * env

  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  aL:a, aR:a pan2 aout, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 24, aR * 24

  chnmix aL * 0.5, "delaysend1"
  chnmix aR * 0.6, "delaysend2"
  chnmix aL * 0.4, "reverbsendl"
  chnmix aR * 0.5, "reverbsendr"

endin

instr 4
  gtempo4@global:k init 90
  gtick4@global:k = metrobpm(gtempo4)

  gschedrnd4@global:k = trandom(gtick4, 1, 3)
  // printks2 "trand: %i\n", int(gkschedrnd4)
  if (int(gschedrnd4) == 1) then
  gsched4@global:k = 1
  else
  gsched4 = 0
  endif
  gdurrnd4@global:k = trandom(gtick4, 2, 5)
  // printks2 "dur: %f\n", gkdurrnd4

  schedkwhen gsched4, 0, 1, 40, 0, gdurrnd4 + 3
  schedkwhen gsched4, 0, 1, 40, 0, gdurrnd4 + 5
  schedkwhen gsched4, 0, 1, 40, 0, gdurrnd4 + 8
endin

instr 40
  giNotes = fillarray:i(0, 4, 0, 7, 0, 5, 0, 9)
  gioffset = fillarray:i(12, 24, 0)

  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.15

  cps:k = cpsmidinn(note + 36 + (rnd(12)) + offset)
  modf:k = cps * 2.02

  dur:i = p3

  env:a = linseg:a(0, 0.3 * dur, 1, 0.24 * dur, 1, 0.26 * dur, 0)
  indx:a = linseg:a(0, 0.1, 2, 0.1 * dur + rnd(0.2), 5, 0.44 * dur, 1, 0.05 * dur, 2)
  mod:a = oscili:a(indx * modf, modf * gBase, -1, 0.25)
  car:a = oscili:a(1, (cps + mod) * i(gBase))

  breathcf:k = rspline:k(1000, 8000, 0.1, 4)

  breath:a = pinker()
  breath = butterlp(breath, breathcf)
  breath = butterhp(breath, 1000)

  aout:a = (car + (breath * rnd(0.4))) * amp * env

  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  aL:a, aR:a pan2 aout, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 24, aR * 24

  chnmix aL * 0.5, "delaysend1"
  chnmix aR * 0.6, "delaysend2"
  chnmix aL * 0.5, "reverbsendl"
  chnmix aR * 0.4, "reverbsendr"

endin

instr 5
  gtempo5@global:k init 60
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
  giNotes = fillarray:i(10, 17, 20, 27, 30, 24, 11, 34)
  gioffset = fillarray:i(12, 0, -12)

  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.15

  cps:k = cpsmidinn(note + 72 + offset)
  modf:k = cps * rnd(20)

  dur:i = random:i(0.01, 0.25)

  env:a = linseg:a(0, 0.3 * dur, 1, 0.24 * dur, 1, 0.26 * dur, 0)
  indx:a = linseg:a(0, 0.1, 8, 0.1 * dur + rnd(0.2), 2, 0.44 * dur, 1, 0.05 * dur, 2)
  mod:a = oscili:a(indx * modf, modf + rnd(1), -1, 0.25)
  car:a = oscili:a(1, (cps + mod) * i(gBase))

  breathcf:k = rspline:k(1000, 8000, 0.1, 4)

  breath:a = pinker()
  breath = butterlp(breath, breathcf)
  breath = butterhp(breath, 1000)

  aout:a = (car + (breath * rnd(0.74))) * amp * env

  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  aL:a, aR:a pan2 aout, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 24, aR * 24

  chnmix aL * 0.6, "delaysend1"
  chnmix aR * 0.6, "delaysend2"
  chnmix aL * 0.5, "reverbsendl"
  chnmix aR * 0.5, "reverbsendr"
endin

instr 6
  gtempo6@global:k init 70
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
  giNotes = fillarray:i(10, 17, 20, 27, 30, 24, 11, 36)
  gioffset = fillarray:i(12, 0, 24)

  offind:i = random:i(0, 3)
  offind = int(offind)
  offset:i = gioffset[offind]
  index:i = random:i(0, 8)
  index = int(index)
  note:k = giNotes[index]
  amp:i = 0.15

  cps:k = cpsmidinn(note + 48 + offset)
  modf:k = cps * rnd(21)

  dur:i = random:i(0.01, 0.2)

  env:a = linseg:a(0, 0.3 * dur, 1, 0.24 * dur, 1, 0.26 * dur, 0)
  indx:a = linseg:a(0, 0.1, 8, 0.1 * dur + rnd(0.2), 2, 0.44 * dur, 10, 0.05 * dur, 2)
  mod:a = oscili:a(indx * modf, (modf + rnd(10)) * i(gBase), -1, 0.25)
  car:a = oscili:a(1, (cps + mod) * i(gBase))

  breathcf:k = rspline:k(1000, 8000, 0.1, 4)

  breath:a = pinker()
  breath = butterlp(breath, breathcf)
  breath = butterhp(breath, 1000)

  aout:a = (car + (breath * rnd(0.74))) * amp * env

  aout = butterlp(aout, 7000 + rnd(1000))

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  aL:a, aR:a pan2 aout, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 24, aR * 24

  chnmix aL * 0.5, "delaysend1"
  chnmix aR * 0.5, "delaysend2"
  chnmix aL * 0.4, "reverbsendl"
  chnmix aR * 0.4, "reverbsendr"
endin

instr 70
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

  outl:a, outr:a freeverb delayl, adelayr, 0.64, 0.3

  al:a = ntrpol:a(delayl, outl, 0.5)
  ar:a = ntrpol:a(adelayr, outr, 0.5)

  outs al * 24, ar * 24

  chnclear "delaysend1"
endin

instr 80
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

  outl:a, outr:a freeverb delayl, adelayr, 0.64, 0.3

  al:a = ntrpol:a(delayl, outl, 0.5)
  ar:a = ntrpol:a(adelayr, outr, 0.5)

  outs al * 24, ar * 24

  chnclear "delaysend2"
endin

instr 90

  revl:a = chnget:a("reverbsendl")
  revr:a = chnget:a("reverbsendr")
  kfb:k init 0.98
  kcf:k init 8000
  al:a, ar:a reverbsc revl, revr, kfb, kcf
  outs al * 24, ar * 24
  chnclear "reverbsendl"
  chnclear "reverbsendr"

endin
</CsInstruments>
<CsScore>
i 1         0  222
i 2         6  222
i 5         10 3
i 3         14 200
i 6         18 6
i 4         21 200
i 5         30 12
i 6         48 20
i 70        00 222
i 80        00 222
i 90        00 222
i "control" 00 222
</CsScore>
</CsoundSynthesizer>
