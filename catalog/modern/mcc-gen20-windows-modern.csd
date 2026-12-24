<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen20-windows-modern.csd: GEN20: The Windows
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y
// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1   // Play Tone

// text boxes     type | font | size | width | height | x | y
// counters            min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gwindow@global:k init 1  // Window, 1 to 9
// value display boxes  label  | width | height | x | y

// sliders         min  | max | exp | type |  disp  | width | height | x  | y
gopt@global:k init 1     // Optional (Gaussian and Kaiser), 0 to 20
// set initial values of fltk valuators  value | handle

// 0-10
// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                  // updates function table
  trig:k = changed(gwindow, gopt) // sense if one of the input parameters for creating the function table has been changed, output a momentary 1 if one has
  if trig=1 then         // if a parameter for the function table has been changed...
  reinit UPDATE          // ...begin a reinitialisation pass from label 'update' in order to create the function table. (this cannot be done at performance time)
UPDATE:                  // a label. begin reinitialisation from here.
  // create the GEN20 function table.
  // function table number is defined explicitly (i.e. not zero) so that the old table will be over-written each time a change is made
  iwindow:i = ftgen(1, 0, 4096, 20, i(gwindow), 1, i(gopt))
  // modify counter label depending on which window has been chosen
  if i(gwindow) == 1 then

  elseif i(gwindow) == 2 then

  elseif i(gwindow) == 3 then

  elseif i(gwindow) == 4 then

  elseif i(gwindow) == 5 then

  elseif i(gwindow) == 6 then

  elseif i(gwindow) == 7 then

  elseif i(gwindow) == 8 then

  elseif i(gwindow) == 9 then

  endif
  rireturn               // return from reinitialization pass
  endif                  // end of this conditional branch
  env:a = oscili:a(1, 1, iwindow)
  sig:a = oscils(0.5, 300, 0)
  sig = sig * env
  amp:k = port(gOnOff, 0.02)
  outall sig * amp
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
