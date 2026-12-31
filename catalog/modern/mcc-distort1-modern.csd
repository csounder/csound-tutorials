<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-distort1-modern.csd: Distort1
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label      | width | height | x | y

// switches                                      on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                                    // On/Off

// value display boxes label | width | height | x | y

// label                 | min | max | exp | type |  disp      | width | height | x  | y
gfrq@global:k init 200                                    // Sine frequency, 30 to 3000
gpregain@global:k init 10                                 // Pregain, 0.001 to 100
gpostgain@global:k init 0.4                               // Postgain, 0.001 to 1
gshape1@global:k init 0                                   // Shape 1, 0 to 1
gshape2@global:k init 0                                   // Shape 2, 0 to 1
// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes     type | font | size | width | height | x |  y

// set initial values for sliders |value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 1025, 10, 1)
instr 1
  if gOnOff=0 then                                        // if on/off switch is off...
  turnoff                                                 // turn this instrument off
  endif                                                   // end of conditional branching
  if ginput == 0 then
  sigL:a, sigR:a diskin2 "808loop.wav", 1, 0, 1           // audio signal read from disc
  else
  sigL = poscil:a(1, gfrq, gsine)
  sigR = sigL
  endif
  distortL:a = distort1(sigL, gpregain, gpostgain, gshape1, gshape2, 1) // CREATE 'distort1' SIGNAL
  distortR:a = distort1(sigR, gpregain, gpostgain, gshape1, gshape2, 1) // CREATE 'distort1' SIGNAL
  outs (distortL * 3.5)*0.224, (distortR * 3.5)*0.224                     // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
