<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-mono-basic-modern.csd: The Basic Monophonic Synth
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

maxalloc 2, 1

// fltk interface code

// label                        | width | height | x | y

// value display boxes     width | height | x |  y

// sliders                    min  |   max | exp | type |   disp     | width | height | x | y
gporttime@global:k init 0.01              // Portamento Time, 0 to 1

// set initial values   value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gcps@global:k init 0                      // initialise global variables
gsine@global:i = ftgen(0, 0, 4096, 10, 1)

instr 1                                   // note on/off and pitch regisering instrument. this instrument will be triggered by note played on the MIDI keyboard
  cps:i = cpsmidinn(p4)                   // read in MIDI pitch values
  gcps = cps                              // create a k-rate global variable version of MIDI pitch that will be used in instrument 2.
  gNoteOn@global:k init 1                 // a flag to indicate when a new note has been played. this flag is cleared (reset to zero) at the bottom of instr 2.
  event_i "i", 2, 0, -1                   // THE VERY FIRST MIDI NOTE PLAYED WILL TRIGGER AN INFINITELY HELD NOTE IN INSTR 2. THE maxalloc SETTING IN THE ORCHESTRA HEADER WILL PREVENT ANY FURTHER TRIGGERINGS.
endin

instr 2                                   // sound producing instrument
  // vibrato envelope characteristics
  vibamp:i = 0.05
  vibdelayTim:i = 0.3
  vibRiseTim:i = 1.2
  vibfreq:k init 6

  // amplitude envelope characteristics
  AmpAttTim:i = 0.01
  AmpRelTim:i = 1

  // resonant lowpass filter envelope characteristics (ADSR type)
  FiltAttTim:i = 0.01                     // filter envelope attack time
  FiltAttLev:i = 1                        // attack level for the filter envelope (range 0 - 1)
  FiltDecTim:i = 2                        // filter envelope decay time
  FiltRelTim:i = 1                        // filter envelope release time
  FiltSusLev:i = 0.7                      // sustain level for the filter envelope (range 0 - 1)
  FiltBase:i = 4                          // basic filter cutoff offset in oct format. envelope will be added to this value.
  FiltEnvRange:i = 10                     // range of the envelope's influence in oct format
  res:k init 0.9                          // filter resonance

  active1:k = active:k(1)                 // continually track the number of active instances of instrument 1. i.e. the number of MIDI notes held.

  // create portamento on pitch parameter
  porttime:k = linseg:k(0, 0.01, 1)       // portamento time rises quickly to a held value of '1'
  porttime = porttime * gporttime         // portamento time function scaled by value output by fltk slider
  cps:k = portk(gcps, porttime)           // apply portamento to pitch changes

  // sense when to re-trigger the vibrato envelope...
  if gNoteOn=1 then                       // if a new note has begun...
  reinit RestartVibEnv                    // RESTART THE VIBRATO ENVELOPE FROM LABEL 'RestartVibEnv'
  endif                                   // end of this conditional branch
  // create a vibrato function - this envelope will be triggered with each new new that is pressed whether legato or not
RestartVibEnv:                            // reinitialise from here if a new note has begun - this will restart the vibrato envelope
  vibenv:k = transeg:k(0, vibdelayTim, 0, 0, vibRiseTim, 2, vibamp) // SLIGHTLY CONCAVE BUILD-UP (shape=2)
  rireturn                                // return from reinitialisation pass
  vib:k = oscil:k(vibenv, vibfreq, gsine) // create vibrato function
  vib = vib + 1                           // shift vibrato function up the y-axis so that it oscillates about 1

  // CREATE A SAWTOOTH OSCILLATOR USING THE vco2 OPCODE
  sig:a = vco2(0.3, cps * vib)

  kAmpEnv:k init 0                        // initial envelope state
  FiltEnv:k init 0                        // initial envelope state
  if gNoteOn=1 && active1=1 then          // if a new legato phrase is begun (i.e. a new note has been pressed and no other previous notes are being held)...
  reinit RestartLegEnvs                   // restart the 'legato phrase' envelopes (in this case amplitude and filter)
  endif                                   // end of this conditional branch
RestartLegEnvs:                           // a label: begin a reinitialisation pass from here to restart the legato phrase envelopes

  if active1 > 0 then                     // if a new legato phrase is beginning...
  kAmpEnv = transeg:k(i(kAmpEnv), AmpAttTim, -2, 1) // move through amplitude attack (note on) envelope. it will hold the final value
  AmpSus:k = kAmpEnv                      // register of the final value of the attack-sustain envelope - used by the release stage of the envelope
  FiltEnv = transeg:k(i(FiltEnv), FiltAttTim, -2, FiltAttLev, FiltDecTim, -2, FiltSusLev) // move through filter attack (note on) envelope. it will hold the final value
  FiltSus:k = FiltEnv                     // register of the final value of the attack-sustain envelope - used by the release stage of the envelope
  elseif active1=0 then                   // or if a legato phrase has finished (no note are begin held)...
  kAmpEnv = transeg:k(1, AmpRelTim, -2, 0) // move through amplitude release envelope (final value will be held)
  kAmpEnv = kAmpEnv * AmpSus              // release envelope rescaled according to the final value of the attack sustain portion of the envelope before the note off was received
  FiltEnv = transeg:k(FiltSusLev, FiltRelTim, -2, 0) // move through filter release envelope (final value will be held)
  FiltEnv = FiltEnv * FiltSus             // release envelope rescaled according to the final value of the attack sustain portion of the envelope before the note off was received
  endif                                   // end of this conditional branch
  rireturn                                // return from reinitialisation pass

  aAmpEnv:a = interp(kAmpEnv)             // smoother a-rate amplitude envelope - may prove beneficial if there are fast changing envelope segments
  FiltEnvScl:k = cpsoct((FiltEnv * FiltEnvRange) + FiltBase) // filter envelope rescaled and converted from oct format to CPS

  // create a filtered version of the oscillator signal
  sig = moogladder(sig, FiltEnvScl, res)  // moog lowpass filter signal

  outall (sig * aAmpEnv) * 3.8            // send audio to output
  gNoteOn = 0                             // clear note on flag
endin
</CsInstruments>
<CsScore>
// I 2 0 3600 ;sound producing instrument is always on
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
