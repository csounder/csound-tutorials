<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-terrain-modern.csd: Wave Terrain
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

grvbL@global:a init 0               // initialize global audio reverb send signals
grvbR@global:a init 0               // initialize global audio reverb send signals

gKybdScaling@global:i = ftgen(0, 0, 128, 5, 1, 32, 1, 96, 0.4) // keyboard scaling which will be used to prevent excessive shrillness in the upper register for MIDI triggered notes
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 8000.0) // table for exp slider

instr 10                            // gui
  trig:k = metro(10)
  if (trig == 1) then
  // sliders
  freq:k init 0.666606              // Frequency, 0 to 1
  gfreq@global:k = tablei:k(freq, gExp1, 1)

  gkcx@global:k init 0.2            // X center, 0 to 1
  gkcy@global:k init 0.7            // Y center, 0 to 1
  gkrx@global:k init 0.3            // X radius, 0 to 5
  gkry@global:k init 0.3            // Y radius, 0 to 5
  gamp@global:k init 0.4            // Amplitude, 0 to 1
  gAtt@global:k init 1.2            // Attack time, 0.01 to 10
  gRel@global:k init 5              // Release, 0.01 to 10
  gRvbSnd@global:k init 0.5         // Reverb amount, 0 to 1
  gJitX@global:k init 0.05          // X radius jitter amount, 0 to 0.5
  gJitY@global:k init 0.05          // Y radius jitter amount, 0 to 0.5
  // X Wave
  g1_1@global:k init 1              // 1_1, 0 to 1
  g1_2@global:k init 0              // 1_2, 0 to 1
  g1_3@global:k init 0.33           // 1_3, 0 to 1
  g1_4@global:k init 0              // 1_4, 0 to 1
  g1_5@global:k init 0.2            // 1_5, 0 to 1
  g1_6@global:k init 0              // 1_6, 0 to 1
  g1_7@global:k init 0.14           // 1_7, 0 to 1
  g1_8@global:k init 0              // 1_8, 0 to 1
  g1_9@global:k init 0.11           // 1_9, 0 to 1
  g1_10@global:k init 0             // 1_10, 0 to 1
  g1_11@global:k init 0             // 1_11, 0 to 1
  g1_12@global:k init 0             // 1_12, 0 to 1
  // Y Wave
  g2_1@global:k init 1              // 2_1, 0 to 1
  g2_2@global:k init 0              // 2_2, 0 to 1
  g2_3@global:k init 0              // 2_3, 0 to 1
  g2_4@global:k init 0              // 2_4, 0 to 1
  g2_5@global:k init 0              // 2_5, 0 to 1
  g2_6@global:k init 0              // 2_6, 0 to 1
  g2_7@global:k init 0              // 2_7, 0 to 1
  g2_8@global:k init 0              // 2_8, 0 to 1
  g2_9@global:k init 0              // 2_9, 0 to 1
  g2_10@global:k init 0             // 2_10, 0 to 1
  g2_11@global:k init 0             // 2_11, 0 to 1
  g2_12@global:k init 0             // 2_12, 0 to 1
  endif
endin

instr 11                            // init

  // partial values

endin

instr 2                             // update waveforms
  trig:k = changed(g1_1, g1_2, g1_3, g1_4, g1_5, g1_6, g1_7, g1_8, g1_9, g1_10, g1_11, g1_12, g2_1, g2_2, g2_3, g2_4, g2_5, g2_6, g2_7, g2_8, g2_9, g2_10, g2_11, g2_12) // if any of the input variables change output a momentary '1' (bang)
  if trig=1 then                    // if any of the table partial amplitude sliders has been changed...
  reinit UPDATE                     // begin a reinitialization pass from label 'update'
  endif                             // end opf this conditional branch
