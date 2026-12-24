<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-s-curve-modern.csd: Glide in an S
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0                                            // seed random number generators from the system clock
// fltk interface code
// label         | width | height | x | y

// change fltk label design
// size | font | align | red | green | blue

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gtrig@global:k init 1                             // Trigger
// change fltk label design
// size | font | align | red | green | blue

// text box     min | max | step | type | width | height | x  |  y
// counters            min | max | STEP1 | STEP2 | type | width | height |  x | y  | opcode
gnote2@global:k init 72                           // New Note, 0 to 127
// value display boxes   label  | width | height | x | y

// sliders                    min   | max | exp | type |   disp  | width | height | x   | y
gdur@global:k init 10                             // Spline Duration, 0.1 to 3000
gcurve@global:k init 2                            // Curve, -8 to 8
gamp@global:k init 0.2                            // Tone Amplitude, 0 to 1
// set initial values of fltk valuators
// value | handle

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr tables
  gwave@global:i = ftgen(0, 0, 4096, 10, 1, 1 / 2, 1 / 4, 1 / 8, 1 / 16, 1 / 32, 1 / 64, 1 / 128)
  gnote@global:k init 60                          // note number initial value
endin

opcode sspline, k, Kiii
  dur:k, istart:i, end:i, curve:i xin             // read in input arguments
  mid:i = istart + ((end - istart) / 2)           // spline mid point value
  isspline:i = ftgentmp(0, 0, 4096, -16, istart, 4096 * 0.5, curve, mid, (4096 / 2) - 1, -curve, end) // generate 's' spline
  spd:k = i(dur) / dur                            // pointer speed as a ratio (with reference to the original duration)
  ptr:k init 0                                    // pointer initial value
  kout:k = tablei:k(ptr, isspline)                // read value from table
  ptr = limit:k(ptr + ((ftlen(isspline) / (i(dur) * kr)) * spd), 0, ftlen(isspline) - 1) // increment the pointer by the required number of table points in one control cycle and limit it between first and last table point - final value will be held if pointer attempts to exceed table duration
  xout kout                                       // send value back to caller instrument
endop
instr 1                                           // instrument to trigger a new spline
  note1:i = i(gnote)                              // start value for the 's' spline about to be generated
  gnote = sspline(gdur, note1, i(gnote2), i(gcurve)) // call udo for generating 's' shaped spline
endin

instr 2                                           // interpret spline as a note number and generate a tone using the note number
  a1:a = oscili:a(gamp, cpsmidinn(gnote), gwave)  // create an oscillator
  outall a1 * 4.2                                 // send audio to output
  kprint:k = metro(10)                            // rate of checking whether to update of the fltk number box
  if kprint == 1 then                             // if a print trigger has been received...
  kchanged:k = changed(gnote)                     // ...check to see of the note spline value has changed since the last check...
  endif
endin
</CsInstruments>
<CsScore>
i "tables" 0    36
i 2        0.01 36
e
</CsScore>
</CsoundSynthesizer>
