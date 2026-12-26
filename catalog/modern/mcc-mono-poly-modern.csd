<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-mono-poly-modern.csd: Mono or Poly
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

maxalloc 2, 1                            // ensure that only 1 instance of instr 2 can exist at a time

// fltk interface code

// borders    type | font | size | width | height | x | y

// text boxes      type | font | size | width | height | x |  y

// width | height | x  | y

// pitch

// filter

// amplitude

// knobs        min    |   max | exp|  type |  disp    | width | x | y
ggliss@global:k init 0.005               // Portamento time, 0 to 1
gamp@global:k init 0.2                   // Amplitude, 0 to 1
gtrmdep@global:k init 0                  // Tremolo amount, 0 to 1
gvibdep@global:k init 0.1                // Vibrato amount, 0 to 1
gmodfreq@global:k init 5                 // Modulation frequency, 0 to 20
gkpw@global:k init 0.5
gmul@global:k init 1                     // Buzz parameters: Multiplier, 0 to 2
// pitch
gPStrLev@global:k init 1                 // Pitch envelope: Start level, 0.125 to 2
gPAttTim@global:k init 0.00001           // Pitch envelope: Attack time, 0.001 to 1
gPAttLev@global:k init 1                 // Pitch envelope: Attack level, 0.125 to 2
gPDecTim@global:k init 0.00001           // Pitch envelope: Decay time, 0.001 to 1
gPRelTim@global:k init 0.00001           // Pitch envelope: Release time, 0.001 to 5
gPRelLev@global:k init 1                 // Pitch envelope: Release level, 0.125 to 2
// filter
gFAttTim@global:k init 0.001             // Filter envelope: Attack time, 0.001 to 8
gFAttLev@global:k init 1                 // Filter envelope: Attack level, 0 to 1
gFDecTim@global:k init 0.8               // Filter envelope: Decay time, 0.001 to 8
gFSusLev@global:k init 0.616             // Filter envelope: Sustain level, 0 to 1
gFRelTim@global:k init 0.1               // Filter envelope: Release time, 0.001 to 8
gFRelLev@global:k init 0                 // Filter envelope: Release level, 0 to 1
gFEnvAmt@global:k init 8                 // Filter envelope: Envelope amount, 0 to 10

gBaseFrq@global:k init 2                 // Filter: Base frequency, 4 to 14
gRes@global:k init 0.7                   // Filter: Resonance, 0 to 1
// amplitude
gAAttTim@global:k init 0.001             // Amplitude envelope: Attack time, 0.001 to 5
gAAttLev@global:k init 1                 // Amplitude envelope: Attack level, 0 to 1
gADecTim@global:k init 0.001             // Amplitude envelope: Decay time, 0.001 to 5
gASusLev@global:k init 1                 // Amplitude envelope: Sustain level, 0 to 1
gARelTim@global:k init 0.001             // Amplitude envelope: Release time, 0.001 to 5
// delay
gDlyAmt@global:k init 0.2                // Delay: Level, 0 to 1
gDlyTim@global:k init 0.9                // Delay: Time, 0.01 to 2
gDlyFB@global:k init 0.2                 // Delay: Feedback, 0 to 1
// reverb
gRvbAmt@global:k init 0.2                // Reverb: Level, 0 to 1
gRvbTim@global:k init 0.8                // Reverb: Time, 0.4 to 0.99
// chorus
gChoAmt@global:k init 0.5                // Chorus: Level, 0 to 1
gChoDep@global:k init 0.4                // Chorus: Depth, 0 to 1
gChoRte@global:k init 1                  // Chorus: Rate, 0.001 to 10

// flcounters          min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gBendRnge@global:k init 2                // Bend range, 0 to 24
gwave@global:k init 2                    // Waveform: 1-Saw 2-PW/Sq. 3-Tri/Saw/Ramp 4-Buzz, 1 to 4
gharm@global:k init 30                   // Buzz parameters: Number of harmonics, 1 to 100
gklh@global:k init 0                     // Buzz parameters: Lowest harmonic, 1 to 100

// general_text_settings   size | font |  align | red | green | blue

