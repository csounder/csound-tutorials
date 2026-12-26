<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-adsyn-modern.csd: Resynthesis with Oscillators
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label      | width | height | x | y

// borders    type | font | size | width | height | x | y

// switches                             on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                           // On/Off

// value display boxes  label | width | height | x | y

// sliders                  min   | max | exp | type |  disp   | width | height | x  | y
gfmod@global:k init 1                            // Rescale frequencies, 0.25 to 2
// counters       min | max | STEP1 | STEP2 | type | width | height | x |  y  | opcode
gnoscs@global:k init 256                         // No oscillators, 1 to 2048
gbinoffset@global:k init 1                       // Bin offset, 0 to 2048
gbinincr@global:k init 4                         // Bin increment, 1 to 2048
// general_text_settings   size | font |  align | red | green | blue
// button banks         type | numx | numy | width | height | x | y | opcode
gFFTattributes@global:k init 1
ginput@global:k init 1
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// text boxes          type | font | size | width | height | x |  y

// set initial values for sliders  |value | handle

// instructions and info panel               width | height | x | y

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
// tables that store FFT analysis attributes data
gFFTattributes0@global:i = ftgen(1, 0, 4, -2, 512, 256, 1024, 1)
gFFTattributes1@global:i = ftgen(2, 0, 4, -2, 1024, 256, 1024, 1)
gFFTattributes2@global:i = ftgen(3, 0, 4, -2, 2048, 256, 2048, 1)
gFFTattributes3@global:i = ftgen(4, 0, 4, -2, 4096, 256, 4096, 1)
instr 1
  if gOnOff != 0 kgoto CONTINUE                  // sense fltk on/off switch. if on, skip the next line
  turnoff                                        // turn this instrument off immediately
CONTINUE:                                        // label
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
  kSwitch:k = changed(gFFTattributes, gnoscs, gbinoffset, gbinincr) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                              // if i-rate variable is changed...
  reinit UPDATE                                  // BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
  endif                                          // end of conditional branching
UPDATE:                                          // label - begin re-initialization pass from here
  FFTsize = table:i(0, i(gFFTattributes) + 1)    // read FFT size from appropriate table
  overlap:i = table:i(1, i(gFFTattributes) + 1)  // read overlap size from appropriate table
  winsize:i = table:i(2, i(gFFTattributes) + 1)  // read window size from appropriate table
  wintype:i = table:i(3, i(gFFTattributes) + 1)  // read window type from appropriate table
  fsig1:f = pvsanal(sig, FFTsize, overlap, winsize, wintype) // analyse the audio signal. output an f-signal.
  // THE limit OPCODE IS USED TO LIMIT THE VALUE USED FOR NUMBER OF OSCILLATORS (inoscs) AS IF THIS EXCEEDS THE NUMBER OF BINS USED IN THE ORIGINAL ANALYSIS CSOUND WILL CRASH
  // THE NUMBER OF BINS IS FFTsize DIVIDED BY 2, + 1
  // BIN OFFSET (binoffset) AND BIN INCREMENT (binincr) MUST ALSO BE TAKEN INTO ACCOUNT AS THEY WILL INFLUENCE TO WHAT HIGHEST FFT BIN pvsadsyn ATTEMPTS TO READ FROM
  noscs:i = limit:i(i(gnoscs), 0, (((FFTsize * 0.5) + 1) - i(gbinoffset)) / i(gbinincr))
  aresyn:a = pvsadsyn(fsig1, noscs, gfmod, i(gbinoffset), i(gbinincr)) // RESYNTHESIZE FROM THE fsig USING pvsadsyn
  // output  opcode  input
  outs aresyn, aresyn                            // send the resynthesized signal to the audio outputs
  rireturn                                       // return to normal performance time after a re-initialization pass
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
