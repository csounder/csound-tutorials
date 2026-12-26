<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen06-cubic-modern.csd: GEN06: Smooth Through the Points
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1           // Oscillator On/Off

// value display boxes   label  | width | height | x | y

// sliders                   min |  max | exp | type |  disp    | width | height | x   | y
gfrq@global:k init 440           // Oscillator frequency, 1 to 5000
gamp@global:k init 0.3           // Global amplitude, 0 to 1
gval1@global:k init 0            // Value 1, -1 to 1
gdur1@global:k init 1024         // Duration 1, 0 to 4096
gPOI1@global:k init 0.5          // Point of Inflexion 1, -1 to 1
gdur2@global:k init 1024         // Duration 2, 0 to 4096
gval2@global:k init 1            // Value 2, -1 to 1
gdur3@global:k init 1024         // Duration 3, 0 to 4096
gPOI2@global:k init 0.5          // Point of Inflexion 2, -1 to 1
gdur4@global:k init 1024         // Duration 4, 0 to 4096
gval3@global:k init 0            // Value 3, -1 to 1
// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                          // updates envelopes (always on)
  trig:k = changed(gval1, gdur1, gPOI1, gdur2, gval2, gdur3, gPOI2, gdur4, gval3) // sense if one of the parameters for creating the function table has been changed, output a momentary 1 if one has.
  if trig=1 then                 // if a parameter for the function table has been changed...
  reinit UPDATE                  // ...begin a reinitialisation pass from label 'update' in order to recreate the function table. (this cannot be done at performance time)
UPDATE:                          // a label - reinitialize from here
  // create the function table. a specific function table number is used (i.e. not zero) so that the old table will be over-written each time a change is made.
  // GEN routine number (p4) is positive so the table will be normalised within the range -1 to 1.
  // the minus sign before the function table size (p3) allows us to use non power 2 table sizes. the function table size will be the sum of all segment durations.
  // in general care should be taken when resizing and over-writing an existing table. ideally all opcodes that use that function table should be reinitialized when that is done.
  gfun@global:i = ftgen(1, 0, -(i(gdur1) + i(gdur2) + i(gdur3) + i(gdur4)), -6, i(gval1), i(gdur1), i(gPOI1), i(gdur2), i(gval2), i(gdur3), i(gPOI2), i(gdur4), i(gval3))
  endif                          // end of this conditional branch
  porttime:k = linseg:k(0, 0.001, 0.01) // create a function that rises quickly from zero to a fixed value that will be used for portamento time
  frq:k = portk(gfrq, porttime)  // apply portamento smoothing to the fltk slider variable
  amp:k = portk(gamp, porttime)  // apply portamento smoothing to the fltk slider variable
  a1:a = poscil:a(amp, frq, gfun) // AN AUDIO OSCILLATOR IS CREATED. poscil MUST BE USED (INSTEAD OF oscil ETC.) AS NON-POWER OF 2 FUNCTION TABLE SIZES CAN BE USED.
  rireturn                       // RETURN FROM REINITIALIZATION PASS (NOTE THAT THE poscil MUST BE WITHIN THE REINITIALIZATION LOOP SO THAT IT CAN REINITIALIZE WHENEVER THE FUNCTION TABLE SIZE CHANGES.)
  if gOnOff=1 then               // if on/off
  outall a1 * 2.8
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTR 1 PLAYS FOR 1 HOUR. (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
