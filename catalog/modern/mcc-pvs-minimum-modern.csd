<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-minimum-modern.csd: Analysis and Back Again
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                 | width | height | x | y

// switches                             on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                       // On/Off

// value_display_boxes    width | height | x | y

// sliders                  min |  max | exp | type | disp    | width | height | x | y
gGain@global:k init 0.5                      // Gain, 0 to 1
// general_text_settings   size | font |  align | red | green | blue

// flbutbank  type | numx | numy | width | height | x | y | opcode
ginput@global:k init 1
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// set initial values for sliders  value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  if gOnOff=0 then                           // sense fltk on/off switch
  turnoff                                    // turn this instrument off immediately
  endif
  if ginput=1 then                           // if 'input' switch is set to 'stored file' then implement the next line of code
  // output  opcode  file_path       | speed | inskip | wraparound (1=on)
  sig:a = diskin2:a("AndItsAll.wav", 1, 0, 1) // read a stored audio file from the hard drive
  else                                       // if 'input' switch is not set to 'stored file' then implement the next line of code
  sig = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  endif
  // output  opcode  input | ifftsize | ioverlap | iwinsize | iwintype [, iformat] [, iinit]
  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)  // analyse the audio signal and create an 'f' signal (optional input arguments are omitted)
  // output  opcode  input
  aresyn:a = pvsynth(fsig)                   // resynthesize the f-signal as an audio signal
  outs aresyn * gGain, aresyn * gGain        // send the resynthesized signal to the audio outputs and rescale gain using on-screen slider
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
