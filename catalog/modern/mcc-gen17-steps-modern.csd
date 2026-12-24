<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen17-steps-modern.csd: GEN17: Steps
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 8
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1              // On/Off

// value display boxes   label  | width | height | x | y

// sliders                   min |  max | exp | type |  disp    | width | height | x   | y
grate@global:k init 4               // Rate of Notes, 1 to 10
gval1@global:k init 8               // Value 1, 6 to 10
gloc2@global:k init 80              // Location 2, 1 to 100
gval2@global:k init 9               // Value 2, 6 to 10
// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                             // updates envelopes (always on)
  trig1:k = changed(gval1, gloc2, gval2) // sense if one of the parameters for creating the function table has been changed, output a momentary 1 if one has
  if trig1=1 then                   // if a parameter for the function table has been changed...
  reinit UPDATE                     // ...begin a reinitialisation pass from label 'update' in order to create the function table. (this cannot be done at performance time)
UPDATE:                             // a label
  // create the amplitude envelope. a specific function table number is used (i.e. not zero) so that the old table will be over-written each time a change is made.
  // a negative GEN number definition (-16) means that the table will be left un-normalised.
  // the minus sign before the function table size (p3) allows us to use non power 2 table sizes
  gnotes@global:i = ftgen(1, 0, -100, -17, 0, i(gval1), i(gloc2), i(gval2))
  rireturn                          // return from reinitialisation pass
  endif                             // end of this conditional branch
  trig:k = metro(grate)             // generate a train of trigger impulses that will be used to generate notes in instr 2
  schedkwhen trig, 0, 0, 2, 0, 0.4  // trigger a note in instrument 2
endin

instr 2                             // plays notes
  if gOnOff=0 then                  // if on/off button is off...
  turnoff                           // ...turn this instrument off immediately
  endif                             // end of this conditional branch
  ndx:i = random:i(0, 100)          // generate a random number at initialisation time within the range 0 - 100
  oct:i = table:i(ndx, gnotes)      // READ A NOTE VALUE (OCT FORMAT) FROM THE TABLE ginotes. (FRACTIONAL PART OF indx WILL BE IGNORED.)
  ampenv:k = transeg:k(0, 0.01, 0, 1, p3 - 0.01, -8, 0) // create a percussive amplitude envelope
  sig:a = vco2(0.3 * ampenv, cpsoct(oct), 4, 0.5) // CREATE AN AUDIO OSCILLATOR USING vco2 - IN THIS CASE A TRIANGLE WAVE
  outall sig * 2.9                  // send audio to the mono output
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTR 1 PLAYS FOR 1 HOUR. (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
