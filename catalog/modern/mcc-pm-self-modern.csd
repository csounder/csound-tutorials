<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pm-self-modern.csd: Phase Modulation: One Oscillator and Feedback
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label                                       | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                    // On/Off(MIDI)
gExit@global:k init 0                     // Exit

// value display boxes     width | height | x |  y

// min  |   max | exp | type |   disp     | width | height | x | y
gfreq@global:k init 100                   // Base Frequency, 20 to 20000
gAmp@global:k init 0.842                  // Amplitude, 0 to 30000
gFBRatio@global:k init 0.1                // Feedback Ratio, 0 to 1

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gsine@global:i = ftgen(0, 0, 65537, 10, 1) // A SINE WAVE THAT CAN BE REFERENCED BY THE GLOBAL VARIABLE 'gisine'

instr 1                                   // MIDI input instrument
  if p4 == 0 then                         // if fltk/midi switch is set to 'fltk'...
  turnoff                                 // turn this instrument off
  endif                                   // end of conditional branching
  cps:i = cpsmidinn(p4)                   // read cycles per second value from MIDI input
  amp:i = p5 / 127                        // read in a note velocity value from the MIDI input
  // P1 | P4 | P5
  outL:a, outR:a subinstr 2, cps, amp     // activate a sub-instrument
  outs outL, outR                         // send audio to speakers
endin

instr 2                                   // FM instrument
  active1:k = active:k(1)                 // sense number of active instances of instrument 1 (i.e. MIDI activated instrument)
  if gOnOff=0 && active1=0 then           // if fltk/midi switch is set to 'midi' and no MIDI notes are active...
  turnoff                                 // turn this instrument
  endif                                   // end of conditional branching
  if p4 == 0 then                         // if fltk/midi switch is set to 'fltk'...
  Amp:k = gAmp                            // SET kamp TO FLTK SLIDER VALUE gkamp
  freq:k = gfreq
  else                                    // otherwise...
  freq = p4                               // set fundemental to received p4 received from instr 1. i.e. MIDI pitch
  Amp = p5 * gAmp                         // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
  endif                                   // end of conditional branching

  iporttime:i = 0.02                      // portamento function (will be used to smooth parameter moved by fltk widgets)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // portamento function (will be used to smooth parameter moved by fltk widgets)

  freq = portk(freq, kporttime)           // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kbasefreq'
  FBRatio:k = portk(gFBRatio, kporttime)  // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kFBratio'
  Amp = portk(Amp, kporttime)             // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'gkAmp'

  aFB:a init 0                            // create an initial value for the feedback signal
  CarPhase:a = phasor:a(freq)             // create a moving phase value that will be used to read create the carrier
  Carrier:a = tablei:a(CarPhase + aFB, gsine, 1, 0, 1) // carrier oscillator is created. note that feedback signal is added to the pointer variable
  aFB = Carrier * FBRatio                 // feedback signal updated for the next pass
  AntiClick:a = linsegr:a(0, 0.001, 1, 0.01, 0) // anti click envelope
  outs Carrier * Amp * AntiClick, Carrier * Amp * AntiClick // SEND THE AUDIO OUTPUT OF THE CARRIER WAVEFORM TO THE OUTPUTS - RESCALE WITH 'gkAmp' VARIABLE
endin

instr 999
  exitnow
endin
</CsInstruments>
<CsScore>
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
