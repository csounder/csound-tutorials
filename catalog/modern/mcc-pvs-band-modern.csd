<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-band-modern.csd: A Bandpass in the Spectrum
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4, -2, 512, 256, 1024, 1)
Tab2@global:i = ftgen(2, 0, 4, -2, 1024, 256, 1024, 1)
Tab3@global:i = ftgen(3, 0, 4, -2, 2048, 256, 2048, 1)
Tab4@global:i = ftgen(4, 0, 4, -2, 4096, 256, 4096, 1)

// fltk interface code
// label      | width | height | x | y

// borders    type | font | size | width | height | x | y

// switches                             on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                           // On/Off

// value display boxes  label | width | height | x | y

// sliders                  min   | max | exp | type |   disp   | width | height | x  | y
glowcut@global:k init 500                        // Low Cut, 20 to 20000
glowfull@global:k init 550                       // Low Full, 20 to 20000
ghighcut@global:k init 1000                      // High Cut, 20 to 20000
ghighfull@global:k init 900                      // High Full, 20 to 20000
gtype@global:k init 0                            // Curve Type, -5 to 5
// general_text_settings   size | font |  align | red | green | blue

// button banks         type | numx | numy | width | height | x | y | opcode
ginput@global:k init 1
gFFTattributes@global:k init 1
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// text boxes          type | font | size | width | height | x |  y

// set initial values for sliders  |value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  if gOnOff=0 then                               // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                        // turn this instrument off
  endif                                          // end of conditional branching
  kSwitch:k = changed(gFFTattributes)            // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                              // if i-rate variable is changed...
  reinit UPDATE                                  // BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
  endif                                          // end of conditional branching
UPDATE:                                          // label
  if ginput=0 then                               // IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
  sig:a = diskin2:a("fox.wav", 1, 0, 1)          // the live input
  elseif ginput=1 then                           // IF 'INPUT' SWITCH IS SET TO 'Songpan' THEN IMPLEMENT THE NEXT LINE OF CODE
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  sig, aR:a diskin2 "Songpan.wav", 1, 0, 1       // read a stored audio file from the hard drive
  else                                           // if 'input' switch is not set to 'stored file' then implement the next line of code
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  sig = diskin2:a("loop.wav", 1, 0, 1)           // read a stored audio file from the hard drive
  endif                                          // end of 'if'...'then' branching
  FFTsize:i = table:i(0, i(gFFTattributes) + 1)  // read FFT size from appropriate table
  overlap:i = table:i(1, i(gFFTattributes) + 1)  // read overlap size from appropriate table
  winsize:i = table:i(2, i(gFFTattributes) + 1)  // read window size from appropriate table
  wintype:i = table:i(3, i(gFFTattributes) + 1)  // read window type from appropriate table
  fsig1:f = pvsanal(sig, FFTsize, overlap, winsize, wintype) // analyse the audio signal. output an f-signal.
  fsig2:f = pvsbandp(fsig1, glowcut, glowfull, ghighfull, ghighcut, gtype) // PERFORM fsig BAND PASS FILTERING
  // output  opcode  input
  aresyn:a = pvsynth(fsig2)                      // resynthesize the f-signal as an audio signal
  outs aresyn, aresyn                            // send the resynthesized signal to the audio outputs
  rireturn
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
