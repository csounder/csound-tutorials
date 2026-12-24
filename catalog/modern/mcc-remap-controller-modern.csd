<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-remap-controller-modern.csd: Five Shapes for a Controller
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// flcounters      min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gTabNum@global:k init 1                            // Table Number, 1 to 5
// value display boxes   label  | width | height | x | y

// sliders      min | max | exp | type |   disp    | width | height | x | y
gporttime@global:k init 0.01                       // Portamento Time, 0 to 0.1
// initialise valuators  value | handle

// instructions and info panel                 width | height | x | y

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
seed 0                                             // seed random number generators from system clock: ensure that contents of random distribution tables will be different for each performance
gRemapFunc1@global:i = ftgen(1, 0, 129, -7, 0, 64, 1, 64, -1) // linear break-point function
gRemapFunc2@global:i = ftgen(2, 0, 9, 21, 1, 1)    // sparse uniform random distribution (only 8 values)
gRemapFunc3@global:i = ftgen(3, 0, 129, 21, 1, 1)  // dense uniform random distribution (128 values)
gRemapFunc4@global:i = ftgen(4, 0, 129, -16, 0, 64, 4, 0.5, 64, -4, 1) // s-shape spline. concave for the first half then convex for the second half
gRemapFunc5@global:i = ftgen(5, 0, 129, -17, 0, 0, 32, 4 / 12, 64, 7 / 12, 96, 1) // stepped function. four steps of equal width.
instr 1
  cps:i = cpsmidinn(p4)                            // read in MIDI note number and convert to cycles per second value
  trig:k = changed(gTabNum)                        // if table number fltk counter is changed generate a trigger impulse
  if trig=1 then                                   // if table number fltk counter has been changed...
  reinit UPDATE                                    // ...begin a reinitialisation pass for label 'update'
  endif                                            // end of conditional branch
UPDATE:                                            // label called 'update'. reinitialisation pass begins from here
  // output  opcode channel | ctrlnumber | minimum | maximum | f.n._used_to_remap_slider_values
  oct:k = 0                                        // controller 1, 0 to 1
  rireturn                                         // return from reinitilisation pass
  if gporttime > 0 then                            // i.e. if portamento time is zero do not execute the following block of code
  porttime:k = linseg:k(0, 0.01, 1)                // a function that quickly ramps up from zero to a held value that will be used as portamento time
  porttime = porttime * gporttime                  // scale portamento function with value of fltk slider
  oct = portk(oct, porttime)                       // apply portamento smoothing to variable
  endif
  // output opcode amplitude |      freq.        | waveform(triangle) | pulse width
  sig:a = vco2(0.2, cps * octave(oct), 4, 0.5)
  env:a = linsegr:a(0, 0.01, 1, 0.1, 0)            // anti-click amplitude envelope
  outall (sig * env) * 2.8                         // send audio signal to the output
endin
</CsInstruments>
<CsScore>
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
