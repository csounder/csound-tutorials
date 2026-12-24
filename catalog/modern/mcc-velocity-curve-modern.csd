<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-velocity-curve-modern.csd: Adjust the Touch
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label     | width | height | x | y

// value display boxes     width | height | x |  y

// sliders                   min  | max | exp | type |   disp     | width | height | x | y
gCurveShape@global:k init 0                      // Curve Shape, -10 to 10
// set initial values   value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 2                                          // creates the velocity curve table and scans for changes (must come before instr 1 as it creates function tables that instr 2 needs!)
  trig:k = changed(gCurveShape)                  // create a trigger which informs whenever curve shape slider changed
  if trig=1 then                                 // if curve shape slider has been moved...
  reinit UPDATE_TABLE                            // ...begin a reinitialisation pass from label 'update_table'
  endif                                          // end of conditional branch
UPDATE_TABLE:                                    // label called 'update_table'. reinitialisation pass begins from here.
  gcurve@global:i = ftgen(1, 0, 128, -16, 0, 128, i(gCurveShape), 1) // create the velocity curve table (at i-time and also during reinitialisation passes)
  rireturn                                       // return from reinitialisation pass
  gcos@global:i = ftgen(2, 0, 16384, 11, 1)      // A COSINE WAVE - USED BY THE gbuzz OPCODE (AT I-TIME ONLY)
endin

instr 1
  cps:i = cpsmidinn(p4)                          // pitch values are read in from the MIDI keyboard
  vel:i = 0 + p5 * (1 - (0)) / 127               // MIDI velocity. rescaled to be within the range 0 - 1.
  vel = table:i(vel, gcurve, 1)
  mul:k = linsegr:k(0, 0.05, vel * 0.9, 0.1, 0)  // partial strengths multiplier for gbuzz - like a tone control
  wobble:k = jspline:k(0.02, 8, 40)              // a little bit of wobble which will be added to the tone control to make it sound a little more natural
  env:a = linsegr:a(0, 0.01, vel * 0.3, 0.1, 0)  // de-clicking amplitude envelope
  sig:a = gbuzz(env, cps, 40, 1, mul - wobble, gcos) // a gbuzz rich harmonic tone generator
  outall sig * 0.3                               // SEND THE AUDIO SIGNAL CREATED BY gbuzz TO THE OUTPUT
endin
</CsInstruments>
<CsScore>
i 2 0 14  // INSTRUMENT 2 (CREATES FUNCTION TABLES AND SCANS FOR CHANGES)
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
