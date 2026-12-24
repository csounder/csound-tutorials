<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-drum-pads-modern.csd: Eight Drum Pads
// Unknown author. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gsine@global:i = ftgen(0, 0, 1024, 10, 1)     // a sine wave
gcos@global:i = ftgen(0, 0, 65536, 9, 1, 1, 90) // a cosine wave

instr 1

  gMOUSE_X@global:k = chnget:k("MOUSE_X")
  gMOUSE_Y@global:k = chnget:k("MOUSE_Y")
  gMOUSE_DOWN_LEFT@global:k = chnget:k("MOUSE_DOWN_LEFT")

  ix1:i = 10
  iy1:i = 10
  if (gMOUSE_X > ix1) && (gMOUSE_X < (ix1 + 200)) && (gMOUSE_Y > iy1) && (gMOUSE_Y < (iy1 + 200)) then
  inside1:k = 1
  else
  inside1 = 0
  endif

  if inside1=1 then
  gkx@global:k = (gMOUSE_X - ix1) / 200
  gky@global:k = (gMOUSE_Y - iy1) / 200
  gky = expcurve(1 - gky, 8)
  trig:k = trigger(gMOUSE_DOWN_LEFT, 0.5, 0)
  schedkwhen trig, 0, 0, 101, 0, 0.01, gkx, gky
  endif
  ix2:i = 220
  iy2:i = 10
  if (gMOUSE_X > ix2) && (gMOUSE_X < (ix2 + 200)) && (gMOUSE_Y > iy2) && (gMOUSE_Y < (iy2 + 200)) then
  inside2:k = 1
  else
  inside2 = 0
  endif

  if inside2=1 then
  gkx = (gMOUSE_X - ix2) / 200
  gky = (gMOUSE_Y - iy2) / 200
  gky = expcurve(1 - gky, 8)
  trig = trigger(gMOUSE_DOWN_LEFT, 0.5, 0)
  schedkwhen trig, 0, 0, 102, 0, 0.01, gkx, gky
  endif
  ix3:i = 430
  iy3:i = 10
  if (gMOUSE_X > ix3) && (gMOUSE_X < (ix3 + 200)) && (gMOUSE_Y > iy3) && (gMOUSE_Y < (iy3 + 200)) then
  inside3:k = 1
  else
  inside3 = 0
  endif

  if inside3=1 then
  gkx = (gMOUSE_X - ix3) / 200
  gky = (gMOUSE_Y - iy3) / 200
  gky = expcurve(1 - gky, 8)
  trig = trigger(gMOUSE_DOWN_LEFT, 0.5, 0)
  schedkwhen trig, 0, 0, 103, 0, 0.01, gkx, gky
  endif
  ix4:i = 640
  iy4:i = 10
  if (gMOUSE_X > ix4) && (gMOUSE_X < (ix4 + 200)) && (gMOUSE_Y > iy4) && (gMOUSE_Y < (iy4 + 200)) then
  inside4:k = 1
  else
  inside4 = 0
  endif

  if inside4=1 then
  gkx = (gMOUSE_X - ix4) / 200
  gky = (gMOUSE_Y - iy4) / 200
  gky = expcurve(1 - gky, 8)
  trig = trigger(gMOUSE_DOWN_LEFT, 0.5, 0)
  schedkwhen trig, 0, 0, 104, 0, 0.01, gkx, gky
  endif
  ix5:i = 10
  iy5:i = 220
  if (gMOUSE_X > ix5) && (gMOUSE_X < (ix5 + 200)) && (gMOUSE_Y > iy5) && (gMOUSE_Y < (iy5 + 200)) then
  inside5:k = 1
  else
  inside5 = 0
  endif

  if inside5=1 then
  gkx = (gMOUSE_X - ix5) / 200
  gky = (gMOUSE_Y - iy5) / 200
  gky = expcurve(1 - gky, 8)
  trig = trigger(gMOUSE_DOWN_LEFT, 0.5, 0)
  schedkwhen trig, 0, 0, 105, 0, 0.01, gkx, gky
  endif
  ix6:i = 220
  iy6:i = 220
  if (gMOUSE_X > ix6) && (gMOUSE_X < (ix6 + 200)) && (gMOUSE_Y > iy6) && (gMOUSE_Y < (iy6 + 200)) then
  inside6:k = 1
  else
  inside6 = 0
  endif

  if inside6=1 then
  gkx = (gMOUSE_X - ix6) / 200
  gky = (gMOUSE_Y - iy6) / 200
  gky = expcurve(1 - gky, 8)
  trig = trigger(gMOUSE_DOWN_LEFT, 0.5, 0)
  schedkwhen trig, 0, 0, 106, 0, 0.01, gkx, gky
  endif
  ix7:i = 430
  iy7:i = 220
  if (gMOUSE_X > ix7) && (gMOUSE_X < (ix7 + 200)) && (gMOUSE_Y > iy7) && (gMOUSE_Y < (iy7 + 200)) then
  inside7:k = 1
  else
  inside7 = 0
  endif

  if inside7=1 then
  gkx = (gMOUSE_X - ix7) / 200
  gky = (gMOUSE_Y - iy7) / 200
  gky = expcurve(1 - gky, 8)
  trig = trigger(gMOUSE_DOWN_LEFT, 0.5, 0)
  schedkwhen trig, 0, 0, 107, 0, 0.01, gkx, gky
  endif
  ix8:i = 640
  iy8:i = 220
  if (gMOUSE_X > ix8) && (gMOUSE_X < (ix8 + 200)) && (gMOUSE_Y > iy8) && (gMOUSE_Y < (iy8 + 200)) then
  inside8:k = 1
  else
  inside8 = 0
  endif

  if inside8=1 then
  gkx = (gMOUSE_X - ix8) / 200
  gky = (gMOUSE_Y - iy8) / 200
  gky = expcurve(1 - gky, 8)
  trig = trigger(gMOUSE_DOWN_LEFT, 0.5, 0)
  schedkwhen trig, 0, 0, 108, 0, 0.01, gkx, gky
  endif
