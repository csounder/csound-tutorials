<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen42-ranges-modern.csd: GEN42: Ranges with Odds
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;/////////////////////////////////////////////////////// fltk interface code ///////////////////////////////////////////////////////
// label   | width | height | x | y

// ;////////////////////////////////////////////////////////// main control ///////////////////////////////////////////////////////////
// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                           // On/Off

// value input boxes      min | max | step | type | width | height | x  | y
gmin1@global:k init 59.8                         // Set 1: Minimum, 0 to 127
gmax1@global:k init 60.2                         // Set 1: Maximum, 0 to 127
gmin2@global:k init 63.8                         // Set 2: Minimum, 0 to 127
gmax2@global:k init 64.2                         // Set 2: Maximum, 0 to 127
gmin3@global:k init 69.8                         // Set 3: Minimum, 0 to 127
gmax3@global:k init 70.2                         // Set 3: Maximum, 0 to 127
// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gprob1@global:k init 95                          // Set 1: Probability, 0 to 200
gprob2@global:k init 25                          // Set 2: Probability, 0 to 200
gprob3@global:k init 80                          // Set 3: Probability, 0 to 200
// number display boxes   width | height | x | y

// sliders             min  | max | exp | type |  disp  | width | height | x  | y
grate@global:k init 4                            // Note rate, 0.2 to 10
// initialisation of valuators value | handle

// ;////////////////////////////////////////////// instructions and info panel ///////////////////////////////////////////////////////

// text boxes            type | font | size | width | height | x | y

// ;//////////////////////////////////////////// end of fltk interface code ///////////////////////////////////////////////////////////
instr 1
  trig:k = changed(gmin1, gmax1, gprob1, gmin2, gmax2, gprob2, gmin3, gmax3, gprob3) // if any of the input variables are changed generate a momentary '1' at the output
  if trig=1 then                                 // if a trigger has been generated. i.e. if a gui widget pertaining to the creation of the function table has been changed...
  reinit UPDATE                                  // ...reinitialise table creation from label 'update'
UPDATE:                                          // label called update. reinitialisation begins from here.
  // use of minus sign before GEN routine number prevents post normalisation
  // note the use of a dummy fourth zone
  gfunc@global:i = ftgen(1, 0, 4096, -42, i(gmin1), i(gmax1), i(gprob1), i(gmin2), i(gmax2), i(gprob2), i(gmin3), i(gmax3), i(gprob3), 0, 0, 0) // create probability function from data using GEN 42
  rireturn                                       // return from reinitialisation pass to performance pass here
  endif                                          // end of this conditional branch
  NoteTrig:k = metro(grate)                      // a metronome to generate note triggers
  schedkwhen NoteTrig * gOnOff, 0, 0, 2, 0, 0.5  // trigger a note in instrument 2 according to the metronome above and whether the on/off button is on
endin

instr 2
  note:i = urd(gfunc)                            // RANDOMLY READ A VALUE FROM THE HISTOGRAM gifunc
  env:a = expseg:a(0.001, 0.01, 1, p3 - 0.01, 0.001) // create a percussive type amplitude envelope
  sig:a = vco2(0.5, cpsmidinn(note), 4, 0.5)     // create an audio chime using the pitch chosen from the histogram
  outall sig * env                               // send audio to output and apply the amplitude envelope
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTR 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
