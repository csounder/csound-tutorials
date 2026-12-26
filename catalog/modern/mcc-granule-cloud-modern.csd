<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-granule-cloud-modern.csd: granule: Many Voices
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label    | width | height | x | y
// borders    type | font | size | width | height | x | y

// switches        on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1             // On/Off(MIDI)

// number display boxes  width | height | x | y

// sliders              min   | max  | exp | type |  disp   | width | height | x   | y
gamp@global:k init 0.3             // Amplitude, 0 to 1
gratio@global:k init 1             // Playback ratio, 0.0001 to 2
ggap@global:k init 0.01
ggapos@global:k init 50            // Grain: Gap offset, 0 to 100
gsize@global:k init 0.02
gsizeos@global:k init 30           // Grain: Size offset, 0 to 100
gkatt@global:k init 30             // Envelope: Attack, 0 to 100
gdec@global:k init 30              // Envelope: Decay, 0 to 100
gpch1@global:k init 1              // Pitch: 1, .5 to 2
gpch2@global:k init 1              // Pitch: 2, .5 to 2
gpch3@global:k init 1              // Pitch: 3, .5 to 2
gpch4@global:k init 1              // Pitch: 4, .5 to 2
gseedL@global:k init 0.4           // Seed Value (left), 0 to 1
gseedR@global:k init 0.5           // Seed Value (right), 0 to 1
gskip@global:k init 0              // Start in the file, 0 to 1
gskipos@global:k init 0            // Start in the file offset, 0 to 1
gkAtt@global:k init 0.05           // Envelope: Attack time, 0.05 to 10
gRel@global:k init 0.05            // Envelope: Release, 0.05 to 10
// counters            min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gvoices@global:k init 16           // Number of Voices, 1 to 128
gptrmode@global:k init 1           // Pointer mode, -1 to 1
gnumpchs@global:k init 1           // No of pitches, 0 to 4
ginput@global:k init 1             // Sound file input, 1 to 3
// text boxes                     type | font | size | width | height | x | y

// initialisation of sliders

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// record output panel
// buttons                         label       | on | off | type | width | height | x | y | opcode | ins | starttim | dur
gfileopen@global:k init 0          // File open
grecord@global:k init 0            // Record

// end of fltk interface code
// the sound files used in the granulation
// num | init_time | size | gen_routine | file_path          | in_skip | format | channel
gfile1L@global:i = ftgen(0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1)
gfile2L@global:i = ftgen(0, 0, 524288, 1, "loop.wav", 0, 4, 1)
gfile3L@global:i = ftgen(0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1)
gfile1R@global:i = ftgen(0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1) // mono file so use left channel again
gfile2R@global:i = ftgen(0, 0, 524288, 1, "loop.wav", 0, 4, 1) // mono file so use left channel again
gfile3R@global:i = ftgen(0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 2) // stereo file so use right channel
// initialize MIDI controllers

instr 1
  porttime:k = linseg:k(0, 0.001, 0.1) // a ramping up function is created that will be used as portamento time
  MIDIActiveValue:i = 1            // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)    // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220) // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  if gOnOff=0 && MIDIflag=0 then   // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                          // turnoff this instrument immediately
  endif                            // end of this conditional branch
  if MIDIflag=1 then               // if this is a MIDI activated note...
  PitchRatio:i = cps / cpsoct(8)   // map to MIDI note value to pitch (convert to ratio: middle c is point of unison)
  else                             // otherwise...
  PitchRatio = 1                   // pitch ratio is just 1
  endif                            // end of this conditional branch
  size:k = portk(gsize, porttime)  // PORTAMENTO SMOOTHING IS APPLIED TO ksize PARAMETER
  gap:k = portk(ggap, porttime)    // PORTAMENTO SMOOTHING IS APPLIED TO kgap PARAMETER
  kSwitch:k = changed(gvoices, gptrmode, gnumpchs, gskip, gskipos, gpch1, gpch2, gpch3, gpch4, gkatt, gdec, gratio, ggapos, gsizeos, gseedL, gseedR, ginput) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                // if i-rate variable change trigger is '1'...
  reinit START                     // begin a reinitialisation pass from label 'start'
  endif                            // end of conditional branching
START:                             // label
  voices:i = i(gvoices)
  ratio:i = i(gratio)
  ptrmode:i = i(gptrmode)
  thd:i = 0
  fnL:i = gfile1L + i(ginput) - 1
  fnR:i = gfile1R + i(ginput) - 1
  numpchs:i = i(gnumpchs)
  len:i = nsamp(fnL) / sr
  skip:i = i(gskip) * len
  kskipos:k = gskipos * len
  iskipos:i = i(kskipos)
  gapos:i = i(ggapos)
  sizeos:i = i(gsizeos)
  att:i = i(gkatt)
  dec:i = i(gdec)
  seedL:i = i(gseedL)
  seedR:i = i(gseedR)
  pch1:i = i(gpch1) * PitchRatio   // derive the pitch ratios of the 4 possible voices from the fltk slider values muliplied by MIDI ratio value (in the case of an fltk triggered note this will be just 1
  pch2:i = i(gpch2) * PitchRatio   // derive the pitch ratios of the 4 possible voices from the fltk slider values muliplied by MIDI ratio value (in the case of an fltk triggered note this will be just 1
  pch3:i = i(gpch3) * PitchRatio   // derive the pitch ratios of the 4 possible voices from the fltk slider values muliplied by MIDI ratio value (in the case of an fltk triggered note this will be just 1
  pch4:i = i(gpch4) * PitchRatio   // derive the pitch ratios of the 4 possible voices from the fltk slider values muliplied by MIDI ratio value (in the case of an fltk triggered note this will be just 1
  SigL:a = granule(gamp, voices, ratio, ptrmode, thd, fnL, numpchs, skip, iskipos, len, gap, gapos, size, sizeos, att, dec, seedL, pch1, pch2, pch3, pch4)
  SigR:a = granule(gamp, voices, ratio, ptrmode, thd, fnR, numpchs, skip, iskipos, len, gap, gapos, size, sizeos, att, dec, seedR, pch1, pch2, pch3, pch4)
  rireturn                         // return from reinitialization pass
  env:a = expsegr:a(0.0001, i(gkAtt), 1, i(gRel), 0.0001) // cloud amplitude envelope
  outs SigL * gamp * env, SigR * gamp * env // send audio to outputs
endin

instr 2                            // update fltk sliders from MIDI controller values
  // MIDI controller synchronisation

  // name    num    min max
  gap:k = ctrl7:k(1, 1, 0, 1)
  triggap:k = changed(gap)
  gap = scale(gap, 5, 0)
  size:k = ctrl7:k(1, 2, 0, 1)
  trigsize:k = changed(size)
  size = scale(size, 1, 0.0001)
endin

instr 99                           // recording instrument
  if grecord=1 then                // IF 'Record' switch is on...
  aL:a, aR:a monitor
  // OPCODE FILENAME               | FORMAT | OUT1  | OUT2 etc...
  endif
endin
</CsInstruments>
<CsScore>
i 2 0 36  // UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