endin

instr 101                                     // bass drum
  p3 = 2                                      // NOTE DURATION. SCALED USING GUI 'Decay' KNOB

  // sustain and body of the sound
  mul:k = transeg:k(0.2, p3 * 0.5, -15, 0.01, p3 * 0.5, 0, 0) // partial strengths multiplier used by gbuzz. decays from a sound with overtones to a sine tone.
  bend:k = transeg:k(0.5, 1.2, -4, 0, 1, 0, 0) // slight pitch bend at the start of the note
  sig:a = gbuzz(0.5, 50 * semitone(bend), 20, 1, mul, gcos) // gbuzz tone
  env:a = transeg:a(1, p3 - 0.004, -6, 0)     // amplitude envelope for sustain of the sound
  att:a = linseg:a(0, 0.004, 1)               // soft attack
  sig = sig * env * att

  // hard, short attack of the sound
  env = linseg:a(1, 0.07, 0)                  // amplitude envelope (fast decay)
  cps:a = expsega(400, 0.07, 0.001, 1, 0.001) // frequency of the attack sound. quickly glisses from 400 Hz to sub-audio
  imp:a = oscili:a(env, cps, gsine)           // create attack sound

  mix:a = ((sig * 0.5) + (imp * 0.35)) * p5   // MIX SUSTAIN AND ATTACK SOUND ELEMENTS AND SCALE USING GUI 'Level' KNOB

  aL:a, aR:a pan2 mix, p4                     // pan the monophonic sound
  outs aL, aR                                 // send audio to outputs
endin

