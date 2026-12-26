<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen18-pieces-modern.csd: GEN18: Pieces of Other Tables
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1               // On/Off

// value display boxes   label  | width | height | x | y

// sliders                   min |  max | exp | type |  disp    | width | height | x   | y
gfrq@global:k init 300               // Base frequency, 1 to 5000
gampa@global:k init 1                // Set A: Amplitude, 0 to 1
gampb@global:k init 1                // Set B: Amplitude, 0 to 1
// counters            min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gstarta@global:k init 0              // Set A: Start, 0 to 4095
gfinisha@global:k init 2047          // Set A: Finish, 0 to 4095
gstartb@global:k init 2048           // Set B: Start, 0 to 4095
gfinishb@global:k init 4095          // Set B: Finish, 0 to 4095
// value input boxes      min | max | step | type | width | height | x  | y
gpn1@global:k init 1                 // Set 1: Partial nr, 0 to 200
gstr1@global:k init 1                // Set 1: Strength, 0 to 1
gphs1@global:k init 0                // Set 1: Phase, 0 to 360
gpn2@global:k init 3                 // Set 2: Partial nr, 0 to 200
gstr2@global:k init 1                // Set 2: Strength, 0 to 1
gphs2@global:k init 0                // Set 2: Phase, 0 to 360
// text boxes      type | font | size | width | height | x | y

// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  trig:k = changed(gampa, gstarta, gfinisha, gampb, gstartb, gfinishb, gpn1, gstr1, gphs1, gpn2, gstr2, gphs2) // sense if one of the parameters for creating the function table has been changed, output a momentary 1 if one has
  if trig=1 then                     // if a parameter for the function table has been changed...
  reinit UPDATE                      // ...begin a reinitialisation pass from label 'update' in order to recreate the function table. (this cannot be done at performance time)
UPDATE:                              // a label. begin reinitialisation from here.
  // create the function tables. specific function table numbers are used (i.e. not zero) so that the old tables will be over-written each time a change is made.
  // first of all the two GEN09 contributing function tables
  gi1@global:i = ftgen(1, 0, 4096, 9, i(gpn1), i(gstr1), i(gphs1))
  gi2@global:i = ftgen(2, 0, 4096, 9, i(gpn2), i(gstr2), i(gphs2))
  // create the composite waveform using GEN18
  gi3@global:i = ftgen(3, 0, 4097, 18, 1, i(gampa), i(gstarta), i(gfinisha), 2, i(gampb), i(gstartb), i(gfinishb))
  rireturn                           // return from reinitialisation pass
  endif                              // end of this conditional branch
  porttime:k = linseg:k(0, 0.001, 0.01) // create a function that rises up quickly to a fixed value that will be used as portamento time
  frq:k = portk(gfrq, porttime)      // apply portamento to the fltk slider variable
  OnOff:k = portk(gOnOff, porttime)  // apply portamento to the on/off switch
  sig:a = poscil:a(0.2 * OnOff, frq, gi3) // audio oscillator that uses tyhe composite waveform
  outall sig * 4.3                   // send audio to output
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTR 1 PLAYS FOR 1 HOUR. (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
