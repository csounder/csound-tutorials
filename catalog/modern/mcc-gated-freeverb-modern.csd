<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gated-freeverb-modern.csd: Gated Reverb
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// NOTE: compress OPCODE EXPECTS AMPLITUDE VALUES IN THE RANGE -32768 TO 32767 SO DON'T USE 0dbfs=1
// fltk interface code
// label          | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                         // On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value display boxes   label  | width | height | x | y

// sliders                    min |  max | exp | type | disp         | width | height | x | y
gRoomSize@global:k init 0.9                    // Room Size, 0 to 1
gHFDamp@global:k init 0.2                      // High Frequency Damping, 0 to 1
gmix@global:k init 0.75                        // Dry/Wet Mix, 0 to 1
ggatethresh@global:k init 50                   // Gate Threshold, 0 to 90
ggaterelease@global:k init 0.001               // Gate Release Time, 0.001 to 0.5
gingain@global:k init 0                        // Live Input Gain, 0 to 1
gamp@global:k init 0.5                         // Amplitude, 0 to 1
// set_initial_values  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                                        // plays file and outputs global variables
  if gOnOff=0 then
  turnoff                                      // turn this instrument off immediately
  endif
  if ginput == 0 then                          // IF INPUT 'Drum Loop' IS SELECTED...
  gSigL@global:a, gSigR@global:a diskin2 "808loop.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else                                         // otherwise
  SigL:a = diskin2:a("fox.wav", 1, 0, 1)       // the live input
  SigR:a = SigL
  gSigL = SigL * gingain                       // SCALE USING 'Input Gain' SLIDER
  gSigR = SigR * gingain                       // SCALE USING 'Input Gain' SLIDER
  endif                                        // end of conditional branching
endin

instr 2                                        // reverb - always on
  // reverb
  denorm gSigL, gSigR                          // denormalize both channels of audio signal
  rvbL:a, rvbR:a freeverb gSigL, gSigR, gRoomSize, gHFDamp
  rireturn                                     // return to performance time passes
  // COMPRESSOR  aasig, acsig, kthresh, kloknee, khiknee, kratio, katt, krel, ilook
  compL:a = compress(rvbL, rvbL, 0, 40, 60, 10, 0.1, 0.5, 0.02) // compress reverb signal
  compR:a = compress(rvbR, rvbR, 0, 40, 60, 10, 0.1, 0.5, 0.02) // compress reverb signal
  compL = compL * 8                            // compensate for gain loss as a result of compression
  compR = compR * 8                            // compensate for gain loss as a result of compression
  // noise gate
  Mix:a = sum:a(gSigL * 0.5, gSigR * 0.5)      // create a mix of both channels of the input signal
  comp:a = compress(Mix, Mix, 0, 40, 60, 100, 0.01, 0.1, 0.02) // compress dry signal
  comp = comp * 20                             // gain compensation
  krms:k = rms(comp)                           // scan the RMS *root mean square) value of the audio
  kdb:k = dbamp(krms)                          // convert RMS to a decibel value
  kgate:k = (kdb > ggatethresh ? 1 : 0)        // define gate as 'open' (1) or 'closed' (2) according to decibel level in referenece to gate threshold define by on screen slider
  agate:a = interp(kgate)                      // covert gate signal to a-rate with interpolation
  agate = follow2(agate, 0.001, ggaterelease)  // SMOOTH GATE OPENING AND CLOSING USING follow2. NOTE THAT WE CAN DEFINE SEPARATE OPEN AND CLOSE TIMES
  gatedL:a = compL * agate                     // apply gate dynamic control to reverb sound (left channel)
  gatedR:a = compR * agate                     // apply gate dynamic control to reverb sound (right channel)
  // wet/dry mixer
  mixL:a = ntrpol:a(gSigL, gatedL, gmix)       // create a dry/wet mix between the dry and the reverberated signal
  mixR:a = ntrpol:a(gSigR, gatedR, gmix)       // create a dry/wet mix between the dry and the reverberated signal
  outs (mixL * gamp) * 6.8, (mixR * gamp) * 6.8 // send audio to outputs. scale amplitude with amplitude slider
  clear gSigL, gSigR                           // clear global audio variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 36  // INSTRUMENT 2 (GATED REVERB INSTRUMENT) PLAYS A HELD NOTE AND KEEPS REALTIME PERFORMANCE GOING FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