UPDATE:                             // a label called 'update'
  // define the two GEN 10 function tables that will be used on the wave terrain synthesis
  gwave1@global:i = ftgen(1, 0, 8192, 10, i(g1_1), i(g1_2), i(g1_3), i(g1_4), i(g1_5), i(g1_6), i(g1_7), i(g1_8), i(g1_9), i(g1_10), i(g1_11), i(g1_12))
  gwave2@global:i = ftgen(2, 0, 8192, 10, i(g2_1), i(g2_2), i(g2_3), i(g2_4), i(g2_5), i(g2_6), i(g2_7), i(g2_8), i(g2_9), i(g2_10), i(g2_11), i(g2_12))
  rireturn                          // return from reinitialization pass
endin

instr 1
  iporttime:i = 0.05                // create a variable that will be used for portamento time
  kporttime:k = linseg:k(0, 0.01, iporttime) // create a variable that will be used for portamento time

  MIDIActiveValue:i = 1             // if MIDI activated
  MIDIflag:i = 0                    // if gui activated
  mididefault MIDIActiveValue, MIDIflag // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue

  if MIDIflag=1 then                // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  cps:i = cpsmidinn(p4)             // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  num:i = p4                        // read in MIDI note number (0-127) - will be used in keyboard scaling
  amp:i = 1 * p5 / 127              // read MIDI amplitude values
  freq:k = cps                      // map to MIDI note value to pitch (convert to ratio: middle c is point of unison)
  KybdScale:i = table:i(num, gKybdScaling) // read in keyboard scaling value from function table - index is derived from MIDI note number
  amp = amp * KybdScale             // apply keyboard scaling to amplitude value - this is done to prevern excessive shrillness in the upper register
  else                              // otherwise...
  freq = portk(gfreq, kporttime)    // use the gui slider value
  amp = 1                           // as there is no MIDI amplitude in an gui actuated note it will in this case be just given a value of '1'
  endif                             // end of this conditional branch

  RadEnv:k = linsegr:k(0, i(gAtt), amp, i(gRel), 0) // radius envelope

  kcx:k = portk(gkcx, kporttime)    // apply portamento smoothing to gui slider variable
  kcy:k = portk(gkcy, kporttime)    // apply portamento smoothing to gui slider variable
  krx:k = portk(gkrx, kporttime)    // apply portamento smoothing to gui slider variable
  kry:k = portk(gkry, kporttime)    // apply portamento smoothing to gui slider variable

  rxJit:k = jspline:k(gJitX, 1, 10) // jitter signal
  ryJit:k = jspline:k(gJitY, 1, 10) // jitter signal

  sigL:a = wterrain(gamp, freq, kcx, kcy, krx * RadEnv * (1 + rxJit), kry * RadEnv * (1 + ryJit), gwave1, gwave2)
  sigR:a = wterrain(gamp, -freq, kcx, kcy, krx * RadEnv * (1 + rxJit), kry * RadEnv * (1 + ryJit), gwave1, gwave2) // right channel frequency is inverted to creat a stereo effect
  sigL = dcblock(sigL)              // block DC offsets
  sigR = dcblock(sigR)              // block DC offsets

  env:a = expseg:a(0.001, 0.01, 1, 1, 1) // declicking amplitude envelope
  sigL = sigL * env                 // scale audio signal with amplitude envelope
  sigR = sigR * env                 // scale audio signal with amplitude envelope
  outs sigL, sigR                   // send audio to outputs
  grvbL = grvbL + (sigL * gRvbSnd)  // add to global audio reverb channel (left)
  grvbR = grvbR + (sigR * gRvbSnd)  // add to global audio reverb channel (right)
endin

instr 4                             // reverb
  sigL:a, sigR:a reverbsc grvbL, grvbR, 0.8, 7000
  outs sigL, sigR
  clear grvbL, grvbR                // clear global audio variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0.0 14  // GUI
i 11 0.0 0.01  // INIT

i 2 0 14  // UPDATE FUNCTION TABLES
i 4 0 14  // REVERB
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