instr 102                                     // snare drum
  // sound consists of two sine tones, an octave apart and a noise signal
  frq:i = 342                                 // frequency of the tones
  NseDur:i = 0.3                              // duration of the noise component
  PchDur:i = 0.1                              // duration of the sine tones component
  p3 = NseDur                                 // p3 duration taken from noise component duration (alwats the longest component)

  // sine tones component
  env1:a = expseg:a(1, PchDur, 0.0001, p3 - PchDur, 0.0001) // amplitude envelope
  pitch1:a = oscili:a(1, frq, gsine)          // sine tone 1
  pitch2:a = oscili:a(0.25, frq * 0.5, gsine) // sine tone 2 (an octave lower)
  apitch:a = (pitch1 + pitch2) * 0.75         // mix the two sine tones

  // noise component
  env2:a = expon:a(1, p3, 0.0005)             // amplitude envelope
  anoise:a = noise(0.75, 0)                   // create some noise
  anoise = butbp(anoise, 10000, 10000)        // bandpass filter the noise signal
  anoise = buthp(anoise, 1000)                // highpass filter the noise signal
  kcf:k = expseg:k(5000, 0.1, 3000, p3 - 0.2, 3000) // cutoff frequency for a lowpass filter
  anoise = butlp(anoise, kcf)                 // lowpass filter the noise signal
  mix:a = ((apitch * env1) + (anoise * env2)) * p5 // MIX AUDIO SIGNALS AND SCALE ACCORDING TO GUI 'Level' CONTROL
  aL:a, aR:a pan2 mix, p4                     // pan the monophonic audio signal
  outs aL, aR                                 // send audio to outputs
endin

instr 103                                     // open high hat
  Frq1:k = 296                                // frequencies of the 6 oscillators
  Frq2:k = 285
  Frq3:k = 365
  Frq4:k = 348
  Frq5:k = 420
  Frq6:k = 835
  p3 = 0.5                                    // duration of the note

  // sound consists of 6 pulse oscillators mixed with a noise component
  // pitched element
  env:a = linseg:a(1, p3 - 0.05, 0.1, 0.05, 0) // amplitude envelope for the pulse oscillators
  ipw:i = 0.25                                // pulse width
  a1:a = vco2(0.5, Frq1, 2, ipw)              // pulse oscillators...
  a2:a = vco2(0.5, Frq2, 2, ipw)
  a3:a = vco2(0.5, Frq3, 2, ipw)
  a4:a = vco2(0.5, Frq4, 2, ipw)
  a5:a = vco2(0.5, Frq5, 2, ipw)
  a6:a = vco2(0.5, Frq6, 2, ipw)
  mix:a = sum:a(a1, a2, a3, a4, a5, a6)       // mix the pulse oscillators
  mix = reson(mix, 5000, 5000, 1)             // bandpass filter the mixture
  mix = buthp(mix, 5000)                      // highpass filter the sound...
  mix = buthp(mix, 5000)                      // ...and again
  mix = mix * env                             // apply the amplitude envelope

  // noise element
  anoise:a = noise(0.8, 0)                    // generate some white noise
  env = linseg:a(1, p3 - 0.05, 0.1, 0.05, 0)  // create an amplitude envelope
  kcf:k = expseg:k(20000, 0.7, 9000, p3 - 0.1, 9000) // create a cutoff freq. envelope
  anoise = butlp(anoise, kcf)                 // lowpass filter the noise signal
  anoise = buthp(anoise, 8000)                // highpass filter the noise signal
  anoise = anoise * env                       // apply the amplitude envelope

  // mix pulse oscillator and noise components
  mix = (mix + anoise) * p5 * 0.55
  aL:a, aR:a pan2 mix, p4                     // pan monophonic signal
  outs aL, aR                                 // send to outputs
  kactive:k = active:k(p1 + 1)                // check number of active instances of closed high hat instrument
  if kactive > 0 then                         // if high-hat closed is active...
  turnoff                                     // turn off this instrument
  endif
endin

