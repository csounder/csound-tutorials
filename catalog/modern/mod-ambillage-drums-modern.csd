<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-ambillage-drums-modern.csd: Ambillage: Drums
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// inspired by Iain McCurdy's Generative Drum Machine (March 2024)

gSine@global:i = ftgen(0, 0, 2^16, 10, 1)  // a sine wave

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

instr 1                                    // trigger lo drum hits
  gkRate@global:k = p4
  gAmp1@global:k = p5
  ktrigger:k = metrobpm(gkRate * gspeed)   // rate of drum strikes
  drum:k = random:k(2, 5.999)              // randomly choose drum to strike
  schedkwhen ktrigger, 0, 0, drum, 0, 0.1  // strike a drum
endin

instr 2                                    // sound 1 - low drum
  amp:i = random:i(0, 0.34)                // amplitude randomly chosen from between the given values
  p3 = 0.956                               // define duration for this sound
  env:a = expon:a(1, p3, 0.001)            // amplitude envelope - percussive decay
  icps:i = exprand:i(33 + rnd(3))          // cycles-per-second offset randomly chosen from an exponential distribution
  kcps:k = expon:k(icps, p3, 33)           // pitch glissando
  Sig:a = oscil:a(env * 0.4 * amp, kcps, gSine) // oscillator

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 Sig * gAmp1, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 16, aR * 16

endin

instr 3
endin

instr 4
endin

instr 5
endin

instr 11                                   // trigger mid drum hits
  gkRate = p4
  gAmp11@global:k = p5
  ktrigger:k = metrobpm(gkRate * gspeed)   // rate of drum strikes
  drum:k = random:k(12, 14.999)            // randomly choose drum to strike
  schedkwhen ktrigger, 0, 0, drum, 0, 0.1  // strike a drum
endin

instr 12                                   // sound - mid drum
  amp:i = random:i(0, 0.3)                 // amplitude randomly chosen from between the given values
  p3 = 0.01                                // define duration for this sound
  env:a = expon:a(1, p3, 0.001)            // amplitude envelope - percussive decay
  icps:i = exprand:i(600 + rnd(100))       // cycles-per-second offset randomly chosen from an exponential distribution
  kcps:k = expon:k(icps, p3, 600)          // pitch glissando
  Sig:a = poscil:a(env * 0.4 * amp, kcps, gSine) // oscillator

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 Sig * gAmp11, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 16, aR * 16

endin

instr 13
endin

instr 14
endin

instr 21                                   // trigger - hi drum hits
  giRate@global:i = p4
  gAmp21@global:k = p5

  met:i = giRate
  mov:i = p3 / 5
  rate:k = linseg:k(met, mov, met * 8, mov, met * 2, mov, met * 7, mov, met * 3, mov, met * 0.9, mov, met * 0.1)
  ktrigger:k = metrobpm(rate * gspeed)     // rate of drum strikes
  drum:k = random:k(22, 27.999)            // randomly choose drum to strike
  schedkwhen ktrigger, 0, 0, drum, 0, 0.1  // strike a drum
endin

instr 22                                   // sound - hi drum
  amp:i = random:i(0, 0.4)                 // amplitude randomly chosen from between the given values
  p3 = 0.01                                // define duration for this sound
  env:a = expon:a(1, p3, 0.001)            // amplitude envelope - percussive decay
  icps:i = exprand:i(3200 + rnd(500))      // cycles-per-second offset randomly chosen from an exponential distribution
  kcps:k = expon:k(icps + 2000, p3, 100)   // pitch glissando
  Sig:a = oscil:a(env * 0.5 * amp, kcps, gSine) // oscillator

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 Sig * gAmp21, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 16, aR * 16

endin

instr 23
endin

instr 24
endin

instr 25
endin

instr 26
endin

instr 27
endin

instr 111                                  // trigger hats and snare hits
  gkRate = p4
  gAmp111@global:k = p5
  ktrigger:k = metrobpm(gkRate * gspeed)   // rate of drum strikes
  drum:k = random:k(116, 130.999)          // randomly choose drum to strike
  schedkwhen ktrigger, 0, 0, drum, 0, 0.1  // strike a drum
endin

instr 116                                  // sound 4 - closed hi-hat
  p3 = 0.01                                // define duration for this sound
  env:a = expon:a(0.1 + rnd(0.3), p3 + rnd(0.2), 0.001) // amplitude envelope - percussive decay
  Sig:a = noise(env + rnd(0.2), 0)         // create sound for closed hi-hat
  Sig = buthp(Sig, 1000 + rnd(5000))       // highpass filter sound

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 Sig * gAmp111, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 16, aR * 16

endin

instr 117
endin

instr 118
endin

instr 119                                  // sound 5 - open hi-hat
  p3 = 0.3                                 // define duration for this sound
  env:a = expon:a(0.1 + rnd(0.3), p3 + rnd(0.5), 0.001) // amplitude envelope - percussive decay
  Sig:a = noise(env, 0)                    // create sound for closed hi-hat
  Sig = buthp(Sig, 2000 + rnd(3000))       // highpass filter sound

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 Sig * gAmp111, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 16, aR * 16

endin

instr 120
endin

instr 121
endin

instr 122                                  // SOUND 6 - snare-ish
  p3 = 0.6                                 // define duration for this sound
  Sig:a = tambourine(0.1 + rnd(0.4), p3 + rnd(0.35), 3000 + rnd(7000), 0.1 + rnd(0.5), 0, 2000 + rnd(2000), 3000 + rnd(3000), 4000 + rnd(4000))

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 Sig * gAmp111, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 16, aR * 16

endin

instr 123
endin

instr 124
endin

instr 125
endin

instr 126                                  // sound 7
  p3 = 0.5                                 // define duration for this sound
  Sig:a = tambourine(0.1 + rnd(0.4), p3 + rnd(0.4), 2000 + rnd(6000), 0.1 + rnd(0.5), 0, 4000 + rnd(400), 700 + rnd(2000), 900 + rnd(3000))

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 Sig * gAmp111, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 16, aR * 16

endin

instr 127
endin

instr 128
endin

instr 129
endin

instr 130                                  // sound 8
  p3 = 0.4                                 // define duration for this sound
  Sig:a = tambourine(0.1 + rnd(0.4), p3 + rnd(0.3), 1000 + rnd(8000), 0.1 + rnd(0.5), 0, 8000 + rnd(50), 1390 + rnd(2000), 3900 + rnd(3000))

  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 Sig * gAmp111, kpan

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 16, aR * 16

endin
</CsInstruments>
<CsScore>
i 1         00 36 400 0.9  // start low drum trigger instr
i 11        10 16 220 0.7  // start mid drum trigger instr
i 21        20 20 102 0.6  // start hi drum trigger instr
i 111       30 15 426 0.21
i 11        42 16 210 0.7
i 11        49 20 218 0.7
i 21        54 6  130 0.7
i "control" 00 36
</CsScore>
</CsoundSynthesizer>