// button banks    type | numx | numy | width | height | x   | y  | opcode | ins | starttim | dur
gMonoPoly@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes     type | font | size | width | height | x |  y

// initialise valuators  value | handle

// FLsetVal_i 0,  ihleak
// FLsetVal_i .5,  ihnyx

// text boxes            type | font | size | width | height | x | y

gcps@global:k init 0                     // initialise global variables
gNumInstr1@global:k init 0               // initialise global variables
gvib@global:k init 0                     // initialise global variables
gSend@global:a init 0                    // initialise global variables
gRvbSndL@global:a init 0
gRvbSndR@global:a init 0

gsine@global:i = ftgen(0, 0, 4096, 10, 1) // sine wave (used by VCO and vibrato and tremolo function)
gcos@global:i = ftgen(0, 0, 65536, 9, 1, 1, 90) // cosine wave (used by gbuzz)
gChoShape@global:i = ftgen(0, 0, 131072, 19, 0.5, 1, 180, 1) // u-shape parabola

instr 99                                 // updating dual mode midi/fltk valuators
  // create a macro with variable to prevert code repetition

  kmetro:k = metro(30)                   // slow the rate of fltk updates - this is particularly necessary on the mac os in order thast fltk updates do not interfer with realtime performance
  if kmetro=1 then                       // if metro tick is received...
  // expand macro multiple times to synchronize each fltk widget to its corresponding MIDI controller (if changed)
  modfreq:k = ctrl7:k(1, 2, 0, 1)
  modfreq = scale(modfreq, 20, 0)
  trigmodfreq:k = changed(modfreq)
  BaseFrq:k = ctrl7:k(1, 3, 0, 1)
  BaseFrq = scale(BaseFrq, 14, 0)
  trigBaseFrq:k = changed(BaseFrq)
  Res:k = ctrl7:k(1, 4, 0, 1)
  Res = scale(Res, 1, 0)
  trigRes:k = changed(Res)
  kpw:k = ctrl7:k(1, 5, 0, 1)
  kpw = scale(kpw, 1, 0)
  trigpw:k = changed(kpw)
  DlyTim:k = ctrl7:k(1, 6, 0, 1)
  DlyTim = scale(DlyTim, 2, 0.01)
  trigDlyTim:k = changed(DlyTim)
  amp:k = ctrl7:k(1, 7, 0, 1)
  amp = scale(amp, 1, 0)
  trigamp:k = changed(amp)
  endif
endin

instr 1                                  // receives MIDI note input
  cps:i = cpsmidinn(p4)                  // read in MIDI pitch values
  if i(gMonoPoly)=0 then                 // if monophonic/polyphonic switch is on monophonic...
  gcps = cps                             // ...create a k-rate global variable version of MIDI pitch that will be used in instrument 2.
  gNoteOn@global:k init 1                // a flag to indicate when a new note has been played. this flag is cleared (reset to zero) at the bottom of instr 2.
  event_i "i", 2, 0, -1                  // THE VERY FIRST MIDI NOTE PLAYED WILL TRIGGER AN INFINITELY HELD NOTE IN INSTR 2. THE maxalloc SETTING IN THE ORCHESTRA HEADER WILL PREVENT ANY FURTHER TRIGGERINGS.
  else                                   // otherwise
  turnoff2 2, 0, 0                       // turn off instr 2 (the monophonic instrument)
  aL:a, aR:a subinstr 3, cps             // call instr 3 as a sub instrument for every note played
  outs aL * 2.4, aR * 2.4                // send the output of the sub instrument to the outputs
  endif                                  // end of conditional branch
  // pitch bend information is read
  bend:k init 0                          // pitch bend variable (in semitones)
  gbendmlt@global:k = semitone(bend * gBendRnge) // create a multiplier that when multiplied to the frequency of an oscillator will implement pitch bend
endin

