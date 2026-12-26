<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-syncloop-stream-modern.csd: syncloop
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label       | width | height | x | y
// borders    type | font | size | width | height | x | y

// text boxes                 type | font | size | width | height | x | y
// switches                            on | off | type | width | height | x | y | opcode
gMIDItoDensity@global:k init 0                            // Density
gMIDItoPitch@global:k init 1                              // Pitch: On

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                                    // On/Off(MIDI)
gfreeze@global:k init 1                                   // Freeze

// value display boxes   label | width | height | x |  y

// sliders                    min |   max  | exp | type |  disp    | width | height | x | y
gamp@global:k init 0.5                                    // Amplitude, 0 to 1
gfreq@global:k init 40                                    // Density grain per sec., 1 to 200
gpitch@global:k init 1                                    // Pitch: Pitch, -2 to 2
gprate@global:k init 0.5                                  // Progress rate, -2 to 2
ggrsize@global:k init 0.05                                // Grain: Size, .001 to 1
glstart@global:k init 0                                   // Loop start, 0 to 1
glend@global:k init 1                                     // Loop end, 0 to 1
gfreqOS@global:k init 0                                   // Grain: Density offset, 0 to 1
gsizeOS@global:k init 0                                   // Grain: Size random offset, 0 to 1
gnoloop@global:k init 0                                   // Loop Start & End, 0 to 1
gAtt@global:k init 0.05                                   // Attack time, 0.05 to 10
gRel@global:k init 0.05                                   // Release, 0.05 to 10
// counters     min | max | STEP1 | STEP2 | type | width | height | x |  y  | opcode p1 p2  p3
gwfn@global:k init 1                                      // Grain: Envelope, 1 to 6
gsfn@global:k init 3                                      // Source sound, 1 to 3
// text boxes                       type | font | size | width | height | x | y

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// record output panel
// buttons                         label       | on | off | type | width | height | x | y | opcode | ins | starttim | dur
gfileopen@global:k init 0                                 // File open
grecord@global:k init 0                                   // Record

// end of fltk interface code
// the sound file used in the granulation
// num | init_time |  size   | gen_routine | file_path            | in_skip | format | channel
gsfn1L@global:i = ftgen(0, 0, 0, 1, "AndItsAll.wav", 0, 4, 1) // syncloop accepts deferred size (size=0) function tables
gsfn2L@global:i = ftgen(0, 0, 0, 1, "808loop.wav", 0, 4, 1)
gsfn3L@global:i = ftgen(0, 0, 0, 1, "ClassicalGuitar.wav", 0, 4, 1)
gsfn1R@global:i = ftgen(0, 0, 0, 1, "AndItsAll.wav", 0, 4, 1) // mono file so use left channel again
gsfn2R@global:i = ftgen(0, 0, 0, 1, "808loop.wav", 0, 4, 1) // mono file so use left channel again
gsfn3R@global:i = ftgen(0, 0, 0, 1, "ClassicalGuitar.wav", 0, 4, 2) // stereo file so use right channel
// windowing functions used to dynamically shape the grains
// num | init_time | size | gen_routine | partial_num | strength | phase
// grain envelope window function tables:
gwfn1@global:i = ftgen(0, 0, 131072, 9, 0.5, 1, 0)        // half sine
gwfn2@global:i = ftgen(0, 0, 131072, 7, 0, 3072, 1, 128000, 0) // percussive - straight segments
gwfn3@global:i = ftgen(0, 0, 131072, 5, 0.001, 3072, 1, 128000, 0.001) // percussive - exponential segments
gwfn4@global:i = ftgen(0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0) // gate - with de-clicking ramp up and ramp down segments
gwfn5@global:i = ftgen(0, 0, 131072, 7, 0, 128000, 1, 3072, 0) // reverse percussive - straight segments
gwfn6@global:i = ftgen(0, 0, 131072, 5, 0.001, 128000, 1, 3072, 0.001) // reverse percussive - exponential segments
instr 1
  iporttime:i = 0.1
  kporttime:k = linseg:k(0, 0.01, iporttime, 1, iporttime)
  MIDIActiveValue:i = 1                                   // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)                           // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220)                  // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  if gOnOff=0 && MIDIflag=0 then                          // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                                                 // turnoff this instrument immediately
  endif
  if MIDIflag=1 && gMIDItoDensity=1 then                  // if this is a MIDI activated note and MIDI-to-density switch is on...
  freq:k = cps                                            // map to MIDI note value to density
  else                                                    // otherwise...
  freq = portk(gfreq, kporttime)                          // use the fltk slider value
  endif                                                   // end of this conditional branch
  if MIDIflag=1 && gMIDItoPitch=1 then                    // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  kpitch:k = cps / cpsoct(8)                              // map to MIDI note value to pitch (convert to ratio: middle c is point of unison)
  else                                                    // otherwise...
  kpitch = portk(gpitch, kporttime)                       // use the fltk slider value
  endif                                                   // end of this conditional branch
  kSwitch:k = changed(gsfn, gwfn)                         // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                       // if i-rate variable is changed...
  reinit UPDATE                                           // BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
  endif                                                   // end of conditional branching
UPDATE:                                                   // label
  trigloop:k = changed(gnoloop)                           // IF FLTK SLIDER 'Loop Start & End' IS MOVED GENERATE A MOMENTARY '1'

  sfnL:i = gsfn1L + i(gsfn) - 1                           // function table number for source sound file is derived
  sfnR:i = gsfn1R + i(gsfn) - 1                           // function table number for source sound file is derived
  wfn:i = gwfn1 + i(gwfn) - 1                             // function table number for windowing function is derived
  len:i = nsamp(sfnL) / sr                                // length of the source sound file
  olaps:i = 1000                                          // number of allowed overlaps - best just to give this a large constant value
  freqOS:k = rand:k(gfreqOS)                              // kfreqOS IS A K-RATE RANDOM NUMBER WITHIN THE RANGE -gkfreqOS TO gkfreqOS
  freqOS = freqOS * gfreq                                 // kfreqOS IS REDEFINED RELATIVE TO THE CURRENT VALUE OF gkfreq
  grsizeOS:k = gauss:k(gsizeOS)                           // kgrsizeOS IS A K-RATE GAUSSIAN RANDOM NUMBER WITHIN THE RANGE -gksizeOS TO gksizeOS
  grsizeOS = grsizeOS * ggrsize                           // kgrsizeOS IS REDEFINED RELATIVE TO THE CURRENT VALUE OF gkgrsize
  sigL:a = syncloop(gamp, freq + freqOS, kpitch, ggrsize + grsizeOS, gprate * gfreeze, glstart * len, glend * len, sfnL, wfn, olaps) // left channel granular synthesis
  sigR:a = syncloop(gamp, freq + freqOS, kpitch, ggrsize + grsizeOS, gprate * gfreeze, glstart * len, glend * len, sfnR, wfn, olaps) // right channel granular synthesis
  env:a = expsegr:a(0.0001, i(gAtt), 1, i(gRel), 0.0001)  // cloud amplitude envelope
  outs sigL * env, sigR * env                             // send audio to outputs
  rireturn                                                // denotes the end of a reinitialisation pass
endin

instr 99                                                  // recording instrument
  if grecord=1 then                                       // IF 'Record' switch is on...
  aL:a, aR:a monitor
  // OPCODE FILENAME               | FORMAT | OUT1  | OUT2 etc...
  endif
endin
</CsInstruments>
<CsScore>
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
