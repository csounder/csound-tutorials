<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-track-pitch-modern.csd: A Synth Follows the Voice
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .2, .15, .1, .2, .1, .05, .02, .01)  // A RICH TONE - USED BY THE PITCH TRACKING SYNTHESIZER
Tab2@global:i = ftgen(2, 0, 131072, 10, 1)  // A SINE WAVE

instr 1                                 // gui ;(always on - see score) plays file and senses fader movement and restarts instr 2 for i-rate controllers

  klimit:k init 0
  delta:i = 0.1

  trig:k = metro(10)
  if (trig == 1) then
  gskip@global:k init 0                 // Skip

  gupdte@global:k init 0.01             // Update
  gklo@global:k init 4                  // Lower pitch detection limit oct, 4 to 14
  gkhi@global:k init 11.02              // Upper

  if gklo > gkhi - delta then
  gklo = gkhi - delta
  klimit = 1
  else
  klimit = 0
  endif

  gdbthresh@global:k init -0.46         // Threshold
  gstrt@global:k init 7                 // Starting
  gkq@global:k init 10                  // Q_Filters
  grolloff@global:k init 0.751          // Rolloff

  gfrqs@global:k init 120               // Octave divisions, 1 to 120
  gconf@global:k init 10                // Conformations, 1 to 100
  gocts@global:k init 6                 // Octave decimations, 1 to 100
  gnptls@global:k init 10               // No of harmonics, 1 to 50
  endif

  kSwitch:k = changed(gupdte, gklo, gkhi, gdbthresh, gfrqs, gconf, gstrt, gocts, gkq, gnptls, grolloff) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  // itrigger | imintim | imaxnum | iinsnum | iwhen | idur (-1 means a note of infinite duration)
  schedkwhen kSwitch, 0, 0, 2, 0, -1    // RESTART INSTRUMENT 2 WITH A SUSTAINED (HELD) NOTE WHENEVER kSwitch=1
endin

instr 2
  aL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aR:a = aL

  // CREATE A PITCH TRACKING VARIABLE AND AN AMPLITUDE TRACKING VARIABLE USING THE 'pitch' OPCODE - IMPROVED RESULTS CAN BE ACHIEVED BY FIRST ATTENUATING THE AMPLITUDE OF THE INPUT SIGNAL, YOU WILL NOTICE THAT 'aL' IS FIRST DIVIDED BY 50
  oct:k, kamp:k pitch aL / 50, i(gupdte), i(gklo), i(gkhi), i(gdbthresh), i(gfrqs), i(gconf), i(gstrt), i(gocts), i(gkq), i(gnptls), i(grolloff), i(gskip)
  kamp = port(kamp, 0.01)               // smooth out discontinuities in the amplitude parameter stream

  aamp:a = interp(kamp / 500)           // recalibrate the amplitude following signal - also interpolate to create an a-rate signal to prevent clicks as the amplitude fluctuates
  sig:a = oscili:a(aamp, cpsoct(oct), 1) // create a synthesized tone that mimics the frequency and amplitude attributes of the input signal
  outs sig, sig                         // send the stnthesized tone to the outputs
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 30  // GUI (THIS ALSO KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
