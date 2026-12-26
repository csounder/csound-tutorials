<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-grain3-all-modern.csd: grain3 with Every Option
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label | width | height | x | y
// borders    type | font | size | width | height | x | y

// switches                              on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                                  // On/Off(MIDI)
gSyncCPS@global:k init 0                                // Sync Start Phase to CPS
gIntegerLoc@global:k init 0                             // Start All Grains at Integer Location
gLessZero@global:k init 0                               // Ignore Grains Starting at Phase<0
gInterp@global:k init 8                                 // Interpolate Window
gNoInterp@global:k init 0                               // No interpolate waveform
gFreqCont@global:k init 0                               // Continual Freq. Modification
gSkipInit@global:k init 0                               // Skip Initialisation
gMIDIToPch@global:k init 0                              // MIDI to Pitch
gMIDIToDens@global:k init 0                             // MIDI to Density
gfreeze@global:k init 0                                 // Freeze

// number display boxes  width | height | x | y

// sliders          min     |    max    | exp | type |   disp   | width | height | x   | y
gamp@global:k init 0.25                                 // Amplitude, 0 to 1
gdur@global:k init 0.25                                 // Grain: Duration ms., .001 to 1
gpch@global:k init 1                                    // Pitch: Pitch, -4 to 2
gfmd@global:k init 0                                    // Pitch: Offset, 0 to 2
gdens@global:k init 100                                 // Density, 1 to 500
gphs@global:k init 0.45
gspd@global:k init 1                                    // Speed, -2 to 2
gpmd@global:k init 0.0055                               // Grain: Phase random offset, 0 to 1
gfrpow@global:k init 0.000001                           // Distribution of Random Frequency Variation, -2 to 2
gprpow@global:k init 0                                  // Distribution of Random Phase Variation, -2 to 2
gseedL@global:k init 0                                  // , 0 to 2147483646
gseedR@global:k init 0                                  // Seed value L/R, 0 to 2147483646
gDensRnd@global:k init 0                                // Density randomize amount, 0 to 10
gAtt@global:k init 0.05                                 // Attack time, 0.05 to 10
gRel@global:k init 0.05                                 // Release, 0.05 to 10
// FLsetAlign ialign, ihandle

// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gmaxolap@global:k init 600                              // Maximum overlaps, 1 to 1000
gwfn@global:k init 1                                    // Grain: Envelope, 1 to 6
gsfn@global:k init 1                                    // Sound file input, 1 to 3
// gkPhsMode, ihPhsMode FLcount  "Grain Phase Mode 0=Manual 1=Speed_Control",  1,      3,    1,     100,     2,    150,     25,    50,300,   -1
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gPhsMode@global:k init 0
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue
// text boxes      type | font | size | width | height | x | y

// text boxes                                              type | font | size | width | height | x | y

// initial values of sliders
// opcode  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// record output panel
// buttons                         label       | on | off | type | width | height | x | y | opcode | ins | starttim | dur
gfileopen@global:k init 0                               // File open
grecord@global:k init 0                                 // Record

// end of fltk interface code
// the sound files used in the granulation
// num | init_time | size | gen_routine | file_path          | in_skip | format | channel
gfile1L@global:i = ftgen(0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1)
gfile2L@global:i = ftgen(0, 0, 524288, 1, "loop.wav", 0, 4, 1)
gfile3L@global:i = ftgen(0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1)
gfile1R@global:i = ftgen(0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1) // mono file so use left channel again
gfile2R@global:i = ftgen(0, 0, 524288, 1, "loop.wav", 0, 4, 1) // mono file so use left channel again
gfile3R@global:i = ftgen(0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 2) // stereo file so use right channel
// grain envelope window function tables:
gwfn1@global:i = ftgen(0, 0, 512, 20, 2)                // hanning window
gwfn2@global:i = ftgen(0, 0, 512, 7, 0, 12, 1, 500, 0)  // percussive - straight segments
gwfn3@global:i = ftgen(0, 0, 512, 5, 0.001, 12, 1, 500, 0.001) // percussive - exponential segments
gwfn4@global:i = ftgen(0, 0, 512, 7, 0, 6, 1, 500, 1, 6, 0) // gate - with anti-click ramp up and ramp down segments
gwfn5@global:i = ftgen(0, 0, 512, 7, 0, 500, 1, 12, 0)  // reverse percussive - straight segments
gwfn6@global:i = ftgen(0, 0, 512, 5, 0.001, 500, 1, 12, 0.001) // reverse percussive - exponential segments

