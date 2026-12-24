<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-portamento-three-modern.csd: Four Kinds of Portamento
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label | width | height | x | y

// value display boxes   width | height | x |  y

// sliders                   min  |   max | exp | type |   disp     | width | height | x | y
gporttime@global:k init 0.1                 // Portamento Time, 0 to 1
gcurve@global:k init 2                      // Curve (s-curve), -8 to 8

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode
gtype@global:k init 0

// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// set initial values   value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

opcode sspline, k, Kiii
  dur:k, istart:i, end:i, curve:i xin       // read in input arguments
  mid:i = istart + ((end - istart) / 2)     // spline mid point value
  isspline:i = ftgentmp(0, 0, 4096, -16, istart, 4096 * 0.5, curve, mid, (4096 / 2) - 1, -curve, end) // generate 's' spline
  spd:k = i(dur) / dur                      // pointer speed as a ratio (with reference to the original duration)
  ptr:k init 0                              // pointer initial value
  kout:k = tablei:k(ptr, isspline)          // read value from table
  ptr = limit:k(ptr + ((ftlen(isspline) / (i(dur) * kr)) * spd), 0, ftlen(isspline) - 1) // increment the pointer by the required number of table points in one control cycle and limit it between first and last table point - final value will be held if pointer attempts to exceed table duration
  xout kout                                 // send value back to caller instrument
endop

instr 1                                     // note on/off and pitch regisering instrument. this instrument will be triggered by note played on the MIDI keyboard
  num:i = p4                                // read in MIDI note numbers
  gnum@global:k = num                       // create a k-rate global variable version of MIDI pitch that will be used in instrument 2.
  iInstr:i = 2
  iactive:i = active:i(iInstr)
  if iactive=0 then
  // p4
  event_i "i", iInstr, 0, -1, p1            // THE VERY FIRST MIDI NOTE PLAYED WILL TRIGGER AN INFINITELY HELD NOTE IN INSTR 2. THE maxalloc SETTING IN THE ORCHESTRA HEADER WILL PREVENT ANY FURTHER TRIGGERINGS.
  endif
endin

instr 2                                     // sound producing instrument
  kactive:k = active:k(p4)                  // continually track the number of active instances of instrument 1. i.e. the number of MIDI notes held.
  if kactive == 0 then
  turnoff
  endif

  porttime:k = linseg:k(0, 0.001, 1)        // ramping up portamento function to prevent portamento from zero with first note

  if i(gtype) == 0 then                     // if portk selected...
  num:k = portk(gnum, porttime * gporttime) // ...apply portamento smoothing
  elseif i(gtype) == 1 then                 // or if lineto is selected...
  num = lineto(gnum, porttime * gporttime)  // ...apply lineto smoothing
  elseif i(gtype) == 2 then                 // or if s-curve type 1 is selected...
  trig:k = changed(gnum)                    // ...generate a trigger is a new note number is generated (from instr. 1)
  gOldNum@global:k init i(gnum)             // old note number = first note number upon initial note being played
  if trig=1 then                            // if a new (legato) note has been pressed
  reinit S_CURVE_1                          // begin a reinitialisation pass from label
  endif                                     // end of conditional branch
S_CURVE_1:                                  // a label. reinitialisation begins from here.
  num = sspline(gporttime, i(gOldNum), i(gnum), i(gcurve)) // CALL sspline UDO
  rireturn                                  // return from reinitialisation pass
  gOldNum = num                             // set old number current number
  elseif i(gtype) == 3 then                 // ...or if s-curve type 2 is selected...
  trig = changed(gnum)                      // ...generate a trigger is a new note number is generated (from instr. 1)
  gOldNum init i(gnum)                      // old note number = first note number upon initial note being played
  if trig=1 then                            // if a new (legato) note has been pressed
  reinit S_CURVE_2                          // begin a reinitialisation pass from label
  endif                                     // end of conditional branch
S_CURVE_2:                                  // a label. reinitialisation begins from here.
  idiff:i = 1 + abs(i(gnum) - i(gOldNum))   // absolute difference between old note and new note in steps (+ 1)
  num = sspline(gporttime * idiff, i(gOldNum), i(gnum), i(gcurve)) // CALL sspline UDO (PORTASMENTO TIME MULTIPLIED BY NOTE GAP (idiff))
  rireturn                                  // return from initialisation pass
  gOldNum = num                             // set old number current number
  endif                                     // end of conditional branch

  // CREATE A SAWTOOTH OSCILLATOR USING THE vco2 OPCODE
  sig:a = vco2(0.3, cpsmidinn(num), 4, 0.5) // audio oscillator

  outs sig * 2.8, sig * 2.8                 // send audio to output
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
