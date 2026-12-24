<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-loop-sequencer-modern.csd: A Simple Loop Sequencer
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// 1, 2, 3, 4, 5, 6, 7, 8, 9,10,11,12,13,14,15,16
gi1@global:i = ftgen(0, 0, 16, 2, 1, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 0) // bass drum
gi2@global:i = ftgen(0, 0, 16, 2, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1) // kalimba
gi3@global:i = ftgen(0, 0, 16, 2, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0) // snare
gi4@global:i = ftgen(0, 0, 16, 2, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0) // closed hi-hat
gi5@global:i = ftgen(0, 0, 16, 2, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1) // open hi-hat
gi6@global:i = ftgen(0, 0, 16, 2, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0) // tambourine

gsine@global:i = ftgen(0, 0, 4096, 10, 1)

gndx@global:i = 0

gtempo@global:k init 90

instr 1
  tick:k = metro((gtempo * 4) / 60)
  schedkwhen tick, 0, 0, 2, 0, 0.001, 0
endin

instr 2

  OnOff1:i = table:i(gndx, gi1)
  schedkwhen OnOff1, 0, 0, p1 + 1, 0, 0.2
  OnOff2:i = table:i(gndx, gi2)
  schedkwhen OnOff2, 0, 0, p1 + 2, 0, 0.2
  OnOff3:i = table:i(gndx, gi3)
  schedkwhen OnOff3, 0, 0, p1 + 3, 0, 0.2
  OnOff4:i = table:i(gndx, gi4)
  schedkwhen OnOff4, 0, 0, p1 + 4, 0, 0.2
  OnOff5:i = table:i(gndx, gi5)
  schedkwhen OnOff5, 0, 0, p1 + 5, 0, 0.2
  OnOff6:i = table:i(gndx, gi6)
  schedkwhen OnOff6, 0, 0, p1 + 6, 0, 0.2
  gndx = wrap:i(gndx + 1, 0, 16)
  turnoff
endin

instr 3                                                   // sound 1 - bass drum
  p3 = 0.2                                                // define duration for this sound
  env:a = expon:a(rnd(0.5) + 0.5, p3, 0.001)              // amplitude envelope - percussive decay
  cps:k = expon:k(200, p3, 20)                            // pitch glissando
  sig:a = oscil:a(env * 0.5, cps, gsine)                  // oscillator
  outall sig                                              // send audio to outputs
endin

instr 4                                                   // sound 2 - kalimba (bar model)
  p3 = 2.6                                                // define duration for this sound
  sig:a = barmodel(1, 1, 80, 1, 0, 2.6, 0.5, 6000, 0.07)  // KALIMBA SOUND CREATED USING barmodel OPCODE (SEE CSOUND MANUAL FOR MORE INFO.)
  outall sig * (rnd(0.5) + 0.5) * 0.1                     // send audio to outputs and attenuate using gain controls
endin

instr 5                                                   // sound 3 - snare
  p3 = 0.15                                               // define duration for this sound
  env:a = expon:a(rnd(0.5) + 0.5, p3, 0.001)              // amplitude envelope - percussive decay
  nse:a = noise(1, 0)                                     // create noise component for snare drum sound
  cps:k = expon:k(400, p3, 20)                            // create tone component frequency glissando for snare drum sound
  jit:a = randomi:a(0.2, 1.8, 10000)                      // jitter on frequency for tone component
  tne:a = oscil:a(env, cps * jit, gsine)                  // create tone component
  sig:a = sum:a(nse * 0.5, tne * 5)                       // mix noise and tone sound components
  res:a = comb(sig, 0.02, 0.0035)                         // pass signal through a comb filter to create static harmonic resonance
  outall res * env * 0.1                                  // send audio to outputs, apply envelope and attentuate using gain controls
endin

instr 6                                                   // sound 4 - closed hi-hat
  turnoff2 7, 0, 0                                        // TURN OFF ALL INSTANCES OF instr 7 (OPEN HI-HAT)
  p3 = 0.1                                                // define duration for this sound
  env:a = expon:a(rnd(0.5) + 0.5, p3, 0.001)              // amplitude envelope - percussive decay
  sig:a = noise(env * 0.3, 0)                             // create sound for closed hi-hat
  sig = buthp(sig, 7000)                                  // highpass filter sound
  outall sig                                              // send audio to outputs
endin

instr 7                                                   // sound 5 - open hi-hat
  p3 = 1                                                  // define duration for this sound
  env:a = expon:a(rnd(0.5) + 0.5, p3, 0.001)              // amplitude envelope - percussive decay
  sig:a = noise(env * 0.3, 0)                             // create sound for closed hi-hat
  sig = buthp(sig, 7000)                                  // highpass filter sound
  outall sig                                              // send audio to outputs
endin

instr 8                                                   // sound 6 - tambourine
  p3 = 0.5                                                // define duration for this sound
  sig:a = tambourine(0.1, 0.01, 32, 0.47, 0, 2300, 5600, 8000) // TAMBOURINE SOUND CREATED USING tambourine PHYSICAL MODELLING OPCODE (SEE CSOUND MANUAL FOR MORE INFO.)
  outall sig * (rnd(0.5) + 0.5)                           // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
