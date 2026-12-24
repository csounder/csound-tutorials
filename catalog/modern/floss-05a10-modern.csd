<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05a10-modern.csd: A Bass Line on Two Loops
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 4
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

seed 0                                          // seed random number generators from system clock

instr 1                                         // Bassline instrument
  kTempo:k = 90                                 // tempo in beats per second
  CfBase:k = randomi:k(1, 4, 0.2)               // base filter cutoff frequency described in octaves above the current pitch. Values should be greater than 0 up to about 8
  CfEnv:k = randomi:k(0, 4, 0.2)                // filter envelope depth. Values probably in the range 0 - 4 although negative numbers could be used for special effects
  Res:k = randomi:k(0.5, 0.9, 0.2)              // filter resonance. Suggested range 0 - 0.99
  Vol:k = 0.5                                   // volume control. Suggested range 0 - 1
  Decay:k = randomi:k(-10, 10, 0.2)             // decay shape of the filter. Suggested range -10 to +10. Zero=linear, negative=increasingly_concave, positive=increasingly_convex
  Waveform:k = 0                                // waveform of the audio oscillator. 0=sawtooth 2=square
  Dist:k = randomi:k(0, 0.8, 0.1)               // amount of distortion. Suggested range 0 - 1
  // read in phrase event widgets - use a macro to save typing
  PhFreq:k = kTempo / 240                       // frequency with which to repeat the entire phrase
  BtFreq:k = (kTempo) / 15                      // frequency of each 1/16th note
  // the first value of each pair defines the relative duration of that segment (just leave these as they are unless you want to create quirky rhythmic variations)
  // the second, the value itself. Note numbers (kNum) are defined as MIDI note numbers. Note On/Off (kOn) and hold (kHold) are defined as on/off switches, 1 or zero
  // envelopes with held segments        note:1         2         3         4         5         6         7         8         9         10         11         12         13         14         15         16           DUMMY
  Num:k = lpshold(PhFreq, 0, 0, 40, 1, 42, 1, 50, 1, 49, 1, 60, 1, 54, 1, 39, 1, 40, 1, 46, 1, 36, 1, 40, 1, 46, 1, 50, 1, 56, 1, 44, 1, 47, 1, 45) // need an extra 'dummy' value
  kOn:k = lpshold(PhFreq, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1)
  Hold:k = lpshold(PhFreq, 0, 0, 0, 1, 1, 1, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 1, 0, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 1, 0) // need an extra 'dummy' value

  Hold = vdel_k(Hold, 1 / BtFreq, 1)            // offset hold by 1/2 note duration
  Num = portk(Num, (0.01 * Hold))               // apply portamento to pitch changes - if note is not held, no portamento will be applied
  Cps:k = cpsmidinn(Num)
  Oct:k = octcps(Cps)
  // amplitude envelope
  // attack     sustain        decay      gap
  AmpEnv:k = loopseg(BtFreq, 0, 0, 0, 0.1, 1, 55 / kTempo, 1, 0.1, 0, 5 / kTempo, 0) // sustain segment duration (and therefore attack and decay segment durations) are dependent upon tempo
  AmpEnv = (Hold=0 ? AmpEnv : 1)                // if hold is off, use amplitude envelope, otherwise use constant value
  // filter envelope
  CfOct:k = looptseg(BtFreq, 0, 0, CfBase + CfEnv + Oct, Decay, 1, CfBase + Oct)
  CfOct = (Hold=0 ? CfOct : CfBase + Oct)       // if hold is off, use filter envelope, otherwise use steady state value
  CfOct = limit:k(CfOct, 4, 14)                 // limit the cutoff frequency to be within sensible limits
  // kCfOct    port         kCfOct, 0.05; smooth the cutoff frequency envelope with portamento
  WavTrig:k = changed(Waveform)                 // generate a 'bang' if waveform selector changes
  if WavTrig=1 then                             // if a 'bang' has been generated...
  reinit REINIT_VCO                             // begin a reinitialization pass from the label 'REINIT_VCO'
  endif
REINIT_VCO:                                     // a label
  Sig:a = vco2(0.4, Cps, i(Waveform) * 2, 0.5)  // generate audio using VCO oscillator
  rireturn                                      // return from initialization pass to performance passes
  Sig = moogladder(Sig, cpsoct(CfOct), Res)     // filter audio
  // aSig      moogvcf   aSig, cpsoct(kCfOct), kRes ;use moogvcf is CPU is struggling with moogladder
  // distortion
  SclLimit:i = ftgentmp(0, 0, 1024, -16, 1, 1024, -8, 0.01) // rescaling curve for clip 'limit' parameter
  SclGain:i = ftgentmp(0, 0, 1024, -16, 1, 1024, 4, 10) // rescaling curve for gain compensation
  kLimit:k = table:k(Dist, SclLimit, 1)         // read Limit value from rescaling curve
  kGain:k = table:k(Dist, SclGain, 1)           // read Gain value from rescaling curve
  TrigDist:k = changed(kLimit)                  // if limit value changes generate a 'bang'
  if TrigDist=1 then                            // if a 'bang' has been generated...
  reinit REINIT_CLIP                            // begin a reinitialization pass from label 'REINIT_CLIP'
  endif
REINIT_CLIP:
  Sig = clip(Sig, 0, i(kLimit))                 // clip distort audio signal
  rireturn
  Sig = Sig * kGain                             // compensate for gain loss from 'clip' processing
  kOn = port(kOn, 0.006)
  outall (Sig * AmpEnv * Vol * kOn) * 6.8       // audio sent to output, apply amp. envelope, volume control and note On/Off status
endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
