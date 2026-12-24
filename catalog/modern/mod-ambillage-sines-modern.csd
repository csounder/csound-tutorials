<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-ambillage-sines-modern.csd: Ambillage: Cloud of Sines
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Inspired by and Modeled on Joaquim Heintz's SineCloud

chn_a "reverbsend", 3
chn_a "delaysend", 3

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

instr Schedule
  gtempo@global:k = p4
  gtick@global:k = metrobpm(gtempo)

  gschedrnd@global:k = trandom(gtick, 1, 5)
  if (int(gschedrnd) == 1) then
  gsched@global:k = 1
  else
  gsched = 0
  endif
  gdurrnd@global:k = trandom(gtick, 0.1, 0.5)

  schedkwhen gsched, 0, 1, "Cloud", 0, gdurrnd

endin

instr Cloud

  MinDens:i = random:i(0.1, 1)
  MaxDens:i = random:i(1, 5)
  iMinNotes:i[] = fillarray:i(60, 62, 64, 65, 67, 60, 69, 71)
  MinIndex:i = random:i(0, 8)
  MinIndex = int(MinIndex)
  MinPitch:i = iMinNotes[MinIndex]
  iMidNotes:i[] = fillarray:i(60, 69, 70, 68, 65, 66, 64, 63)
  MidIndex:i = random:i(0, 8)
  MidIndex = int(MidIndex)
  MidPitch:i = iMidNotes[MidIndex]
  iMaxNotes:i[] = fillarray:i(60, 72, 74, 76, 77, 80, 82, 84)
  MaxIndex:i = random:i(0, 8)
  MaxIndex = int(MaxIndex)
  MaxPitch:i = iMaxNotes[MaxIndex]
  MinVolDb:i = random:i(40, 60)
  MaxVolDb:i = random:i(20, 10)
  MinDur:i = random:i(0.1, 0.5)
  MaxDur:i = random:i(0.5, 4)

  FirstDens:i = (MinDens + MaxDens) / 2
  Density:k init FirstDens

  NextEvent:k = metro(Density)
  if NextEvent == 1 then
  // kPitch random iMinPitch, iMaxPitch
  Volume:k = random:k(-1 * (MinVolDb), -1 * (MaxVolDb))
  Duration:k = random:k(MinDur, MaxDur)
  schedulek "PercSine", 0, Duration, Volume, MinPitch
  schedulek "PercSine", 0, Duration, Volume, MidPitch
  schedulek "PercSine", 0, Duration, Volume, MaxPitch
  Density = random:k(MinDens, MaxDens)
  endif
endin

instr PercSine
  iDb:i = p4
  MidiPitch:i = p5
  AttackTime:i = random:i(1 / 1000, 3 / 1000)
  Env:a = transeg:a(0, AttackTime, 4, ampdb(iDb), p3 - AttackTime, -4, 0)
  EnvRndDb:a = randi:a(2, 20, 2)
  Sine:a = poscil:a(Env * ampdb(EnvRndDb), cpsmidinn(MidiPitch) * i(gBase))
  Sine = linen:a(Sine, 0.003, p3, 0)

  kpan:k = rspline:k(-1, 1, 0.5, 4)
  aL:a, aR:a pan2 Sine, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 5.1, aR * 5.1

  chnmix aL * 0.5, "delaysend"
  chnmix aR * 0.43, "reverbsend"
endin

instr 100
  del:a = chnget:a("delaysend")
  hpf:k init 300
  lpf:k init 8000
  lpfmod1:k = lfo:k(1000, 4)
  lpfmod2:k = lfo:k(1000, 5)
  kfb:k = randi:k(0.5, 2)
  irates:i[] = fillarray:i(1, 2, 4, 8, 16, 32, 64, 128, 256)
  delayrate:k = random:k(0, 8)
  afb:a init 0.7
  del = butterhp(del, hpf)
  kdelay:k = ((gdurrnd * irates[delayrate])) * 4 * 100
  delayl:a = vdelay(del + afb, kdelay, 500)
  adelayr:a = vdelay(del + afb, kdelay * 0.75, 500)
  delayl = butterlp(delayl, lpf + lpfmod1)
  adelayr = butterlp(adelayr, lpf + lpfmod2)
  afb = ((delayl + adelayr) * 0.5) * kfb
  outl:a, outr:a freeverb delayl, adelayr, 0.94, 0.4, sr, 0
  al:a = ntrpol:a(delayl, outl, 0.5)
  ar:a = ntrpol:a(adelayr, outr, 0.5)
  outs (al * 0.36) * 5.1, (ar * 0.45) * 5.1
  chnclear "delaysend"
endin

instr 200
  rev:a = chnget:a("reverbsend")
  kfb:k init 0.98
  kcf:k init 12000
  revl:a = butterhp(rev, 300)
  al:a, ar:a reverbsc rev, rev, kfb, kcf, sr, 0.5, 1
  outs (al * 0.65) * 5.1, (ar * 0.65) * 5.1
  chnclear "reverbsend"
endin
</CsInstruments>
<CsScore>
i "Schedule" 00 10 166
i "Schedule" 01 10 106

i "Schedule" 16 10 46
i "Schedule" 18 10 76

i "Schedule" 25 10 156
i "Schedule" 28 10 126

i "Schedule" 36 10 56
i "Schedule" 39 10 46

i "Schedule" 54 10 146
i 100        00 60
i 200        00 60
i "control"  00 60
</CsScore>
</CsoundSynthesizer>
