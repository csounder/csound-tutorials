<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-blur-modern.csd: Blur
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label               | width | height | x | y

// borders    type | font | size | width | height | x | y

// switches                              on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                         // On/Off

// value display boxes  label | width | height | x | y

// sliders       min | max | exp | type |     disp   | width | height | x  | y
gblurtime@global:k init 0.2                    // Blur Time (seconds), 0 to 4
gOutGain@global:k init 0.7                     // Output Gain, 0 to 1
// general_text_settings   size | font |  align | red | green | blue

// flbutbank  type | numx | numy | width | height | x | y | opcode
ginput@global:k init 1
gFFTattributes@global:k init 1
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// text boxes          type | font | size | width | height | x |  y

// set initial values for valuators value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gFFTattributes0@global:i = ftgen(1, 0, 4, -2, 256, 128, 256, 1)
gFFTattributes1@global:i = ftgen(2, 0, 4, -2, 256, 128, 256, 1)
gFFTattributes2@global:i = ftgen(3, 0, 4, -2, 512, 128, 512, 1)
gFFTattributes3@global:i = ftgen(4, 0, 4, -2, 1024, 128, 1024, 1)
instr 1
  if gOnOff=0 then                             // IF On/Off SWITCH IS SET TO 'Off'
  turnoff                                      // turn this instrument
  endif                                        // end of conditional branching
  if ginput=0 then                             // IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
  gsig@global:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  elseif ginput=1 then                         // IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  gsig = diskin2:a("AndItsAll.wav", 1, 0, 1)   // read a stored audio file from the hard drive
  else                                         // if 'input' switch is not set to 'stored file' then implement the next line of code
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  gsig = diskin2:a("loop.wav", 1, 0, 1)        // read a stored audio file from the hard drive
  endif                                        // end of 'if'...'then' branching
  kSwitch:k = changed(gFFTattributes)          // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                            // if i-rate variable change trigger is '1'...
  reinit START                                 // begin a reinitialisation pass from label 'start'
  endif                                        // end of conditional branching
START:                                         // label
  FFTsize:i = table:i(0, i(gFFTattributes) + 1)
  overlap:i = table:i(1, i(gFFTattributes) + 1)
  winsize:i = table:i(2, i(gFFTattributes) + 1)
  wintype:i = table:i(3, i(gFFTattributes) + 1)
  fsig1:f = pvsanal(gsig, FFTsize, overlap, winsize, wintype) // analyse the audio signal that was created in instrument 1. output an f-signal.
  maxdel:i = 4                                 // VARIBALE THAT WILL BE USED TO DEFINE MAXIMUM DELAY TIME FOR pvsblur PROCESSING. THIS INFORMATION IS NEEDED FOR MEMORY ALLOCATION.
  fsig2:f = pvsblur(fsig1, gblurtime, maxdel)  // blur amplitude and frequency values of an f-signal
  // output  opcode  input
  aresyn:a = pvsynth(fsig2)                    // resynthesize the f-signal as an audio signal
  outs (aresyn * gOutGain) * 2.2, (aresyn * gOutGain) * 2.2 // send the rescaled, resynthesized signal to the audio outputs
  rireturn                                     // return from reinitialisation pass to performance time passes
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