instr 104                                     // closed high hat
  Frq1:k = 296                                // frequencies of the 6 oscillators
  Frq2:k = 285
  Frq3:k = 365
  Frq4:k = 348
  Frq5:k = 420
  Frq6:k = 835
  dur:i = 0.088                               // duration of the note
  p3 = dur

  iactive:i = active:i(p1 - 1)                // sense activity of previous instrument (open high hat)
  if iactive > 0 then                         // if 'open high hat' is active...
  turnoff2 p1 - 1, 0, 0                       // turn it off (closed high hat takes presidence)
  endif

  // pitched element
  env:a = expsega(1, dur, 0.001, 1, 0.001)    // amplitude envelope for the pulse oscillators
  ipw:i = 0.25                                // pulse width
  a1:a = vco2(0.5, Frq1, 2, ipw)              // pulse oscillators...
  a2:a = vco2(0.5, Frq2, 2, ipw)
  a3:a = vco2(0.5, Frq3, 2, ipw)
  a4:a = vco2(0.5, Frq4, 2, ipw)
  a5:a = vco2(0.5, Frq5, 2, ipw)
  a6:a = vco2(0.5, Frq6, 2, ipw)
  mix:a = sum:a(a1, a2, a3, a4, a5, a6)       // mix the pulse oscillators
  mix = reson(mix, 5000, 5000, 1)             // bandpass filter the mixture
  mix = buthp(mix, 5000)                      // highpass filter the sound...
  mix = buthp(mix, 5000)                      // ...and again
  mix = mix * env                             // apply the amplitude envelope

  // noise element
  anoise:a = noise(0.8, 0)                    // generate some white noise
  env = expsega(1, dur, 0.001, 1, 0.001)      // create an amplitude envelope
  kcf:k = expseg:k(20000, 0.7, 9000, dur - 0.1, 9000) // create a cutoff freq. envelope
  anoise = butlp(anoise, kcf)                 // lowpass filter the noise signal
  anoise = buthp(anoise, 8000)                // highpass filter the noise signal
  anoise = anoise * env                       // apply the amplitude envelope

  // mix pulse oscillator and noise components
  mix = (mix + anoise) * p5 * 0.55
  aL:a, aR:a pan2 mix, p4                     // pan monophonic signal
  outs aL, aR                                 // send to outputs
endin

instr 105                                     // high tom
  frq:i = 200                                 // frequency
  p3 = 0.5                                    // duration of this note

  // sine tone signal
  AmpEnv:a = transeg:a(1, p3, -10, 0.001)     // amplitude envelope for sine tone signal
  afmod:a = expsega(5, 0.125 / frq, 1, 1, 1)  // frequency modulation envelope. gives the tone more of an attack.
  sig:a = oscili:a(-AmpEnv * 0.6, frq * afmod, gsine) // sine tone signal

  // noise signal
  EnvNse:a = transeg:a(1, p3, -6, 0.001)      // amplitude envelope for noise signal
  anoise:a = dust2:a(0.4, 8000)               // generate noise signal
  anoise = reson(anoise, 400, 800, 1)         // bandpass filter the noise signal
  anoise = buthp(anoise, 100)                 // highpass filter the nosie signal
  anoise = butlp(anoise, 1000)                // lowpass filter the noise signal
  anoise = anoise * EnvNse                    // scale noise signal with amplitude envelope

  // mix the two sound components
  mix:a = (sig + anoise) * p5
  aL:a, aR:a pan2 mix, p4                     // pan monophonic signal
  outs aL, aR                                 // send audio to outputs
endin

instr 106                                     // mid tom
  frq:i = 133                                 // frequency
  p3 = 0.6                                    // duration of this note

  // sine tone signal
  AmpEnv:a = transeg:a(1, p3, -10, 0.001)     // amplitude envelope for sine tone signal
  afmod:a = expsega(5, 0.125 / frq, 1, 1, 1)  // frequency modulation envelope. gives the tone more of an attack.
  sig:a = oscili:a(-AmpEnv * 0.6, frq * afmod, gsine) // sine tone signal

  // noise signal
  EnvNse:a = transeg:a(1, p3, -6, 0.001)      // amplitude envelope for noise signal
  anoise:a = dust2:a(0.4, 8000)               // generate noise signal
  anoise = reson(anoise, 400, 800, 1)         // bandpass filter the noise signal
  anoise = buthp(anoise, 100)                 // highpass filter the nosie signal
  anoise = butlp(anoise, 600)                 // lowpass filter the noise signal
  anoise = anoise * EnvNse                    // scale noise signal with amplitude envelope

  // mix the two sound components
  mix:a = (sig + anoise) * p5
  aL:a, aR:a pan2 mix, p4                     // pan monophonic signal
  outs aL, aR                                 // send audio to outputs
endin

