<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-warp-modern.csd: Warp the Formants
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label     | width | height | x | y

// borders    type | font | size | width | height | x | y

// switches                              on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                           // On/Off

// value display boxes  label | width | height | x | y

// sliders        min | max | exp | type |     disp   | width | height | x  | y
gscal@global:k init 0.75                         // Scale, 0.01 to 10
gshift@global:k init 0                           // Shift, 0 to 5000
glowest@global:k init 1                          // Lowest frequency, 1 to 20000
ggain@global:k init 0.5                          // Gain, 0 to 2
// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gcoefs@global:k init 80                          // Number of coefficients, 1 to 200
// general_text_settings   size | font |  align | red | green | blue

// flbutbank  type | numx | numy | width | height | x | y | opcode
ginput@global:k init 1
gmeth@global:k init 0
gFFTattributes@global:k init 3
// general_text_settings   size | font |  align | red | green | blue

// text boxes       type | font | size | width | height | x |  y

// text boxes          type | font | size | width | height | x |  y

// set initial values for valuators value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gFFTattributes0@global:i = ftgen(1, 0, 4, -2, 256, 128, 256, 1)
gFFTattributes1@global:i = ftgen(2, 0, 4, -2, 256, 128, 256, 1)
gFFTattributes2@global:i = ftgen(3, 0, 4, -2, 512, 128, 512, 1)
gFFTattributes3@global:i = ftgen(4, 0, 4, -2, 1024, 128, 1024, 1)
gFFTattributes4@global:i = ftgen(5, 0, 4, -2, 2048, 256, 2048, 1)
gFFTattributes5@global:i = ftgen(6, 0, 4, -2, 4096, 512, 4096, 1)
instr 1
  if gOnOff=0 then                               // IF On/Off SWITCH IS SET TO 'Off'
  turnoff                                        // turn this instrument
  endif                                          // end of conditional branching
  if ginput == 0 then                            // IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
  aL:a = diskin2:a("fox.wav", 1, 0, 1)           // the live input
  aR:a = aL                                      // set right channel to be the same as the left channel as we are using a mono input
  elseif ginput == 1 then                        // IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  aL = diskin2:a("AndItsAll.wav", 1, 0, 1)       // read a stored audio file from the hard drive
  aR = aL                                        // set right channel to be the same as the left channel as we are using a mono input
  elseif ginput == 2 then                        // IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  aL, aR diskin2 "808loop.wav", 1, 0, 1          // read a stored audio file from the hard drive
  else                                           // otherwise...
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  aL, aR diskin2 "SynthPad.wav", 1, 0, 1         // read a stored audio file from the hard drive
  endif                                          // end of 'if'...'then' branching
  kSwitch:k = changed(gFFTattributes)            // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                              // if i-rate variable change trigger is '1'...
  reinit START                                   // begin a reinitialisation pass from label 'start'
  endif                                          // end of conditional branching
START:                                           // label
  FFTsize:i = table:i(0, i(gFFTattributes) + 1)  // read FFT attribute from the appropriate function table
  overlap:i = table:i(1, i(gFFTattributes) + 1)  // read FFT attribute from the appropriate function table
  winsize:i = table:i(2, i(gFFTattributes) + 1)  // read FFT attribute from the appropriate function table
  wintype:i = table:i(3, i(gFFTattributes) + 1)  // read FFT attribute from the appropriate function table
  fsig1L:f = pvsanal(aL, FFTsize, overlap, winsize, wintype) // analyse the audio signal
  fsig1R:f = pvsanal(aR, FFTsize, overlap, winsize, wintype) // analyse the audio signal
  maxdel:i = 4                                   // VARIBALE THAT WILL BE USED TO DEFINE MAXIMUM DELAY TIME FOR pvsblur PROCESSING. THIS INFORMATION IS NEEDED FOR MEMORY ALLOCATION.
  porttime:k = linseg:k(0, 0.01, 0.05)           // create a function that ramps up quickly from zero to a held value of 0.05 that will be used to define portamento time
  scal:k = portk(gscal, porttime)                // apply portamento smoothing to the slider variable
  shift:k = portk(gshift, porttime)              // apply portamento smoothing to the slider variable
  lowest:k = portk(glowest, porttime)            // apply portamento smoothing to the slider variable
  kgain:k = portk(ggain, porttime)               // apply portamento smoothing to the slider variable
  fsig2L:f = pvswarp(fsig1L, scal, shift, lowest - 1, gmeth + 1, kgain, gcoefs) // perform spectral envelope warping on the fsig
  fsig2R:f = pvswarp(fsig1R, scal, shift, lowest - 1, gmeth + 1, kgain, gcoefs) // perform spectral envelope warping on the fsig
  // output  opcode  input
  resynL:a = pvsynth(fsig2L)                     // resynthesize the f-signal as an audio signal
  resynR:a = pvsynth(fsig2R)                     // resynthesize the f-signal as an audio signal
  outs resynL * 2, resynR * 2                    // send the resynthesized signal to the audio outputs
  rireturn                                       // return from reinitialisation pass to performance time passes
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