instr 2                                  // the monophonic instrument
  active1:k = active:k(1)                // continually track the number of active instances of instrument 1. i.e. the number of MIDI notes held.

  // create portamento on pitch parameter
  porttime:k = linseg:k(0, 0.01, 1)      // portamento time rises quickly to a held value of '1'
  porttime = porttime * ggliss           // portamento time function scaled by value output by fltk slider
  cps:k = portk(gcps, porttime)          // apply portamento to pitch changes

  kpw:k = portk(gkpw, porttime * 0.05)   // PORTAMENTO IS APPLIED TO gkpw VARIABLE

  modwhl:k init 0                        // controller 1, 0 to 1
  kmod:k = oscil:k(1, gmodfreq, gsine)   // create general modulation function
  gvib = (kmod * modwhl * gvibdep) + 1   // create vibrato (pitch modulation) from general modulation function
  gtrm@global:k = 1 - (kmod * 0.5 * gtrmdep * modwhl) - (gtrmdep * 0.5 * modwhl) // create tremolo (amplitude modulation) from general modulation function

  AmpEnv:k init 0                        // initialise amplitude envelope state
  FEnv:k init 0                          // initialise filter envelope state

  if gNoteOn=1 && active1=1 then         // if a new legato phrase is begun (i.e. a new note has been pressed and no other previous notes are being held)...
  reinit RestartLegEnvs                  // restart the 'legato phrase' envelopes (in this case amplitude and filter)
  endif                                  // end of this conditional branch
RestartLegEnvs:                          // a label: begin a reinitialisation pass from here to restart the legato phrase envelopes

  if active1 > 0 then                    // if a new legato phrase is beginning...
  AmpEnv = linseg:k(i(AmpEnv), i(gAAttTim), i(gAAttLev), i(gADecTim), i(gASusLev)) // move through amplitude attack (note on) envelope. it will hold the final value
  AmpSus:k = AmpEnv                      // register of the final value of the attack-sustain envelope - used by the release stage of the envelope
  PEnv:k = linseg:k(i(gPStrLev), i(gPAttTim), i(gPAttLev), i(gPDecTim), 1) // move through pitch attack (note on) envelope. it will hold the final value
  PSus:k = PEnv                          // register of the final value of the attack-sustain envelope - used by the release stage of the envelope
  FEnv = transeg:k(i(FEnv), i(gFAttTim), -2, i(gFAttLev), i(gFDecTim), -2, i(gFSusLev)) // move through filter attack (note on) envelope. it will hold the final value
  FSus:k = FEnv                          // register of the final value of the attack-sustain envelope - used by the release stage of the envelope
  elseif active1=0 then                  // or if a legato phrase has finished (no note are begin held)...
  AmpEnv = linseg:k(1, i(gARelTim), 0)   // move through amplitude release envelope (final value will be held)
  AmpEnv = AmpEnv * AmpSus               // release envelope rescaled according to the final value of the attack sustain portion of the envelope before the note off was received
  PEnv = linseg:k(1, i(gPRelTim), i(gPRelLev)) // move through pitch release envelope (final value will be held)
  PEnv = PEnv * PSus                     // release envelope rescaled according to the final value of the attack sustain portion of the envelope before the note off was received
  FEnv = transeg:k(1, i(gFRelTim), -2, i(gFRelLev)) // move through filter release envelope (final value will be held)
  FEnv = FEnv * FSus                     // release envelope rescaled according to the final value of the attack sustain portion of the envelope before the note off was received
  endif                                  // end of this conditional branch
  rireturn                               // return from reinitialisation pass

  AEnv:a = interp(AmpEnv)                // smoother a-rate amplitude envelope - may prove beneficial if there are fast changing envelope segments

  if gwave=4 then
  // output opcode amplitude    |         frequency         | no.of_harmonics | lowest_harmonic | power | function_table
  sig:a = gbuzz(gamp * gtrm, cps * gvib * PEnv * gbendmlt, gharm, gklh, gmul, gcos)
  else
  trig:k = changed(gwave)
  if trig=1 then
  reinit UPDATE
  endif
