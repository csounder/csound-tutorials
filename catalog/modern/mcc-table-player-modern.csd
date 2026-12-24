<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-table-player-modern.csd: A Player from table and phasor
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                    | width | height | x | y

// switches                                       on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                    // On/Off

// value display boxes   label  | width | height | x | y

// sliders                   min | max | exp | type |     disp   | width | height | x  | y
gloopbegin@global:k init 0                // Loop Begin Point, 0 to 1
gloopend@global:k init 1                  // Loop End Point, 0 to 1
gspeed@global:k init 1                    // Speed, -2 to 2
ggain@global:k init 0.7                   // Gain, 0 to 1
gporttime@global:k init 0                 // Portamento Time, 0 to 1
// counters         min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gkfn@global:k init 1                      // Function Table 1=Drums 2=Voice, 1 to 2
gloopfn@global:k init 1                   // 1=Normal_Looping 2=Fwd_Bwd_Looping, 1 to 2

// general_text_settings   size | font | align | red | green | blue
// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gtabletype@global:k init 0
// general_text_settings   size | font | align | red | green | blue

// text boxes     type | font | size | width | height | x | y

// set initial values for sliders  |value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
// sound files
// num | init_time | size | gen_routine |  file_path       | in_skip | format | channel(0=all_channels 1=left_channel)
gfile1@global:i = ftgen(0, 0, 524289, 1, "808loopMono.wav", 0, 4, 0)
gfile2@global:i = ftgen(0, 0, 524289, 1, "AndItsAll.wav", 0, 4, 1)
// pointer functions:
gline@global:i = ftgen(0, 0, 129, -7, 0, 129, 1) // straight line - used for pointer normal looping
gtri@global:i = ftgen(0, 0, 129, -7, 0, 65, 1, 65, 0) // triangle shape - used for pointer forward-backward looping
// instr | start | duration
instr 1
  if gOnOff == 0 then                     // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                 // turn this instrument off
  endif                                   // end of conditional branching
  kSwitch:k = changed(gkfn, gloopfn)      // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                       // if i-rate variable change trigger is '1'...
  reinit UPDATE                           // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  porttime:k = linseg:k(0, 0.001, 1, 1, 1) // create a ramping up varible for portamento time
  porttime = porttime * gporttime         // multiply ramping up variable from the previous line by the output from the 'portamento time' slider
  loopbegin:k = lineto(gloopbegin, porttime) // apply portamento to the named variable
  loopend:k = lineto(gloopend, porttime)  // apply portamento to the named variable
  ifn:i = i(gkfn) + gfile1 - 1            // function table number of source sound
  ifilelen:i = nsamp(ifn) / sr            // length of the sample in seconds
  loopbegin = loopbegin * ifilelen        // RESCALE gkloopbegin (RANGE 0-1) TO BE WITHIN THE RANGE 0-FILE_LENGTH. THIS ALLOW THE EASY INTERCHANGE OF SOUND FILES. NEW OUTPUT VARIABLE kloopbegin.
  loopend = loopend * ifilelen            // RESCALE gkloopend (RANGE 0-1) TO BE WITHIN THE RANGE 0-FILE_LENGTH. THIS ALLOW THE EASY INTERCHANGE OF SOUND FILES. NEW OUTPUT VARIABLE kloopend.
  looplen:k = loopend - loopbegin         // derive loop length from loop start and end points
  // numerator | denominator | substution_value_(if_denominator=0)
  phasFrq:k = divz:k(gspeed, looplen, 0.00001)
  // the divz opcode is used here to prevent divisions by zero (division by zero means crash!)
  // IN SITUATIONS WHERE klooplen=0 (I.E. WHEN kloopend=kloopbegin)
  // IN NORMAL OPERATION kphasFrq=gkspeed/klooplen
  // BUT IF klooplen=0 THEN kphasFrq IS GIVEN THE VALUE SUBSITUTION VALUE .00001
  kptr:k = phasor:k(phasFrq)              // POINTER IS CREATED WITH FREQUENCY kphasFrq
  loopfn:i = gline + i(gloopfn) - 1       // function table that defines the loop pointer movement: 'forward' or 'forward-backward'
  phasFrq = (loopfn=gtri ? phasFrq * 0.5 : phasFrq) // if loop pointer movement is 'forward-backward' then pointer frequency should be halved
  // output  opcode amplitude | frequency | function_table
  kptr = oscili:k(1, phasFrq, loopfn)     // create pointer movement
  inskip:k = (loopbegin < loopend ? loopbegin : loopend)
  // a new variable is created that is dependent upon a conditional statement
  // IF kloopbegin < kloopend THEN kinskip=kloopbegin
  // OTHERWISE kinskip=kloopend
  // IN OTHER WORDS iinskip IS ALWAYS EQUAL TO WHICHEVER IS LESS BETWEEN iloopbegin AND iloopend.
  // the reason for using this conditional is to create a true value for the 'nearest' loop point in the loop
  // THE VARIABLE CREATED, iinskip, IS NEEDED IN THE NEXT LINE
  kptr = (kptr * abs(looplen)) + inskip
  // kptr IS RESCALED TO MATCH THE LENGTH OF THE LOOP DEFINED BY iloopbegin AND iloopend
  // AND IS ALSO RESCALED TO COMPESATE FOR ANY 'inskip' INTO THE SOUNDFILE
  aptr:a = interp(kptr)                   // a-rate VERSION OF kptr IS CREATED
  if gtabletype == 0 then                 // THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gktabletype==0 (FLTK 3-WAY SWITCH)
  sig:a = table:a(aptr * sr, ifn)         // READ GEN01 FUNCTION TABLE USING table OPCODE
  elseif gtabletype == 1 then             // THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gktabletype==1 (FLTK 3-WAY SWITCH)
  sig = tablei:a(aptr * sr, ifn)          // READ GEN01 FUNCTION TABLE USING tablei OPCODE
  elseif gtabletype == 2 then             // THE NEXT LINE OF CODE CONDITIONALLY EXECUTED IF gktabletype==2 (FLTK 3-WAY SWITCH)
  sig = table3:a(aptr * sr, ifn)          // READ GEN01 FUNCTION TABLE USING tabl3 OPCODE
  endif
  rireturn                                // return from reinitialisation pass to performance time passes
  outs sig * ggain, sig * ggain
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
