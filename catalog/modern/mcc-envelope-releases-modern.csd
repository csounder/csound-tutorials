<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-envelope-releases-modern.csd: linsegr and expsegr
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// display fltk values   width | height | x  | y

// knobs       min | max | exp|  type |  disp    | width | x | y
gIniLev@global:k init 0    // Ini level, 0 to 1
gAttTim@global:k init 0.3  // Attack time, 0.001 to 8
gAttLev@global:k init 1    // Attack level, 0 to 1
gDecTim@global:k init 0.3  // Decay time, 0.001 to 8
gSusLev@global:k init 0.5  // Sustain level, 0 to 1
gRelTim@global:k init 2    // Release time, 0.001 to 8
gRelLev@global:k init 0    // Release level, 0 to 1
// general_text_settings   size | font |  align | red | green | blue
// button banks    type | numx | numy | width | height | x   | y  | opcode | ins | starttim | dur
gEnvType@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes     type | font | size | width | height | x |  y

// initialise valuators  value | handle

// instructions and info panel                   width | height | x | y

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gwave@global:i = ftgen(0, 0, 4096, 10, 1, 1 / 4, 1 / 9, 1 / 16, 1 / 25, 1 / 36, 1 / 49, 1 / 64, 1 / 81) // a rich waveform
instr 1                    // simple instrument activated via a connected MIDI keyboard
  cps:i = cpsmidinn(p4)    // read in MIDI note number and convert to cycles per second value
  amp:i = 0.2 * p5 / 127   // read in MIDI velocity. rescale to the range 0 - 0.2
  LinEnv:a = linsegr:a(i(gIniLev), i(gAttTim), i(gAttLev), i(gDecTim), i(gSusLev), i(gRelTim), i(gRelLev))
  ExpEnv:a = expsegr:a(i(gIniLev) + 0.001, i(gAttTim), i(gAttLev) + 0.001, i(gDecTim), i(gSusLev) + 0.001, i(gRelTim), i(gRelLev) + 0.001) // BREAK POINT VALUES OF ZERO ARE NOT PERMITTED WITH expsegr SO AN OFFSET IS ADDED TO EACH VALUE IN CASE ITS CORRESPONDING FLTK KNOB IS SET TO ZERO
  if gEnvType=0 then       // IF linsegr TYPE IS CHOSEN FROM THE FLTK BUTTON BANK...
  env:a = LinEnv           // ...aenv ADOPTS THE SHAPE OF ENVELOPE aLinEnv
  else                     // OTHERWISE (I.E. expsegr TYPE HAS BEEN CHOSEN)
  env = ExpEnv             // ...aenv ADOPTS THE SHAPE OF ENVELOPE aExpEnv
  endif                    // end of conditional branch
  // output opcode amplitude | frequency | function_table
  sig:a = poscil:a(amp * env, cps, gwave)
  outall sig * 3           // send audio output of oscillator to the output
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