instr 107                                     // low tom
  frq:i = 90                                  // frequency
  p3 = 0.7                                    // duration of this note

  // sine tone signal
  AmpEnv:a = transeg:a(1, p3, -10, 0.001)     // amplitude envelope for sine tone signal
  afmod:a = expsega(5, 0.125 / frq, 1, 1, 1)  // frequency modulation envelope. gives the tone more of an attack.
  sig:a = oscili:a(-AmpEnv * 0.6, frq * afmod, gsine) // sine tone signal

  // noise signal
  EnvNse:a = transeg:a(1, p3, -6, 0.001)      // amplitude envelope for noise signal
  anoise:a = dust2:a(0.4, 8000)               // generate noise signal
  anoise = reson(anoise, 40, 800, 1)          // bandpass filter the noise signal
  anoise = buthp(anoise, 100)                 // highpass filter the nosie signal
  anoise = butlp(anoise, 600)                 // lowpass filter the noise signal
  anoise = anoise * EnvNse                    // scale noise signal with amplitude envelope

  // mix the two sound components
  mix:a = (sig + anoise) * p5
  aL:a, aR:a pan2 mix, p4                     // pan monophonic signal
  outs aL, aR                                 // send audio to outputs
endin

instr 108                                     // cymbal
  Frq1:k = 296                                // frequencies of the 6 oscillators
  Frq2:k = 285
  Frq3:k = 365
  Frq4:k = 348
  Frq5:k = 420
  Frq6:k = 835
  p3 = 2                                      // duration of the note

  // sound consists of 6 pulse oscillators mixed with a noise component
  // pitched element
  env:a = expon:a(1, p3, 0.0001)              // amplitude envelope for the pulse oscillators
  ipw:i = 0.25                                // pulse width
  a1:a = vco2(0.5, Frq1, 2, ipw)              // pulse oscillators...
  a2:a = vco2(0.5, Frq2, 2, ipw)
  a3:a = vco2(0.5, Frq3, 2, ipw)
  a4:a = vco2(0.5, Frq4, 2, ipw)
  a5:a = vco2(0.5, Frq5, 2, ipw)
  a6:a = vco2(0.5, Frq6, 2, ipw)
  mix:a = sum:a(a1, a2, a3, a4, a5, a6)       // mix the pulse oscillators
  mix = reson(mix, 5000, 5000, 1)             // bandpass filter the mixture
  mix = buthp(mix, 10000)                     // highpass filter the sound
  mix = butlp(mix, 12000)                     // lowpass filter the sound...
  mix = butlp(mix, 12000)                     // and again...
  mix = mix * env                             // apply the amplitude envelope

  // noise element
  anoise:a = noise(0.8, 0)                    // generate some white noise
  env = expsega(1, 0.3, 0.07, p3 - 0.1, 0.00001) // create an amplitude envelope
  kcf:k = expseg:k(14000, 0.7, 7000, p3 - 0.1, 5000) // create a cutoff freq. envelope
  anoise = butlp(anoise, kcf)                 // lowpass filter the noise signal
  anoise = buthp(anoise, 8000)                // highpass filter the noise signal
  anoise = anoise * env                       // apply the amplitude envelope

  // mix pulse oscillator and noise components
  mix = (mix + anoise) * p5 * 0.85
  aL:a, aR:a pan2 mix, p4                     // pan monophonic signal
  outs aL, aR                                 // send to outputs
