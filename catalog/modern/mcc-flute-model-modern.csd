<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-flute-model-modern.csd: A Flute
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0
// fltk interface code

// label   | width | height | x | y

// buttons                                    on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1        // On (FLTK) / Off (MIDI)
gMonoStereo@global:k init 1   // Mono / Stereo

// value display boxes label  | width | height | x |  y

// sliders                      min |   max  | exp | type |  disp    | width | height | x  | y
gamp@global:k init 0.2        // Amplitude: Amplitude, 0 to 1
gfreq@global:k init 750       // Frequency, 20 to 20000
gjet@global:k init 0.34       // Air jet, 0 to 10
gatt@global:k init 0.1        // Attack time, 0 to 1
gdek@global:k init 0.1        // Decay time, 0 to 1
gngain@global:k init 0.1      // Amplitude: Amplitude of Breath Noise, 0 to 1
gvibf@global:k init 5         // Vibrato: Frequency, -30 to 30
gvibamp@global:k init 0.1     // Vibrato: Amplitude, 0 to 3
gminfreq@global:k init 20     // Minimum frequency, 20 to 20000
gjetrf@global:k init 0.08     // Amount of Reflection of Breath Jet (i-rate), 0 to 1
gendrf@global:k init 1        // Breath Jet Reflection Coefficient (i-rate), 0 to 1

// borders    type | font | size | width | height | x | y

// text boxes      type | font | size | width | height | x |  y

// buttons                              on | off | type | width | height | x | y | opcode | ins | starttim | dur
gJetEnv@global:k init 0       // On / Off
gNseEnv@global:k init 0       // On / Off

// value display boxes label  | width | height | x |  y

// knobs       min    |   max | exp|  type |  disp    | width | x |  y
gJlev1@global:k init 1        // Jet envelope: Level 1, 0.005 to 10
gJtim1@global:k init 0.1      // Jet envelope: Time 1, 0.001 to 5
gJlev2@global:k init 10       // Jet envelope: Level 2, 0.005 to 10
gJtim2@global:k init 0.1      // Jet envelope: Time 2, 0.001 to 5
gJSusLev@global:k init 1      // Jet envelope: Sustain level, 0.005 to 10
gJRelTim@global:k init 0.1    // Jet envelope: Release time, 0.001 to 5
gJRelLev@global:k init 1      // Jet envelope: Release level, 0.005 to 10
gNAttLev@global:k init 1      // Noise envelope: Attack level, -1 to 1
gNAttTim@global:k init 0.15   // Noise envelope: Attack time, 0.001 to 5
gNSusLev@global:k init 0      // Noise envelope: Sustain level, -1 to 1
gNRelTim@global:k init 0.05   // Noise envelope: Release time, 0.001 to 5
gNRelLev@global:k init 0.5    // Noise envelope: Release level, -1 to 1
gHPF@global:k init 100        // Filter: Highpass, 20 to 20000
gLPF@global:k init 4000       // Filter: Lowpass, 20 to 20000
gAAttTim@global:k init 0.1    // Amplitude envelope: Attack time, 0.001 to 5
gASusLev@global:k init 0.141  // Amplitude envelope: Sustain level, 0 to 1
gARelTim@global:k init 0.1    // Amplitude envelope: Release time, 0.001 to 5
gRvbSend@global:k init 0.2    // Reverb: Send, 0 to 1
gRvbSize@global:k init 0.8    // Reverb: Size, 0.5 to 0.99

// set initial values for valuators

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 131072, 10, 1) // sine wave (used for vibrato)
gsendL@global:a, gsendR@global:a init 0
instr 1                       // MIDI activated instrument
  if p4 == 0 then             // sense fltk on/off switch
  turnoff                     // turnoff this instrument immediately
  endif
  oct:i = octmidinn(p4)       // read note values from MIDI input in the 'oct' format
  amp:i = p5 / 127            // amplitude is read from incoming MIDI note
  // kpres aftouch 1, 5  ;AFTERTOUCH CONTROL OF BOW PRESSURE
  // kpres ctrl7 1, 1, 1, 5 ;MOD. WHEEL CONTROL OF BOW PRESSURE
  // kpres = gkpres
  // pitch bend information is read
  SemitoneBendRange:i = 2     // pitch bend range in semitones (will be defined further later) - suggestion - this could be controlled by an fltk counter
  imin:i = 0                  // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333 // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0               // PITCH BEND VARIABLE (IN oct FORMAT)
  freq:k = cpsoct(oct + bend)
  ifn:i = 1                   // waveform function table for the shape of the vibrato - should normally just be a sine wave or something similar
  kSwitch:k = changed(gminfreq, gjetrf, gendrf, gatt, gdek) // GENERATE A MOMENTARY '1' VALUE THROUGH VARIABLE kSwitch IF ANY OF ITS INPUT VARIABLE CHANGE
  if kSwitch=1 then           // if i-rate variable change trigger is '1'...
  reinit UPDATE               // begin a reinitialisation pass from label 'update'
  endif
  porttime:k = linseg:k(0, 0.001, 0.05)
  if i(gJetEnv) == 1 then     // air jet envelope
  // envelope
  jet:k = expsegr:k(i(gJlev1), i(gJtim1), i(gJlev2), i(gJtim2), i(gJSusLev), i(gJRelTim), i(gJRelLev))
  else
  jet = portk(gjet, porttime)
  endif
  if i(gNseEnv) == 1 then     // noise gain envelope
  // envelope
  ngain:k = linsegr:k(i(gNAttLev), i(gNAttTim), i(gNSusLev), i(gNRelTim), i(gNRelLev))
  ngain = limit:k(gngain + ngain, 0, 1)
  else
  ngain = portk(gngain, porttime)
  endif
  env:a = expsegr:a(1, i(gAAttTim), i(gASusLev) + 0.001, i(gdek) + i(gARelTim), 0.001) // amplitude envelope
  env = env - 0.001
