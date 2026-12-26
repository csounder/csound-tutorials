<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-partial-tracks-modern.csd: Track the Partials
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                   | width | height | x | y

// switches                              on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                      // On/Off

// counters       min | max | STEP1 | STEP2 | type | width | height | x  | y | opcode
gmaxtracks@global:k init 30                 // Maximum no tracks, 1 to 100
gminpts@global:k init 1                     // Minimum points, 1 to 20
// value display boxes  label | width | height | x | y

// sliders       min | max | exp | type |     disp   | width | height | x  | y
gthresh@global:k init 0.003                 // Threshold, 0 to 1
gscal@global:k init 0.5                     // Amplitude scaling, 0 to 1
gtrans@global:k init 1                      // Transposition, 0.125 to 4
gmaxgap@global:k init 3                     // Maximum gap, 1 to 10
// set initial values for valuators value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
// a sine wave (needed for the resynthesis)
gsine@global:i = ftgen(0, 0, 1024, 10, 1)
instr 1
  if gOnOff=0 then                          // IF On/Off SWITCH IS SET TO 'Off'
  turnoff                                   // turn this instrument
  endif                                     // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.05)     // a function that quickly ramps up from zero that will be used for portamento time
  trans:k = portk(gtrans, porttime)         // portamento smoothing applied to fltk slider parameter
  sigin:a = diskin2:a("AndItsAll.wav", 1, 0, 1) // create audio signal of audio sample to which stencilling will be applied
  ffr:f, fphs:f pvsifd sigin, 1024, 512, 1  // pvsifd analysis
  ktrigger:k = changed(gmaxtracks)          // if k-rate input changes generate an trigger output (momentary 1)
  if ktrigger=1 then                        // if trigger is '1'...
  reinit UPDATE                             // begin a reinitialization pass from label 'update'
  endif                                     // end of the conditional branch
UPDATE:                                     // label 'update'
  ftrks:f = partials(ffr, fphs, gthresh, gminpts, gmaxgap, i(gmaxtracks)) // partial tracking
  rireturn
  aout:a = resyn(ftrks, gscal, trans, gmaxtracks, gsine) // resynthesis
  outall aout * 3.7                         // send the resynthesized signal to the audio outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
