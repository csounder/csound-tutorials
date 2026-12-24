<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-sndwarp-table-modern.csd: sndwarp
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// fltk interface code
// label     | width | height | x | y

// borders    type | font | size | width | height | x | y

// borders    type | font | size | width | height | x |  y
// text boxes                 type | font | size | width | height | x | y
// switches                            on | off | type | width | height | x | y | opcode
gMIDItoWindow@global:k init 0                       // Window
gMIDItoPitch@global:k init 1                        // Pitch

// number display boxes  width | height | x | y

// switches                                               on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                              // On/Off(MIDI)

// counters       min | max | STEP1 | STEP2 | type | width | height | x  |  y | opcode
golap@global:k init 8                               // Number of Overlaps, 1 to 200
gmode@global:k init 0                               // 0-Warp 1-Pointer, 0 to 1
gwfn@global:k init 1                                // Grain Envelope, 1 to 6
ginput@global:k init 3                              // Sound File Input, 1 to 3
// text boxes                       type | font | size | width | height | x | y

// sliders                min | max | exp | type |   disp   | width | height | x   | y
gamp@global:k init 0.3                              // Amplitude (Portamento Applied), 0 to 1
gptr@global:k init 0.1                              // Pointer (Portamento Applied), 0 to 1
gstretch@global:k init 5                            // Stretch Factor, 1 to 50
gpch@global:k init 1                                // Pitch (Portamento Applied), 0.01 to 8
gwsize@global:k init 1500                           // Window Size (i-rate), 1 to 40000
grnd@global:k init 1000                             // Randomization Factor (i-rate), 0 to 10000
gbeg@global:k init 0                                // Inskip into Source Sound File (i-rate), 0 to 1
gporttime@global:k init 0.02                        // Portamento Amount, 0 to 1
gAtt@global:k init 0.05                             // Attack Time, 0.05 to 10
gRel@global:k init 0.05                             // Release, 0.05 to 10
// initialisation of sliders and counters

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// record output panel
// buttons                         label       | on | off | type | width | height | x | y | opcode | ins | starttim | dur
gfileopen@global:k init 0                           // File Open
grecord@global:k init 0                             // Record

grecL@global:a init 0                               // initialize record signal audio variable left channel (to zero / silence)
grecR@global:a init 0                               // initialize record signal audio variable left channel (to zero / silence)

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
gwfn1@global:i = ftgen(0, 0, 131072, 9, 0.5, 1, 0)  // half sine
gwfn2@global:i = ftgen(0, 0, 131072, 7, 0, 3072, 1, 128000, 0) // percussive - straight segments
gwfn3@global:i = ftgen(0, 0, 131072, 5, 0.001, 3072, 1, 128000, 0.001) // percussive - exponential segments
gwfn4@global:i = ftgen(0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0) // gate - with anti-click ramp up and ramp down segments
gwfn5@global:i = ftgen(0, 0, 131072, 7, 0, 128000, 1, 3072, 0) // reverse percussive - straight segments
gwfn6@global:i = ftgen(0, 0, 131072, 5, 0.001, 128000, 1, 3072, 0.001) // reverse percussive - exponential segments
instr 1
  MIDIActiveValue:i = 1                             // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)                     // if fltk activated
  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220)            // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  if gOnOff=0 && MIDIflag=0 then                    // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                                           // turnoff this instrument immediately
  endif
  kSwitch:k = changed(golap, gmode, gwsize, grnd, gwfn, gbeg, ginput) // if any of the input variables change generate a mometary '1' trigger at the output
  if kSwitch=1 then                                 // if any of the input variables above have changed since the previous k-rate pass...
  reinit START                                      // begin a reinitialisation pass from label named 'start'
  endif                                             // end of conditional branch
START:                                              // label called 'start'
  porttime:k = linseg:k(0, 0.1, 1)                  // use of a ramping up envelope prevents gliding parameters each time a note is restarted
  porttime = porttime * gporttime                   // FLTK SLIDER FOR PORTAMENTO TIME MULTIPLIED TO kporttime FUNCTION
  if MIDIflag=1 && gMIDItoPitch=1 then              // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  kpch:k = cps / cpsoct(8)                          // map to MIDI note value to pitch (convert to ratio: middle c is point of unison)
  else                                              // otherwise...
  kpch = portk(gpch, porttime)                      // portamento applied to parameter to smooth changes
  endif                                             // end of this conditional branch
  if MIDIflag=1 && i(gMIDItoWindow)=1 then          // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  wsize:i = sr / cps
  else                                              // otherwise...
  wsize = i(gwsize)                                 // window size (converted to i-rate)
  endif                                             // end of this conditional branch
  ptr:k = portk(gptr, porttime)                     // portamento applied to parameter to smooth changes
  amp:k = portk(gamp, porttime)                     // portamento applied to parameter to smooth changes
  sfnL:i = gfile1L + i(ginput) - 1                  // source sound file function table
  sfnR:i = gfile1R + i(ginput) - 1                  // source sound file function table
  wfn:i = gwfn1 + i(gwfn) - 1                       // window function
  len:i = nsamp(sfnL) / sr                          // duration (in seconds) of the source sound file is derived
  imode:i = i(gmode)                                // enter warp mode: 1=pointer / 0=playback speed warp
  beg:i = i(gbeg)                                   // inskip (0=beginning of file)
  olap:i = i(golap)                                 // number of overlaps (converted to i-rate)
  ptr = ptr * len                                   // derive pointer position relative to the actual duration of the file used
  ptr = limit:k(ptr, 0, len - ((wsize + i(grnd)) / sr))
  irnd:i = i(grnd)                                  // randomization of window size
  warp:k = (imode == 0 ? gstretch : ptr)            // choose whether to use 'stretch factor' or 'pointer position'
  // ACCORDING TO THE STATUS OF 'imode'
  apch:a = interp(kpch)                             // interpolating pitch transposition control to a-rate improves sound quality whenever this control is modulated
  sigL:a sndwarp amp, warp, apch, sfnL, beg, wsize, irnd, olap, wfn, imode
  sigR:a sndwarp amp, warp, apch, sfnR, beg, wsize, irnd, olap, wfn, imode
  rireturn
  env:a = expsegr:a(0.0001, i(gAtt), 1, i(gRel), 0.0001) // cloud amplitude envelope
  sigL = sigL * env                                 // apply amplitude envelope
  sigR = sigR * env                                 // apply amplitude envelope
  grecL = grecL + sigL                              // add granular synthesis signal to global audio record signal variable
  grecR = grecR + sigR                              // add granular synthesis signal to global audio record signal variable
  outs sigL, sigR                                   // send audio to outputs
endin

instr 99                                            // recording instrument
  if grecord=1 then                                 // IF 'Record' switch is on...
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
