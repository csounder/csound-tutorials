<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pm-mod-feedback-modern.csd: Phase Modulation: Feedback on the Modulator
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// fltk interface code
// label                                                        | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                         // On/Off(MIDI)
gExit@global:k init 0                          // Exit

// value display boxes     width | height | x |  y

// min  |   max | exp | type |   disp     | width | height | x | y
gbasefreq@global:k init 100                    // Base Frequency, 20 to 20000
gindex@global:k init 3                         // Modulation Index, 0 to 100
gCarAmp@global:k init 0.842                    // Carrier Amplitude, 0 to 30000
gFBRatio@global:k init 0.2                     // Feedback Ratio, 0 to 1
// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// min | max | step | type | width | height | x  | y
gCarRatio@global:k init 1                      // , .125 to 8
gModRatio@global:k init 1                      // , .125 to 8
gPeakDev@global:k init 0                       // Peak Deviation, 0 to 10000
// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gmode@global:k init 0
// text boxes       type | font | size | width | height | x | y

// text boxes          type | font | size | width | height | x | y

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 65537, 10, 1)     // A SINE WAVE THAT CAN BE REFERENCED BY THE GLOBAL VARIABLE 'gisine'
instr 1                                        // MIDI input instrument
  if p4 == 0 then                              // if fltk/midi switch is set to 'fltk'...
  turnoff                                      // turn this instrument off
  endif                                        // end of conditional branching
  cps:i = cpsmidinn(p4)                        // read cycles per second value from MIDI input
  amp:i = p5 / 127                             // read in a note velocity value from the MIDI input
  // P1 | P4 | P5
  outL:a, outR:a subinstr 2, cps, amp          // activate a sub-instrument
  outs outL, outR                              // send audio to speakers
endin

instr 2                                        // FM instrument
  active1:k = active:k(1)                      // sense number of active instances of instrument 1 (i.e. MIDI activated instrument)
  if gOnOff=0 && active1=0 then                // if fltk/midi switch is set to 'midi' and no MIDI notes are active...
  turnoff                                      // turn this instrument
  endif                                        // end of conditional branching
  if p4 == 0 then                              // if fltk/midi switch is set to 'fltk'...
  CarAmp:k = gCarAmp                           // SET kamp TO FLTK SLIDER VALUE gkamp
  basefreq:k = gbasefreq                       // SET FUNDEMENTAL TO FLTK SLIDER gkfund
  else                                         // otherwise...
  basefreq = p4                                // set fundemental to received p4 received from instr 1. i.e. MIDI pitch
  CarAmp = p5 * gCarAmp                        // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
  endif                                        // end of conditional branching
  peakdeviation:k = gbasefreq * gindex         // calcualate the peak deviation of the modulator from the values given for base frequency and the index of modulation

  iporttime:i = 0.02                           // portamento function (will be used to smooth parameter moved by fltk widgets)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // portamento function (will be used to smooth parameter moved by fltk widgets)
  peakdeviation = portk(peakdeviation, kporttime) // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kpeakdeviation'
  index:k = portk(gindex, kporttime)           // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kindex'
  basefreq = portk(basefreq, kporttime)        // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kbasefreq'
  FBRatio:k = portk(gFBRatio, kporttime)       // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kFBratio'
  CarAmp = portk(gCarAmp, kporttime)           // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'gkCarAmp'
  AntiClick:a = linsegr:a(0, 0.001, 1, 0.01, 0) // anti click envelope
  if gmode=0 then                              // gkmode=0 ZERO SELECTS PHASE MODULATION SYNTHESIS
  aFB:a init 0                                 // create an initial value for the feedback signal
  ModPhase:a = phasor:a(basefreq * gModRatio)  // create a moving phase value that will be used to read create the modulator
  Modulator:a = tablei:a(ModPhase + aFB, gsine, 1, 0, 1) // modulator oscillator is created. note that feedback signal is added to the pointer variable
  aFB = Modulator * FBRatio                    // feedback signal updated for the next pass
  Modulator = Modulator * (index * 0.17)       // modulator rescaled
  CarrPhase:a = phasor:a(basefreq * gCarRatio) // create a moving phase value that will be used to read create the carrier
  CarrPhase = CarrPhase + Modulator            // modulator signal is added to carrier phase variable
  Carrier:a = tablei:a(CarrPhase, gsine, 1, 0, 1) // modulator oscillator is created. note that feedback signal is added to the pointer variable
  Carrier = Carrier * CarAmp * AntiClick       // carrier amplitude is rescaled
  elseif gmode=1 then                          // gkmode=1 ZERO SELECTS FM SYNTHESIS
  // output  opcode amplitude          |     frequency                         | function_table
  Modulator = oscili:a(peakdeviation, basefreq * gModRatio, gsine) // define the modulator waveform
  Carrier = oscili:a(CarAmp * AntiClick, (basefreq * gCarRatio) + Modulator, gsine) // define the carrier waveform (note how its frequency is modulated (through addition) by the audio output of the modulator waveform)
  endif
  outs Carrier, Carrier                        // send the audio output of the carrier waveform *only* to the outputs
  trig:k = metro(10)                           // create a repeating trigger signal
endin

instr 999                                      // quit
  exitnow
endin
</CsInstruments>
<CsScore>
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
