<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-loop-oscillators-modern.csd: Five Loop Oscillators
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                                           | width | height | x | y

// buttons     on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1             // On/Off

// value display boxes   label  | width | height | x | y

// sliders                     min | max | exp | type |   disp     | width | height | x | y
gamp@global:k init 0.3             // Amplitude, 0 to 1
gfreqratio@global:k init 1         // Frequency Ratio, -2 to 2
gloop@global:k init 0              // Loop Begin Point, 0 to 1
gend@global:k init 1               // Loop End Point, 0 to 1
gphs@global:k init 0               // Initial Phase (i-rate), 0 to 1
// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x  |  y | opcode | ins | starttim | dur
gkfn@global:k init 0
gopcode@global:k init 3
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// set initial values of fltk valuators  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gft1@global:i = ftgen(0, 0, 0, 1, "Songpan.wav", 0, 0, 0) // stored stereo sound file. table size is deferred - csound calculates the size of table needed.
gft2@global:i = ftgen(0, 0, 0, 1, "AndItsAll.wav", 0, 0, 0) // stored mono sound file. table size is deferred - csound calculates the size of table needed.
instr 1
  if gOnOff=0 then                 // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                          // turn this instrument off
  endif                            // end of conditional branching
  kSwitch:k = changed(gphs, gkfn)  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                // if i-rate variable change trigger is '1'...
  reinit UPDATE                    // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  ift:i = gft1 + i(gkfn)
  amp:a = interp(gamp)             // CREATE A-RATE VERSION OF AMPLITUDE SLIDER VALUE (THIS IS DEMANDED BY lposcilsa)
  ifilelen:i = nsamp(ift)          // derive soundfile length (in samples)
  // create audio signals for all 5 opcodes
  aM1:a = lposcil(gamp, gfreqratio, gloop * ifilelen, gend * ifilelen, ift, i(gphs) * ifilelen)
  aM2:a = lposcil3(gamp, gfreqratio, gloop * ifilelen, gend * ifilelen, ift, i(gphs) * ifilelen)
  aM3:a = lposcila(amp, gfreqratio, gloop * ifilelen, gend * ifilelen, ift, i(gphs) * ifilelen)
  aL4:a, aR4:a lposcilsa amp, gfreqratio, gloop * ifilelen, gend * ifilelen, ift, i(gphs) * ifilelen
  aL5:a, aR5:a lposcilsa2 amp, gfreqratio, gloop * ifilelen, gend * ifilelen, ift, i(gphs) * ifilelen
  rireturn                         // return from reinitialisation pass to performance time passes
  // SEND THE APPROPRIATE AUDIO TO THE OUTPUTS ACCORDING TO THE 'Opcode' CHOICE MADE
  if gopcode == 0 then
  outs aM1 * 2.8, aM1 * 2.8
  elseif gopcode == 1 then
  outs aM2 * 2.8, aM2 * 2.8
  elseif gopcode == 2 then
  outs aM3 * 2.8, aM3 * 2.8
  elseif gopcode == 3 then
  outs aL4 * 2.8, aR4 * 2.8
  else
  outs aL5 * 2.8, aR5 * 2.8
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