endin
</CsInstruments>
<CsScore>
// bass drum 101, snare 102, open hat 103, closed hat 104, toms 105 to 107, cymbal 108: p4 = pan, p5 = level
i 101 0     1   0.5  0.7
i 101 0.75  1   0.5  0.7
i 101 1     1   0.5  0.7
i 102 0.5   1   0.45 0.6
i 102 1.5   1   0.45 0.6
i 104 0     0.2 0.6  0.35
i 104 0.25  0.2 0.6  0.35
i 104 0.5   0.2 0.6  0.35
i 104 0.75  0.2 0.6  0.35
i 104 1     0.2 0.6  0.35
i 104 1.25  0.2 0.6  0.35
i 104 1.5   0.2 0.6  0.35
i 103 1.75  0.5 0.6  0.35
i 108 0     3   0.7  0.4
i 101 2     1   0.5  0.7
i 101 2.75  1   0.5  0.7
i 101 3     1   0.5  0.7
i 102 2.5   1   0.45 0.6
i 102 3.5   1   0.45 0.6
i 104 2     0.2 0.6  0.35
i 104 2.25  0.2 0.6  0.35
i 104 2.5   0.2 0.6  0.35
i 104 2.75  0.2 0.6  0.35
i 104 3     0.2 0.6  0.35
i 104 3.25  0.2 0.6  0.35
i 104 3.5   0.2 0.6  0.35
i 103 3.75  0.5 0.6  0.35
i 101 4     1   0.5  0.7
i 101 4.75  1   0.5  0.7
i 101 5     1   0.5  0.7
i 102 4.5   1   0.45 0.6
i 102 5.5   1   0.45 0.6
i 104 4     0.2 0.6  0.35
i 104 4.25  0.2 0.6  0.35
i 104 4.5   0.2 0.6  0.35
i 104 4.75  0.2 0.6  0.35
i 104 5     0.2 0.6  0.35
i 104 5.25  0.2 0.6  0.35
i 104 5.5   0.2 0.6  0.35
i 103 5.75  0.5 0.6  0.35
i 101 6     1   0.5  0.7
i 101 6.75  1   0.5  0.7
i 101 7     1   0.5  0.7
i 102 6.5   1   0.45 0.6
i 102 7.5   1   0.45 0.6
i 104 6     0.2 0.6  0.35
i 104 6.25  0.2 0.6  0.35
i 104 6.5   0.2 0.6  0.35
i 104 6.75  0.2 0.6  0.35
i 104 7     0.2 0.6  0.35
i 104 7.25  0.2 0.6  0.35
i 104 7.5   0.2 0.6  0.35
i 103 7.75  0.5 0.6  0.35
i 105 7.25  1   0.2  0.6
i 106 7.5   1   0.5  0.6
i 107 7.75  1   0.8  0.6
i 101 8     1   0.5  0.7
i 101 8.75  1   0.5  0.7
i 101 9     1   0.5  0.7
i 102 8.5   1   0.45 0.6
i 102 9.5   1   0.45 0.6
i 104 8     0.2 0.6  0.35
i 104 8.25  0.2 0.6  0.35
i 104 8.5   0.2 0.6  0.35
i 104 8.75  0.2 0.6  0.35
i 104 9     0.2 0.6  0.35
i 104 9.25  0.2 0.6  0.35
i 104 9.5   0.2 0.6  0.35
i 103 9.75  0.5 0.6  0.35
i 108 8     3   0.7  0.4
i 101 10    1   0.5  0.7
i 101 10.75 1   0.5  0.7
i 101 11    1   0.5  0.7
i 102 10.5  1   0.45 0.6
i 102 11.5  1   0.45 0.6
i 104 10    0.2 0.6  0.35
i 104 10.25 0.2 0.6  0.35
i 104 10.5  0.2 0.6  0.35
i 104 10.75 0.2 0.6  0.35
i 104 11    0.2 0.6  0.35
i 104 11.25 0.2 0.6  0.35
i 104 11.5  0.2 0.6  0.35
i 103 11.75 0.5 0.6  0.35
i 101 12    1   0.5  0.7
i 101 12.75 1   0.5  0.7
i 101 13    1   0.5  0.7
i 102 12.5  1   0.45 0.6
i 102 13.5  1   0.45 0.6
i 104 12    0.2 0.6  0.35
i 104 12.25 0.2 0.6  0.35
i 104 12.5  0.2 0.6  0.35
i 104 12.75 0.2 0.6  0.35
i 104 13    0.2 0.6  0.35
i 104 13.25 0.2 0.6  0.35
i 104 13.5  0.2 0.6  0.35
i 103 13.75 0.5 0.6  0.35
i 101 14    1   0.5  0.7
i 101 14.75 1   0.5  0.7
i 101 15    1   0.5  0.7
i 102 14.5  1   0.45 0.6
i 102 15.5  1   0.45 0.6
i 104 14    0.2 0.6  0.35
i 104 14.25 0.2 0.6  0.35
i 104 14.5  0.2 0.6  0.35
i 104 14.75 0.2 0.6  0.35
i 104 15    0.2 0.6  0.35
i 104 15.25 0.2 0.6  0.35
i 104 15.5  0.2 0.6  0.35
i 103 15.75 0.5 0.6  0.35
i 105 15.25 1   0.2  0.6
i 106 15.5  1   0.5  0.6
i 107 15.75 1   0.8  0.6
e
</CsScore>
</CsoundSynthesizer>
