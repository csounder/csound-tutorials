<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05e04-modern.csd: A Reverb You Can Read
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)  // a sine wave
gRvbSend@global:a init 0                   // global audio variable initialized to zero
gRvbSendAmt@global:i = 0.4                 // reverb send amount (try range 0 - 1)

instr 1                                    // trigger drum hits
  ktrigger:k = metro(5)                    // rate of drum strikes
  drum:k = random:k(2, 4.999)              // randomly choose drum to strike
  schedkwhen ktrigger, 0, 0, drum, 0, 0.1  // strike a drum
endin

instr 2                                    // sound 1 - bass drum
  amp:i = random:i(0, 0.5)                 // amplitude randomly chosen from between the given values
  p3 = 0.2                                 // define duration for this sound
  env:a = line:a(1, p3, 0.001)             // amplitude envelope - percussive decay
  icps:i = exprand:i(30)                   // cycles-per-second offset randomly chosen from an exponential distribution
  kcps:k = expon:k(icps + 120, p3, 20)     // pitch glissando
  Sig:a = oscil:a(env * 0.5 * amp, kcps, gSine) // oscillator
  outs Sig, Sig                            // send audio to outputs
  gRvbSend = gRvbSend + (Sig * gRvbSendAmt) // add portion of signal to global reverb send audio variable
endin

instr 3                                    // sound 3 - snare
  Amp:i = random:i(0, 0.5)                 // amplitude randomly chosen from between the given values
  p3 = 0.3                                 // define duration for this sound
  Env:a = expon:a(1, p3, 0.001)            // amplitude envelope - percussive decay
  Nse:a = noise(1, 0)                      // create noise component for snare drum sound
  iCps:i = exprand:i(20)                   // cycles-per-second offset randomly chosen from an exponential distribution
  kCps:k = expon:k(250 + iCps, p3, 200 + iCps) // create tone component frequency glissando for snare drum sound
  Jit:a = randomi:a(0.2, 1.8, 10000)       // jitter on frequency for tone component
  Tne:a = oscil:a(Env, kCps * Jit, gSine)  // create tone component
  Sig:a = sum:a(Nse * 0.1, Tne)            // mix noise and tone sound components
  Res:a = comb(Sig, 0.02, 0.0035)          // pass signal through a comb filter to create static harmonic resonance
  Sig = Res * Env * Amp                    // apply envelope and amplitude factor to sound
  outs Sig, Sig                            // send audio to outputs
  gRvbSend = gRvbSend + (Sig * gRvbSendAmt) // add portion of signal to global reverb send audio variable
endin

instr 4                                    // sound 4 - closed hi-hat
  Amp:i = random:i(0, 1.5)                 // amplitude randomly chosen from between the given values
  p3 = 0.1                                 // define duration for this sound
  Env:a = expon:a(1, p3, 0.001)            // amplitude envelope - percussive decay
  Sig:a = noise(Env, 0)                    // create sound for closed hi-hat
  Sig = buthp(Sig * 0.5 * Amp, 12000)      // highpass filter sound
  Sig = buthp(Sig, 12000)                  // highpass filter sound again to sharpen cutoff
  outs Sig, Sig                            // send audio to outputs
  gRvbSend = gRvbSend + (Sig * gRvbSendAmt) // add portion of signal to global reverb send audio variable
endin

instr 5                                    // schroeder reverb - always on

  // read in variables from the score
  Rvt:k = p4
  kMix:k = p5

  // print some information about current settings gleaned from the score

  // four parallel comb filters
  a1:a = comb(gRvbSend, Rvt, 0.0297)       // comb filter 1
  a2:a = comb(gRvbSend, Rvt, 0.0371)       // comb filter 2
  a3:a = comb(gRvbSend, Rvt, 0.0411)       // comb filter 3
  a4:a = comb(gRvbSend, Rvt, 0.0437)       // comb filter 4
  asum:a = sum:a(a1, a2, a3, a4)           // sum (mix) the outputs of all 4 comb filters

  // two allpass filters in series
  a5:a = alpass(asum, 0.1, 0.005)          // send comb filter mix through first allpass filter
  aOut:a = alpass(a5, 0.1, 0.02291)        // send comb filter mix through second allpass filter

  amix:a = ntrpol:a(gRvbSend, aOut, kMix)  // create a dry/wet mix between the dry and the reverberated signal
  outs amix, amix                          // send audio to outputs
  clear gRvbSend                           // clear global audio variables
endin
</CsInstruments>
<CsScore>
// room reverb
i 1 0 10  // start drum machine trigger instr
i 5 0 11 1 0.5 "Room Reverb"  // start reverb

// tight ambience
i 1 11 10  // start drum machine trigger instr
i 5 11 11 0.3 0.9 "Tight Ambience"  // start reverb

//long reverb (low in the mix)
i 1    22     10  // start drum machine trigger instr
i 5    22     15   5  0.1 "Long Reverb (Low In the Mix)"  // start reverb

// very long reverb (high in the mix)
i 1 37 10  // start drum machine trigger instr
i 5 37 25 8 0.9 "Very Long Reverb (High in the Mix)"  // start reverb
e
</CsScore>
</CsoundSynthesizer>
