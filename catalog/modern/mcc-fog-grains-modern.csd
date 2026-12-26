<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fog-grains-modern.csd: FOG: Grains from a Recording
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label | width | height | x | y
// borders    type | font | size | width | height | x | y

// text boxes                   type | font | size | width | height | x | y

// counters       min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gtransmode@global:k init 0              // Transposition mode, 0 to 1
// switches                             on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                  // On/Off(MIDI)
gMIDIToTrans@global:k init 0            // MIDI to Transposition
gMIDIToDens@global:k init 0             // MIDI to Density
gTransToUnison@global:k init 0          // To unison

// general_text_settings   size | font |  align | red | green | blue
// button banks         type | numx | numy | width | height | x | y | opcode
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue
// text boxes      type | font | size | width | height | x  |  y

// number display boxes  width | height | x | y

// sliders                min | max | exp | type |     disp   | width | height | x   | y
goct@global:k init 0                    // Octaviation index, 0 to 4
gtrans@global:k init 1                  // Transposition factor, -2 to 2
gTransRnd@global:k init 0               // Transposition random, 0 to 1
gdur@global:k init 0.1                  // Grain duration, .01 to 2
gris@global:k init 0.01                 // Grain rise time, .001 to .2
gdec@global:k init 0.01                 // Grain decay time, .001 to .2
gband@global:k init 10                  // Bandwidth (Grain Exponential Decay), 0 to 100
gamp@global:k init 0.2                  // Amplitude, 0 to 1
gporttime@global:k init 0.1             // Portamento amount, 0 to 1
gPtrRnd@global:k init 0                 // Pointer randomness, 0 to 1
gDensRnd@global:k init 0                // Density randomness, 0 to 3
gBwRnd@global:k init 0                  // Bandwidth randomness, 0 to 3
gAtt@global:k init 0.05                 // Attack time, 0.05 to 10
gRel@global:k init 0.05                 // Release, 0.05 to 10
// number display boxes   width | height | x | y

// xy panels        minx | maxx | miny | maxy | expx | expy | dispx | dispy | width | height | x | y
gptr@global:k init 0.3
gdens@global:k init 20

// initialisation of sliders

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// record output panel
// buttons                         label       | on | off | type | width | height | x | y | opcode | ins | starttim | dur
gfileopen@global:k init 0               // File open
grecord@global:k init 0                 // Record

// end of fltk interface code
// the sound files used in the granulation
// num | init_time | size | gen_routine | file_path          | in_skip | format | channel
gfile1L@global:i = ftgen(0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1)
gfile2L@global:i = ftgen(0, 0, 524288, 1, "loop.wav", 0, 4, 1)
gfile3L@global:i = ftgen(0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1)
gfile1R@global:i = ftgen(0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1) // mono file so use left channel again
gfile2R@global:i = ftgen(0, 0, 524288, 1, "loop.wav", 0, 4, 1) // mono file so use left channel again
gfile3R@global:i = ftgen(0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 2) // stereo file so use right channel
// curve used to form attack and decay portions of each grain
// num | init_time | size | gen_routine |  PARTIAL_NUMBER_1 | STRENGTH_1 | PHASE_1 | DC_OFFSET_1
gattdec@global:i = ftgen(0, 0, 524288, 19, 0.5, 0.5, 270, 0.5) // i.e. a rising sigmoid
instr 1
  porttime:k = linseg:k(0, 0.001, 1)    // create a variable function that rapidly ramps up to a set value
  porttime = porttime * gporttime       // FLTK SLIDER FOR PORTAMENTO TIME MULTIPLIED TO kporttime FUNCTION
  MIDIActiveValue:i = 1                 // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)         // if fltk activated
  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220) // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  if gOnOff=0 && MIDIflag=0 then        // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                               // turnoff this instrument immediately
  endif
  if MIDIflag=1 && gMIDIToTrans=1 then  // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  trans:k = cps / cpsoct(8)             // map to MIDI note value to pitch (convert to ratio: middle c is point of unison)
  else                                  // otherwise...
  trans = portk(gtrans, porttime)       // use the fltk slider value
  endif                                 // end of this conditional branch
  if MIDIflag=1 && gMIDIToDens=1 then   // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  dens:k = cps                          // map to MIDI note value to grain density
  else                                  // otherwise...
  dens = portk(gdens, porttime)         // portamento is applied to smooth value changes via the fltk sliders
  endif                                 // end of this conditional branch
  DensRnd:k = random:k(0, gDensRnd)     // density randomness function
  dens = dens * (1 + DensRnd)           // apply randomness
  TransRnd:k = random:k(-gTransRnd, gTransRnd)
  trans = trans * (cpsoct(8 + TransRnd) / cpsoct(8))
  kSwitch:k = changed(gtransmode, ginput) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                     // if i-rate variable change trigger is '1'...
  reinit START                          // begin a reinitialisation pass from label 'start'
  endif
START:
  fnSoundFileL:i = gfile1L + i(ginput)  // function table number of the sound file that will be granulated
  fnSoundFileR:i = gfile1R + i(ginput)  // function table number of the sound file that will be granulated
  fnRiseDecayShape:i = gattdec          // function table that defines the shape of the attack and decay of each grain
  PtrRnd:k = random:k(-gPtrRnd, gPtrRnd) // determine pointer random factor
  kptr:k = gptr + PtrRnd                // add pointer random factor
  kptr = wrap:k(kptr, 0, 1)             // wrap around out of range pointer values
  kptr = kptr * (nsamp(fnSoundFileL) / ftlen(fnSoundFileL)) // kptr value is rescaled to account for unused samples
  // in the function table
  BwRnd:k = random:k(0, gBwRnd)         // determine bandwidth eandom factor
  band:k = gband * (1 + BwRnd)          // bandwidth random factor is applied
  NumOverLaps:i = 2000                  // maximum number of overlaps (overestimatation is a good idea here to prevent crashes)
  totdur:i = 3600                       // just put a large number here for real time - for non-real time give it p3
  kptr = portk(kptr, porttime)          // portamento is applied to smooth value changes via the fltk sliders
  aptr:a = interp(kptr)                 // A NEW A-RATE VARIABLE (aptr) IS CREATED BASE ON kptr
  // optional->
  aL:a = fog(gamp, dens, trans, aptr, goct, band, gris, gdur, gdec, NumOverLaps, fnSoundFileL, fnRiseDecayShape, totdur, 0, i(gtransmode), 1)
  aR:a = fog(gamp, dens, trans, aptr, goct, band, gris, gdur, gdec, NumOverLaps, fnSoundFileR, fnRiseDecayShape, totdur, 0, i(gtransmode), 1)
  env:a = expsegr:a(0.0001, i(gAtt), 1, i(gRel), 0.0001) // cloud amplitude envelope
  rireturn                              // return to performance time passes
  outs (aL * env) * 7.1, (aR * env) * 7.1
endin

instr 2                                 // sets transposition slider to unison
endin

instr 99                                // recording instrument
  if grecord=1 then                     // IF 'Record' switch is on...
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