UPDATE:
  // ; stereo / mono
  if i(gMonoStereo) == 1 then
  // AN AUDIO SIGNAL IS CREATED USING THE wgflute OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED TO I-RATE FROM K-RATE SLIDERS
  fluteL:a = wgflute(gamp, freq, jet, i(gatt), i(gdek), ngain, gvibf, gvibamp, gsine, i(gminfreq), i(gjetrf), i(gendrf))
  fluteR:a = wgflute(gamp, freq, jet, i(gatt), i(gdek), ngain, gvibf, gvibamp, gsine, i(gminfreq), i(gjetrf), i(gendrf))
  rireturn                    // return from a reinitialization pass to performance time passes
  fluteL = buthp(fluteL, gHPF)
  fluteL = butlp(fluteL, gLPF)
  fluteR = buthp(fluteR, gHPF)
  fluteR = butlp(fluteR, gLPF)
  fluteL = fluteL * env
  fluteR = fluteR * env
  outs fluteL * 2.4, fluteR * 2.4 // send audio outputs
  gsendL = gsendL + (fluteL * gRvbSend)
  gsendR = gsendR + (fluteR * gRvbSend)
  else
  // AN AUDIO SIGNAL IS CREATED USING THE wgflute OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED TO I-RATE FROM K-RATE SLIDERS
  flute:a = wgflute(gamp, freq, jet, i(gatt), i(gdek), ngain, gvibf, gvibamp, gsine, i(gminfreq), i(gjetrf), i(gendrf))
  rireturn                    // return from a reinitialization pass to performance time passes
  flute = buthp(flute, gHPF)
  flute = butlp(flute, gLPF)
  flute = flute * env
  outs flute * 2.4, flute * 2.4 // send audio outputs
  gsendL = gsendL + (flute * gRvbSend)
  gsendR = gsendR + (flute * gRvbSend)
  endif
endin

instr 2                       // fltk activated instrument
  if gOnOff=0 then            // if on/off switch is off and no MIDI notes are active...
  turnoff                     // ...turn this instrument off
  endif                       // end of conditional branching
  kSwitch:k = changed(gminfreq, gjetrf, gendrf, gatt, gdek) // GENERATE A MOMENTARY '1' VALUE THROUGH VARIABLE kSwitch IF ANY OF ITS INPUT VARIABLE CHANGE
  if kSwitch=1 then           // IF kSwitch=1 THEN...
  reinit UPDATE               // begin a reinitialisation pass from the given label
  endif                       // label
  porttime:k = linseg:k(0, 0.001, 0.05)
  freq:k = portk(gfreq, porttime)
  if i(gJetEnv) == 1 then     // air jet envelope
  // envelope
  jet:k = expsegr:k(i(gJlev1), i(gJtim1), i(gJlev2), i(gJtim2), i(gJSusLev), i(gJRelTim), i(gJRelLev))
  else
  jet = portk(gjet, porttime)
  endif
  if i(gNseEnv) == 1 then     // noise gain envelope
  // envelope
  ngain:k = linsegr:k(i(gNAttLev), i(gNAttTim), i(gNSusLev), i(gNRelTim), i(gNRelLev))
  ngain = limit:k(gngain + ngain, 0, 1)
  else
  ngain = portk(gngain, porttime)
  endif
  env:a = expsegr:a(1, i(gAAttTim), i(gASusLev) + 0.001, i(gdek) + i(gARelTim), 0.001) // amplitude envelope
  env = env - 0.001
UPDATE:
  // ; stereo / mono
  if i(gMonoStereo) == 1 then
  // AN AUDIO SIGNAL IS CREATED USING THE wgflute OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED TO I-RATE FROM K-RATE SLIDERS
  fluteL:a = wgflute(gamp, freq, jet, i(gatt), i(gdek), ngain, gvibf, gvibamp, gsine, i(gminfreq), i(gjetrf), i(gendrf))
  fluteR:a = wgflute(gamp, freq, jet, i(gatt), i(gdek), ngain, gvibf, gvibamp, gsine, i(gminfreq), i(gjetrf), i(gendrf))
  rireturn                    // return from a reinitialization pass to performance time passes
  fluteL = buthp(fluteL, gHPF)
  fluteL = butlp(fluteL, gLPF)
  fluteR = buthp(fluteR, gHPF)
  fluteR = butlp(fluteR, gLPF)
  fluteL = fluteL * env
  fluteR = fluteR * env
  outs fluteL * 2.4, fluteR * 2.4 // send audio outputs
  gsendL = gsendL + (fluteL * gRvbSend)
  gsendR = gsendR + (fluteR * gRvbSend)
  else
  // AN AUDIO SIGNAL IS CREATED USING THE wgflute OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED TO I-RATE FROM K-RATE SLIDERS
  flute:a = wgflute(gamp, freq, jet, i(gatt), i(gdek), ngain, gvibf, gvibamp, gsine, i(gminfreq), i(gjetrf), i(gendrf))
  rireturn                    // return from a reinitialization pass to performance time passes
  flute = buthp(flute, gHPF)
  flute = buthp(flute, gHPF)
  flute = flute * env
  outs flute * 2.4, flute * 2.4 // send audio outputs
  gsendL = gsendL + (flute * gRvbSend)
  gsendR = gsendR + (flute * gRvbSend)
  endif
endin

instr 999
  aL:a, aR:a reverbsc gsendL, gsendR, gRvbSize, 3000
  outs aL * 2.4, aR * 2.4
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 999 0 36
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
