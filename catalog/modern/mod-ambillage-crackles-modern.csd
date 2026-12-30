<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-ambillage-crackles-modern.csd: Ambillage: Snares
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

chn_a "reverbsendl", 3
chn_a "reverbsendr", 3

seed 0

gBase@global:k init 3

gspeed@global:k init (1)
glastspeed@global:k init (1)

gGain@global:k init 0.4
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

  if (key == 61) then                      // ascii '='
  glastspeed = gspeed
  gspeed *= 1.1
  kgoto ee
  endif

  if (key == 45) then                      // ascii '-'
  glastspeed = gspeed
  gspeed /= 1.1
  kgoto ee
  endif

  if (key == 93) then                      // ascii 93 ']'
  if gGain < 3 then
  gGain *= 1.2
  endif
  kgoto ee
  endif
  if (key == 91) then                      // ascii 91 '['
  gGain /= 1.2
  kgoto ee
  endif

  if (key == 117) then                     // ascii 117 'u' ;; transpose UP
  if gBase < (10000) then
  gBase *= (16 / 15)
  endif
  kgoto ee
  endif
  if (key == 121) then                     // ascii 121 'y' ;; transpose DOWN
  if gBase < (18) then
  gBase /= (16 / 15)
  endif
  kgoto ee
  endif

  if (key == 113) then                     // ascii 113 'q'
  gMute = (gMute == 0) ? 1 : 0
  schedulek 41, 0, 8, 1, gMute
  cnt += 1
  kgoto ee
  endif

  if (key == 122) then                     // ascii 122 'z'
  cnt += 1
  schedulek 41, 0, 8, 1, 1                 // gkMute
  schedulek "exit", 8.1, 0
  kgoto ee
  endif

  if (key == 120) then                     // ascii 120 'x'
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
  event_i "e", 0                           // exitnow
endin

instr 111                                  // trigger lo drum hits
  rate:k init 400
  ktrigger:k = metrobpm(rate * gspeed)     // rate of drum strikes
  drum:k = random:k(116, 120.999)          // randomly choose drum to strike
  schedkwhen ktrigger, 0, 0, drum, 0, 0.1  // strike a drum
endin

instr 116                                  // sound 4 - closed hi-hat
  p3 = 0.01                                // define duration for this sound
  env:a = expon:a(0.1 + rnd(0.3), p3 + rnd(0.2), 0.001) // amplitude envelope - percussive decay
  sig:a = noise(env + rnd(0.2), 0)         // create sound for closed hi-hat
  sig = buthp(sig, (1000 + rnd(5000)) * gBase) // highpass filter sound

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig * 0.6, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs (aL * 7.2)*0.724, (aR * 7.2)*0.724

  chnmix aL * rnd(0.52), "reverbsendl"
  chnmix aR * rnd(0.41), "reverbsendr"

endin

instr 117                                  // sound 5 - open hi-hat
  p3 = 0.3                                 // define duration for this sound
  env:a = expon:a(0.1 + rnd(0.3), p3 + rnd(0.5), 0.001) // amplitude envelope - percussive decay
  sig:a = noise(env, 0)                    // create sound for closed hi-hat
  sig = buthp(sig, (2000 + rnd(3000)) * gBase) // highpass filter sound

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig * 0.6, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs (aL * 7.2)*0.724, (aR * 7.2)*0.724

  chnmix aL * rnd(0.62), "reverbsendl"
  chnmix aR * rnd(0.41), "reverbsendr"

endin

instr 118                                  // SOUND 6 - snare-ish
  p3 = 0.6                                 // define duration for this sound
  sig:a = tambourine(0.1 + rnd(0.4), p3 + rnd(0.5), 3000 + rnd(7000), 0.1 + rnd(0.5), 0, (10 + rnd(20)) * i(gBase), (50 + rnd(100)) * i(gBase), (80 + rnd(100)) * i(gBase))

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig * 0.6, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs (aL * 7.2)*0.724, (aR * 7.2)*0.724

  chnmix aL * rnd(0.22), "reverbsendl"
  chnmix aR * rnd(0.31), "reverbsendr"

endin

instr 119                                  // sound 7
  p3 = 0.7                                 // define duration for this sound
  sig:a = tambourine(0.1 + rnd(0.4), p3 + rnd(0.4), 2000 + rnd(6000), 0.1 + rnd(0.5), 0, (40 + rnd(50)) * i(gBase), (70 + rnd(200)) * i(gBase), (90 + rnd(300)) * i(gBase))

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig * 0.6, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs (aL * 7.2)*0.724, (aR * 7.2)*0.724

  chnmix aL * rnd(0.52), "reverbsendl"
  chnmix aR * rnd(0.41), "reverbsendr"

endin

instr 120                                  // sound 8
  p3 = 0.7                                 // define duration for this sound
  sig:a = tambourine(0.1 + rnd(0.4), p3 + rnd(0.3), 1000 + rnd(5000), 0.1 + rnd(0.5), 0, (80 + rnd(50)) * i(gBase), (130 + rnd(200)) * i(gBase), (390 + rnd(300)) * i(gBase))

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig * 0.6, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs (aL * 7.2)*0.724, (aR * 7.2)*0.724

  chnmix aL * rnd(0.42), "reverbsendl"
  chnmix aR * rnd(0.51), "reverbsendr"

endin

instr 1000
  revl:a = chnget:a("reverbsendl")
  revr:a = chnget:a("reverbsendr")
  denorm revl, revr
  kfb:k init 0.8
  kcf:k init 8000
  al:a, ar:a reverbsc revl, revr, 0.98, 11000
  outs (al * 7.2)*0.724, (ar * 7.2)*0.724
  chnclear "reverbsendl", "reverbsendr"
endin
</CsInstruments>
<CsScore>
i 111       0 900
i 1000      0 36
i "control" 0 36
</CsScore>
</CsoundSynthesizer>
