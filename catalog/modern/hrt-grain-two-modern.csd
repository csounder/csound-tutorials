<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-grain-two-modern.csd: grain2 with Every Option
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)            // sine wave
gibuzz@global:i = ftgen(0, 0, 2048, 11, 30, 1, 0.8)  // buzz waveform

// grain envelope window function tables:
gwfn1@global:i = ftgen(0, 0, 512, 20, 2)             // hanning window
gwfn2@global:i = ftgen(0, 0, 512, 7, 0, 12, 1, 500, 0) // percussive - straight segments
gwfn3@global:i = ftgen(0, 0, 512, 5, 0.001, 12, 1, 500, 0.001) // percussive - exponential segments
gwfn4@global:i = ftgen(0, 0, 512, 7, 0, 6, 1, 500, 1, 6, 0) // gate - with anti-click ramp up and ramp down segments
gwfn5@global:i = ftgen(0, 0, 512, 7, 0, 500, 1, 12, 0) // reverse percussive - straight segments
gwfn6@global:i = ftgen(0, 0, 512, 5, 0.001, 500, 1, 12, 0.001) // reverse percussive - exponential segments

instr 10                                             // gui
  trig:k = metro(10)
  if (trig == 1) then
  // buttons
  options1:k init 0                                  // Interpolate grain window
  options2:k init 0                                  // NoInterp
  options3:k init 0                                  // FreqCont
  options4:k init 0                                  // SkipInit
  gMIDIToPch@global:k init 0                         // MIDItoPch
  gMIDIToDens@global:k init 0                        // MIDItoDens
  goptions@global:k = options1 + options2 + options3 + options4

  // sliders
  gamp@global:k init 0.25                            // Amplitude, 0 to 1
  gdur@global:k init 0.25                            // Grain duration ms, 0.001 to 1
  gratio@global:k init 1                             // Pitch ratio sound file input, 0.125 to 4
  gcps@global:k init 300                             // Pitch CPS waveform input, 1 to 5000
  gfmd@global:k init 0                               // Pitch offset, 0 to 0.3
  govrlp@global:k init 10                            // Number of overlaps, 1 to 200
  gfrpow@global:k init 2                             // Distribution of random pitch variation, -2 to 2
  gseedL@global:k init 0                             // Seed L, 0 to 2.14748e+09
  gseedR@global:k init 0                             // Seed R, 0 to 2.14748e+09
  gAtt@global:k init 0.05                            // Attack time, 0.05 to 10
  gRel@global:k init 0.05                            // Release time, 0.05 to 10
  // menus
  gwfn@global:k init 0                               // GrainEnvelope, 0 to 5: Hanning | Percussive (straight segments) | Percussive (exponential segments) | Gate (with anti click ramp up and ramp down) | Reverse Percussive (straight segments) | Reverse Percussive (exponential segments)
  gsfn@global:k init 0                               // Input, 0 to 2: Sound File | Sine | Buzz

  // audio file change / load in power of 2 tables
  Sfile_new:S = strcpy("")                           // init to empty string

  Sfile:S = "AndItsAll.wav"                          // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  file:k = strcmpk(Sfile_new, Sfile_old)

  gfile_new@global:k init 0
  if file != 0 then                                  // if a bang had been generated in the line above
  gfile_new = 1                                      // Flag to inform instr 1 that a new file is loaded
  reinit NEW_FILE                                    // reinitialize from label 'new_file'
  endif
NEW_FILE:
  // grain2 accept only power of 2 table size
  fnTemp:i = ftgentmp(0, 0, 0, 1, Sfile, 0, 0, 1)    // Temporary table to get the audio file size
  iftlen:i = ftlen(fnTemp)                           // file size
  gftlen2@global:i = pow:i(2, ceil(log(iftlen) / log(2))) // high nearest power of two table size

  // function tables numbers of the sound file that will be granulated
  chn:i = filenchnls(Sfile)
  if chn == 1 then
  gFileL@global:i = ftgentmp(0, 0, gftlen2, 1, Sfile, 0, 0, 1) // read mono audio file channel 1
  gFileR@global:i = gFileL
  else
  gFileL = ftgentmp(0, 0, gftlen2, 1, Sfile, 0, 0, 1) // read stereo audio file channel 1
  gFileR = ftgentmp(0, 0, gftlen2, 1, Sfile, 0, 0, 2) // read stereo audio file channel 2
  endif
  endif
endin

instr 1                                              // GRAIN2 instrument
  if p4 != 0 then                                    // MIDI
  oct:i = p4                                         // read oct value from MIDI input
  // pitch bend
  SemitoneBendRange:i = 12                           // pitch bend range in semitones
  imin:i = 0                                         // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333             // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k = pchbend:k(imin, imax)                     // PITCH BEND VARIABLE (IN oct FORMAT)
  cps:k = cpsoct(oct + bend)                         // set fundamental
  endif

  porttime:k = linseg:k(0, 0.001, 0.1)               // create a variable function that rapidly ramps up to a set value

  if p4 != 0 && gMIDIToPch=1 then                    // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  ratio:k = cps / cpsoct(8)                          // map to MIDI note value to pitch (convert to ratio: middle c is point of unison)
  else                                               // otherwise...
  ratio = portk(gratio, porttime)                    // use the gui slider value
  cps = portk(gcps, porttime)                        // use the gui slider value
  endif                                              // end of this conditional branch

  if p4 != 0 && gMIDIToDens=1 then                   // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  govrlp = cps                                       // map to MIDI note value to grain density
  endif                                              // end of this conditional branch

  if gfile_new=1 then                                // test if a new file is loaded by instr 10
  gfile_new = 0                                      // flag to zero for next file change
  reinit START                                       // reinitialize from label 'NEW_FILE1'
  endif

  kSwitch:k = changed(goptions, gwfn, gsfn, gfrpow, gseedL, gseedR, govrlp)

  if kSwitch=1 then                                  // if i-rate variable change trigger is '1'...
  reinit START                                       // begin a reinitialisation pass from label 'start'
  endif

START:
  sfnL:i = gFileL                                    // source sound/waveform function table
  sfnR:i = gFileR                                    // source sound/waveform function table

  if i(gsfn)=1 then
  sfnL = gsine
  sfnR = sfnL
  elseif i(gsfn)=2 then
  sfnL = gibuzz
  sfnR = sfnL
  endif

  if gsfn=0 then                                     // if input table for grains is a sound file...
  kpitch:k = (sr * ratio) / gftlen2
  else                                               // otherwise (waveform)...
  kpitch = cps
  endif

  wfn:i = gwfn1 + i(gwfn)

  SigL:a = grain2(kpitch, gfmd, gdur, i(govrlp), sfnL, wfn, i(gfrpow), i(gseedL), i(goptions))
  SigR:a = grain2(kpitch, gfmd, gdur, i(govrlp), sfnR, wfn, i(gfrpow), i(gseedR), i(goptions))

  rireturn                                           // return to performance time passes

  env:a = expsegr:a(0.0001, i(gAtt), 1, i(gRel), 0.0001) // cloud amplitude envelope
  outs SigL * gamp * env, SigR * gamp * env          // send audio to outputs
endin

instr 2                                              // init

endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 36  // GUI

i 2 0.1 0.01  // INIT
i 1 0   12
</CsScore>
</CsoundSynthesizer>