UPDATE:
  sig = vco2(gamp * gtrm, cps * gvib * PEnv * gbendmlt, (i(gwave) - 1) * 2, kpw)
  rireturn
  endif

  // chorus
  aMod:a = oscili:a(gChoDep, gChoRte, gChoShape)
  aMod = ((aMod * 0.5) + (0.5 * gChoDep))
  aMod = (aMod * 0.01) + 0.0001
  Cho:a = vdelay(sig, aMod * 1000, 0.0101 * 1000)
  sig = sig + (Cho * gChoAmt)

  BaseFrq:k = portk(gBaseFrq, porttime)  // APPLY PORTAMNETO SMOOTHING TO gkBaseFrq (CUTOFF FREQUENCY) VARIABLE
  CFoct:k = (FEnv * gFEnvAmt) + BaseFrq  // final filter cutoff value (in CPS) incorporating the filter envelope and the filter base level
  CFoct = limit:k(CFoct, 4, 14)          // limit filter cutoff range - this prevents the possibility of an exploding filter given cutoff frequencies beyond the nyquist frequency
  CFcps:k = cpsoct(CFoct)                // convert cutoff value from an oct format value into a CPS value
  Filt:a = moogladder(sig, CFcps, gRes)  // apply filter (moogladder - cpu intensive - more limited polyphony)

  Filt = Filt * AEnv                     // apply amplitude envelope

  // send filtered signal to output
  outs Filt * 2.4, Filt * 2.4
  gSend = gSend + (Filt * gDlyAmt)       // create an effects send audio signal which is sent to the delay effect instrument
  gRvbSndL = gRvbSndL + (Filt * gRvbAmt)
  gRvbSndR = gRvbSndR + (Filt * gRvbAmt)
  gNoteOn = 0                            // clear note-on flag
endin

instr 3                                  // the polyphonic instrument
  // create portamento on pitch parameter
  porttime:k = linseg:k(0, 0.01, 1)      // portamento time rises quickly to a held value of '1'
  porttime = porttime * ggliss           // portamento time function scaled by value output by fltk slider
  kpw:k = portk(gkpw, porttime * 0.05)   // PORTAMENTO IS APPLIED TO gkpw VARIABLE

  modwhl:k init 0                        // controller 1, 0 to 1
  kmod:k = oscil:k(1, gmodfreq, gsine)   // create general modulation function
  gvib = (kmod * modwhl * gvibdep) + 1   // create vibrato (pitch modulation) from general modulation function
  gtrm = 1 - (kmod * 0.5 * gtrmdep * modwhl) - (gtrmdep * 0.5 * modwhl) // create tremolo (amplitude modulation) from general modulation function

  AmpEnv:k = linsegr:k(0, i(gAAttTim), i(gAAttLev), i(gADecTim), i(gASusLev), i(gARelTim), 0) // create amplitude envelope
  PEnv:k = linsegr:k(i(gPStrLev), i(gPAttTim), i(gPAttLev), i(gPDecTim), 1, i(gPRelTim), i(gPRelLev)) // create pitch envelope
  // kFEnv transegr 0,i(gkFAttTim),0,i(gkFAttLev),i(gkFDecTim),0,i(gkFSusLev),i(gkFRelTim),0,i(gkFRelLev) ;CREATE FILTER ENVELOPE (transegr DOESN'T SEEM TO WORK PROPERLY HERE SO i HAVE REPLACED WITH linsegr IN THE NEXT LINE)
  FEnv:k = linsegr:k(0, i(gFAttTim), i(gFAttLev), i(gFDecTim), i(gFSusLev), i(gFRelTim), i(gFRelLev)) // create filter envelope

  AEnv:a = interp(AmpEnv)                // smoother a-rate amplitude envelope - may prove beneficial if there are fast changing envelope segments

  if gwave=4 then                        // if wave type 4 has been chosen...
  // output opcode amplitude    |         frequency         | no.of_harmonics | lowest_harmonic | power | function_table
  sig:a = gbuzz(gamp * gtrm, p4 * gvib * PEnv * gbendmlt, gharm, gklh, gmul, gcos) // buzz waveform
  else                                   // otherwise...
  trig:k = changed(gwave)                // if waveform selector has been changed generate a trigger...
  if trig=1 then                         // if a trigger has been generated (i.e. waveform selector has been changed)...
  reinit UPDATE                          // begin a reinitialisation pass from label 'update'
  endif                                  // end of this conditional branch