opcode Grain3b(pch:k, kphs:k, fmd:k, pmd:k, dur:k, dens:k, maxovr:i, sfn:i, wfn:i, frpow:k, prpow:k, iseed:i, imode:i, PhsMode:i, DensRnd:k):a
  pch = (PhsMode == 1 ? pch - kphs : pch)               // if 'speed control' grain phase mode is selected compensate pitch to correct for unwanted transpositions
  kpitch:k = (sr * (pch)) / ftlen(sfn)                  // MATHEMATICALLY REINTERPRET USER INPUTTED PITCH RATIO VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE - ftlen(x) FUNCTION RETURNS THE LENGTH OF A FUNCTION TABLE (no. x), REFER TO MANUAL FOR MORE INFO.
  fmd = (sr * (fmd * pch)) / ftlen(sfn)
  // IF 'SPEED CONTROL' GRAIN PHASE MODE HAS BEEN CHOSEN CREATE A MOVING PHASE ACCORDING TO SPEED RATIO (gkspd)
  if PhsMode == 1 then
  kphs = phasor:k(kphs / (nsamp(sfn) / sr))
  endif
  kphs = kphs * (nsamp(sfn) / ftlen(sfn))               // MATHEMATICALLY REINTERPRET USER INPUTTED PHASE VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE
  DensRnd = exprand:k(DensRnd)                          // create a random offset factor that will be applied to for density
  dens = dens * (1 + DensRnd)                           // density value is offset by random factor
  sig:a = grain3(kpitch, kphs, fmd, pmd, dur, dens, maxovr, sfn, wfn, frpow, prpow, iseed, imode)
  xout sig
endop
instr 1
  porttime:k = linseg:k(0, 0.001, 0.1)                  // create a variable function that rapidly ramps up to a set value
  MIDIActiveValue:i = 1                                 // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)                         // if fltk activated
  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220)                // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  if gOnOff=0 && MIDIflag=0 then                        // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                                               // turnoff this instrument immediately
  endif                                                 // end of this conditional branch
  if MIDIflag=1 && gMIDIToPch=1 then                    // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  pch:k = cps / cpsoct(8)                               // map to MIDI note value to pitch (convert to ratio: middle c is point of unison)
  else                                                  // otherwise...
  pch = portk(gpch, porttime)                           // use the fltk slider value
  endif                                                 // end of this conditional branch
  if MIDIflag=1 && gMIDIToDens=1 then                   // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  dens:k = cps                                          // map to MIDI note value to grain density
  else                                                  // otherwise...
  dens = portk(gdens, porttime)                         // portamento is applied to smooth value changes via the fltk sliders
  endif                                                 // end of this conditional branch
  kSwitch:k = changed(gPhsMode, gmaxolap, gseedL, gseedR, gSyncCPS, gIntegerLoc, gLessZero, gInterp, gNoInterp, gFreqCont, gFreqCont, gSkipInit, gwfn, gsfn)
  if kSwitch=1 then                                     // if i-rate variable change trigger is '1'...
  reinit START                                          // begin a reinitialisation pass from label 'start'
  endif
START:
  sfnL:i = gfile1L + i(gsfn) - 1                        // source sound/waveform function table
  sfnR:i = gfile1R + i(gsfn) - 1                        // source sound/waveform function table
  wfn:i = gwfn1 + i(gwfn) - 1
  kphs:k = (gPhsMode == 1 ? gspd * (1 - gfreeze) : gphs) // choose 'manual phase' or 'speed' according to grain phase mode selected
  SigL:a = Grain3b(pch, kphs, gfmd, gpmd, gdur, dens, i(gmaxolap), sfnR, wfn, gfrpow, gprpow, i(gseedR), i(gSyncCPS) + i(gIntegerLoc) + i(gLessZero) + i(gInterp) + i(gNoInterp) + i(gFreqCont) + i(gFreqCont) + i(gSkipInit), i(gPhsMode), gDensRnd)
  SigR:a = Grain3b(pch, kphs, gfmd, gpmd, gdur, dens, i(gmaxolap), sfnR, wfn, gfrpow, gprpow, i(gseedR), i(gSyncCPS) + i(gIntegerLoc) + i(gLessZero) + i(gInterp) + i(gNoInterp) + i(gFreqCont) + i(gFreqCont) + i(gSkipInit), i(gPhsMode), gDensRnd)
  rireturn                                              // return to performance time passes
  env:a = expsegr:a(0.0001, i(gAtt), 1, i(gRel), 0.0001) // cloud amplitude envelope
  outs (SigL * gamp * env) * 1.6, (SigR * gamp * env) * 1.6 // send audio to outputs
endin

instr 2                                                 // update fltk sliders from MIDI controller values
  // MIDI controller synchronisation

  // name    num min max
  kphs:k = ctrl7:k(1, 1, 0, 1)
  trigphs:k = changed(kphs)
  kphs = scale(kphs, 1, 0)
endin

instr 99                                                // recording instrument
  if grecord=1 then                                     // IF 'Record' SWITCH IS ON...
  aL:a, aR:a monitor
  // OPCODE FILENAME         | FORMAT | OUT1  | OUT2 etc...
  endif                                                 // end of this conditional branch
endin
</CsInstruments>
<CsScore>
i 2 0 36  // UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
