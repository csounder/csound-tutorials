<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-ats-add-modern.csd: Additive Synthesis from an ATS File
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label   | width | height | x | y

// switches                                  on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                         // On/Off

// number display boxes  width | height | x | y

// sliders       min | max | exp | type | disp    |  width | height | x |  y
gptr@global:k init 0.5                         // Pointer, 0 to 1
gfmod@global:k init 0.5                        // Pitch modulation, 0.25 to 4
gspeed@global:k init 0.1                       // Speed, -2 to 2
gporttime@global:k init 0.01                   // Portamento time, 0 to 1
gRvbAmt@global:k init 0                        // Reverb amount, 0 to 1
// counters       min | max | STEP1 | STEP2 | type | width | height | pos_x | pos_y | opcode
gpartials@global:k init 30                     // Partials, 1 to 317
gpartialoffset@global:k init 8                 // P offset, 0 to 200
gpartialincr@global:k init 7                   // P increment, 1 to 200
// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
gptrmode@global:k init 1
// general_text_settings   size | font |  align | red | green | blue

// text boxes     type | font | size | width | height | x |  y

// initial values of sliders
// opcode  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 65536, 10, 1)
instr 1

  if gOnOff=0 then                             // if on/off switch is off
  turnoff                                      // turn this instrument off immediately
  endif                                        // end of this conditional branch
  porttime:k = linseg:k(0, 0.001, 1)           // ramping up function contributing to portamento time variable
  ifilelen:i = filelen("AndItsAll.ats")        // read file length of input ats analysis file
  if gptrmode=0 then                           // IF POINTER MODE SELECTION IS TO 'Pointer'...
  ptr:k = portk(gptr * ifilelen, porttime * gporttime) // define time pointer value and apply portamento smoothing
  else                                         // otherwise... (speed mode selected)
  ptr = phasor:k(gspeed / ifilelen)            // pointer created using a phasor
  ptr = ptr * ifilelen                         // phasor (0-1) rescaled according to length of original file
  endif                                        // end of this conditional branch
  kfmod:k = portk(gfmod, porttime * gporttime) // apply portamento smoothing to pitch ratio variable
  trig:k = changed(gpartials, gpartialoffset, gpartialincr) // if any of the input variables changes generate a momentary '1' at the output
  if trig=1 then                               // if an i-rate slider variable has been changed...
  reinit UPDATE                                // ...begin a re-initialization pass from the label 'update'
  endif                                        // end of this conditional branch
UPDATE:                                        // label 'update'
  sig:a = ATSadd(ptr, kfmod, "AndItsAll.ats", gsine, i(gpartials), i(gpartialoffset), i(gpartialincr)) // perform ats resynthesis
  rireturn
  RvbL:a, RvbR:a reverbsc sig, sig, 0.9, 8000  // REVERB SIGNAL CREATED USING reverbsc
  outs (sig + RvbL * gRvbAmt) * 7.3, (sig + RvbR * gRvbAmt) * 7.3
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