UPDATE:                                  // label called 'update'. reinialisation pass begins from here.
  sig = vco2(gamp * gtrm, p4 * gvib * PEnv * gbendmlt, (i(gwave) - 1) * 2, kpw) // VCO2 waveform
  rireturn                               // return from reinitialisation pass
  endif                                  // end of conditional branch

  // chorus
  aMod:a = oscili:a(gChoDep, gChoRte, gChoShape)
  aMod = ((aMod * 0.5) + (0.5 * gChoDep))
  aMod = (aMod * 0.01) + 0.0001
  Cho:a = vdelay(sig, aMod * 1000, 0.0101 * 1000)
  sig = sig + (Cho * gChoAmt)

  BaseFrq:k = portk(gBaseFrq, porttime)  // APPLY PORTAMNETO SMOOTHING TO gkBaseFrq (CUTOFF FREQUENCY) VARIABLE
  CFoct:k = (FEnv * gFEnvAmt) + BaseFrq  // final filter cutoff value (in CPS) incorporating the filter envelope and the filter base level
  CFoct = limit:k(CFoct, 4, 14)          // limit filter cutoff range - this prevents the possibility of an exploding filter given cutoff frequencies beyond the nyquist frequency
  CFcps:k = cpsoct(CFoct)                // convert cutoff value from an oct format value into a CPS value
  Filt:a = moogladder(sig, CFcps, gRes)  // apply filter (moogladder - cpu intensive - more limited polyphony)
  // aFilt  moogvcf2  asig, kCFcps, gkRes   ;APPLY FILTER (MOOCVCF2 - LESS CPU INTENSIVE - BETTER FOR POLYPHONY)

  Filt = Filt * AEnv                     // apply amplitude envelope

  // send filtered signal to output
  outs Filt * 2.4, Filt * 2.4
  gSend = gSend + (Filt * gDlyAmt)       // create an effects send audio signal which is sent to the delay effect instrument
  gRvbSndL = gRvbSndL + (Filt * gRvbAmt)
  gRvbSndR = gRvbSndR + (Filt * gRvbAmt)
endin

instr 4                                  // ping pong delay
  maxdelay:i = 2                         // maximum delay time
  kDlyTim:k = port(gDlyTim, 0.1)         // smooth delay time changes
  aDlyTim:a = interp(kDlyTim)            // interpolate to create a-rate version

  // left channel offsetting delay (no feedback!)
  Buffer:a delayr maxdelay * 0.5         // establish delay buffer
  LeftOffset:a = deltap3(aDlyTim * 0.5)  // tap buffer
  delayw gSend                           // write audio into buffer

  // left channel delay with feedback
  Buffer delayr maxdelay                 // establish delay buffer
  DlySigL:a = deltap3(aDlyTim)           // tap buffer
  delayw LeftOffset + (DlySigL * gDlyFB) // write audio into buffer (add in feedback signal)

  // right channel delay with feedback
  Buffer delayr maxdelay                 // establish delay buffer
  DlySigR:a = deltap3(aDlyTim)           // tap buffer
  delayw gSend + (DlySigR * gDlyFB)      // write audio into buffer (add in feedback signal)

  outs (DlySigL + LeftOffset) * 2.4, DlySigR * 2.4 // send delay output signals to the speakers
  gSend = 0                              // reset effects send global audio variable to prevent stuck values when instr 1 stops playing
  gRvbSndL = gRvbSndL + ((DlySigL + LeftOffset) * gRvbAmt)
  gRvbSndR = gRvbSndR + (DlySigR * gRvbAmt)
endin

instr 5
  aL:a, aR:a reverbsc gRvbSndL, gRvbSndR, gRvbTim, 10000
  outs aL * 2.4, aR * 2.4
  clear gRvbSndL, gRvbSndR
endin
</CsInstruments>
<CsScore>
i 4  0 14  // INSTRUMENT 4 PLAYS FOR 1 HOUR (PING-PONG DELAY)
i 5  0 14  // INSTRUMENT 5 PLAYS FOR 1 HOUR (REVERB)
i 99 0 14  // INSTRUMENT 99 PLAYS FOR 1 HOUR (UPDATES FLTK-MIDI SYNC)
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
