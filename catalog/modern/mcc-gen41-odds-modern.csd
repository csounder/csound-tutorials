<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen41-odds-modern.csd: GEN41: A List with Odds
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;/////////////////////////////////////////////////////// fltk interface code ///////////////////////////////////////////////////////
// label   | width | height | x | y

// ;////////////////////////////////////////////////////////// main control ///////////////////////////////////////////////////////////
// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                             // On/Off

// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gval1@global:k init 60                             // Val 1, 0 to 127
gval2@global:k init 64                             // Val 2, 0 to 127
gval3@global:k init 70                             // Val 3, 0 to 127
gprob1@global:k init 75                            // Probability 1, 0 to 100
gprob2@global:k init 5                             // Probability 2, 0 to 100
gprob3@global:k init 20                            // Probability 3, 0 to 100
// number display boxes   width | height | x | y

// sliders             min  | max | exp | type |  disp  | width | height | x  | y
grate@global:k init 4                              // Note rate, 0.2 to 10
// initialisation of valuators value | handle

// ;////////////////////////////////////////////// instructions and info panel ///////////////////////////////////////////////////////

// text boxes            type | font | size | width | height | x | y

// ;//////////////////////////////////////////// end of fltk interface code ///////////////////////////////////////////////////////////
gifn@global:i = ftgen(1, 0, 4096, -41, 60, 75, 64, 5, 70, 20)
instr 1
  trig:k = changed(gval1, gprob1, gval2, gprob2, gval3, gprob3) // if any of the input variables are changed generate a momentary '1' at the output
  if trig=1 then                                   // if a trigger has been generated. i.e. if a gui widget pertaining to the creation of the function table has been changed...
  reinit UPDATE                                    // ...reinitialise table creation from label 'update'
UPDATE:                                            // label called update. reinitialisation begins from here.
  // use of minus sign before GEN routine number prevents post normalisation
  gfunc@global:i = ftgen(1, 0, 4096, -41, i(gval1), i(gprob1), i(gval2), i(gprob2), i(gval3), i(gprob3)) // create probability function from data using GEN 41
  rireturn                                         // return from reinitialisation pass to performance pass here
  endif                                            // end of this conditional branch
  NoteTrig:k = metro(grate)                        // a metronome to generate note triggers
  schedkwhen NoteTrig * gOnOff, 0, 0, 2, 0, 0.5    // trigger a note in instrument 2 according to the metronome above and whether the on/off button is on
endin

instr 2
  note:i = urd(gfunc)                              // RANDOMLY READ A VALUE FROM THE HISTOGRAM gifunc
  env:a = expseg:a(0.001, 0.01, 1, p3 - 0.01, 0.001) // create a percussive type amplitude envelope
  sig:a = vco2(0.5, cpsmidinn(int(note)), 4, 0.5)  // create an audio chime using the pitch chosen from the histogram
  outall sig * env                                 // send audio to output and apply the amplitude envelope
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTR 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
