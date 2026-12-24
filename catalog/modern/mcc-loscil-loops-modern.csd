<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-loscil-loops-modern.csd: loscil and loscil3
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 524289, -1, "808loopMono.wav", 0, 4, 0)
Tab2@global:i = ftgen(2, 0, 262145, -1, "AndItsAll.wav", 0, 4, 0)
Tab101@global:i = ftgen(101, 0, 129, -7, 0, 129, 1)  // STRAIGHT LINE - NORMAL LOOPING
Tab102@global:i = ftgen(102, 0, 129, -7, 0, 65, 1, 65, 0)  // TRIANGLE SHAPE - FORWARD BACKWARD LOOPING

// fltk interface code
// label             | width | height | x | y

// switches                                       on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1          // On/Off

// value display boxes   label  | width | height | x | y

// min | max | exp | type |     disp   | width | height | x  | y
gbeg1@global:k init 0.37        // Loop Beginning 1 (i-rate), 0 to 1
gend1@global:k init 0.42        // Loop End 1 (i-rate), 0 to 1
gbeg2@global:k init 0.5         // Loop Beginning 2 (i-rate), 0 to 1
gend2@global:k init 0.55        // Loop End 2 (i-rate), 0 to 1
gspeed@global:k init 1          // Speed, 0 to 2
grelease@global:k init 10       // Release Time, .001 to 15
ggain@global:k init 0.7         // Gain, 0 to 1
// counters             min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gkfn@global:k init 2            // Function Table 1=Drums 2=Voice (i-rate), 1 to 2
gmode1@global:k init 1          // Sustain_Loop 0=No_Looping 1=Fwd_Looping 2=Fwd_Bwd_Looping (i-rate), 0 to 2
gmode2@global:k init 2          // Release_Loop 0=No_Looping 1=Fwd_Looping 2=Fwd_Bwd_Looping (i-rate), 0 to 2

// general_text_settings   size | font | align | red | green | blue
// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
glosciltype@global:k init 0
// general_text_settings   size | font | align | red | green | blue

// text boxes     type | font | size | width | height | x | y

// set initial values   value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  if gOnOff=0 then              // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                       // turn this instrument off
  endif                         // end of conditional branching
  kSwitch:k = changed(gkfn, gbeg1, gend1, gbeg2, gend2, grelease, gmode1, gmode2) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then             // if i-rate variable change trigger is '1'...
  reinit UPDATE                 // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  ifn:i = i(gkfn)               // function table number of source sound
  ifilelen:i = nsamp(ifn)       // length of the sample in samples
  beg1:i = ifilelen * i(gbeg1)
  end1:i = ifilelen * i(gend1)
  beg2:i = ifilelen * i(gbeg2)
  end2:i = ifilelen * i(gend2)
  env:a = linsegr:a(0, (0.01), 1, i(grelease), 0)
  sigloscil:a loscil env, gspeed, ifn, 1, i(gmode1), beg1, end1, i(gmode2), beg2, end2 // READ GEN01 FUNCTION TABLE USING loscil OPCODE
  sigloscil3:a loscil3 env, gspeed, ifn, 1, i(gmode1), beg1, end1, i(gmode2), beg2, end2 // READ GEN01 FUNCTION TABLE USING loscil3 OPCODE
  rireturn                      // return from reinitialisation pass to performance time passes
  if glosciltype == 0 then      // THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gklosciltype==0 (FLTK 3-WAY SWITCH)
  sig:a = sigloscil             // ASSIGN THE AUDIO SIGNAL asigloscil TO THE AUDIO VARIABLE asig
  elseif glosciltype == 1 then  // THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gklosciltype==1 (FLTK 3-WAY SWITCH)
  sig = sigloscil3              // ASSIGN THE AUDIO SIGNAL asigloscil3 TO THE AUDIO VARIABLE asig
  endif
  outs sig * ggain, sig * ggain
endin
</CsInstruments>
<CsScore>
// Num | init_time | size | gen_routine | file_path | in_skip | format | channel
// INSTR | START | DURATION

i 1 0 14
</CsScore>
</CsoundSynthesizer>
