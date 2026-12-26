<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pitch-follow-modern.csd: The Computer Follows the Pitch
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0.2, 0.15, 0.1, 0.2, 0.1, 0.05, 0.02, 0.01)  // A RICH TONE - USED BY THE PITCH TRACKING SYNTHESIZER

// fltk interface code
// label  width | height | x | y

// switches                     on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1         // On/Off
gskip@global:k init 0          // Skip Initialisation
gmeters@global:k init 0        // Meters On/Off

// value display boxes   label | width | height | x | y

// sliders                     min   | max | exp | type |  disp   | width | height | x  | y
gupdte@global:k init 0.02      // Update Period (seconds), .001 to .1
gklo@global:k init 4           // Lower Pitch Detection Limit (oct), 4 to 14
gkhi@global:k init 9           // Upper Pitch Detection Limit (oct), 4 to 14
gdbthresh@global:k init -10    // Threshold of Detection (db), -90 to 20
gstrt@global:k init 7          // Starting Pitch of Tracker (oct), 4 to 14
gkq@global:k init 10           // Q of Filters, 0 to 50
grolloff@global:k init 0.75    // Rolloff, .001 to .99
gk_@global:k init 4            // Octave output, 4 to 12
// counters       min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gfrqs@global:k init 120        // Octave divisions, 1 to 120
gconf@global:k init 10         // Conformations, 1 to 100
gocts@global:k init 6          // Octave decimations, 1 to 100
gnptls@global:k init 5         // No of harmonics, 1 to 50
// set initial values for sliders  value | handle

// instructions and info panel                 width | height | x | y

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  if gOnOff == 0 then
  turnoff                      // turn this instrument off immediately
  endif
  sig:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  kSwitch:k = changed(gupdte, gklo, gkhi, gdbthresh, gfrqs, gconf, gstrt, gocts, gkq, gnptls, grolloff) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch == 1 then
  reinit UPDATE
  endif
UPDATE:
  // CREATE A PITCH TRACKING VARIABLE AND AN AMPLITUDE TRACKING VARIABLE USING THE 'pitch' OPCODE - IMPROVED RESULTS CAN BE ACHIEVED BY FIRST ATTENUATING THE AMPLITUDE OF THE INPUT SIGNAL, YOU WILL NOTICE THAT 'aL' IS FIRST DIVIDED BY 10
  oct:k, kamp:k pitch sig / 50, i(gupdte), i(gklo), i(gkhi), i(gdbthresh), i(gfrqs), i(gconf), i(gstrt), i(gocts), i(gkq), i(gnptls), i(grolloff), i(gskip)
  rireturn
  kamp = port(kamp, 0.01)      // smooth out discontinuities in the amplitude parameter stream
  aamp:a = interp(kamp / 500)  // recalibrate the amplitude following signal - also interpolate to create an a-rate signal to prevent clicks as the amplitude fluctuates
  sig = oscili:a(aamp, cpsoct(oct), 1) // create a synthesized tone that mimics the frequency and amplitude attributes of the input signal
  outall sig                   // send the synthesized tone to the output
  // meters
  if gmeters == 1 then
  kmetro:k = metro(ksmps)
  if kmetro == 1 then
  endif
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
