<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-multi-fx-modern.csd: A Whole Rack of Effects
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gOnOffStatus@global:i = ftgen(0, 0, 32, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0) // table that stores the on/off status of each effect 0=off 1=on
gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gWet@global:i = ftgen(0, 0, 1024, -7, 0, 512, 1, 512, 1) // rescaling function for wet level control
gDry@global:i = ftgen(0, 0, 1024, -7, 1, 512, 1, 512, 0) // rescaling function for dry level control

opcode FilePlay2, aa, Skoo                     // Credit to Joachim Heintz
  // gives stereo output regardless your soundfile is mono or stereo
  Sfil:S, kspeed:k, iskip:i, iloop:i xin
  chn:i = filenchnls(Sfil)
  if chn == 1 then
  aL:a = diskin2:a(Sfil, kspeed, iskip, iloop)
  aR:a = aL
  else
  aL, aR diskin2 Sfil, kspeed, iskip, iloop
  endif
  xout aL, aR
endop

instr 1                                        // triggered by effect on/off switches - amends on/off status table accordingly and starts the desired effect
  Status:i = table:i(p4, gOnOffStatus)         // current status
  Status = abs(Status - 1)                     // new status - swaps between zero and 1
  tablew Status, p4, gOnOffStatus              // write new status
  if Status=1 then                             // if effect is now on...
  event_i "i", p4 + 10, 0, -1                  // turn on the relelvant effect. effect number derived from p4 of button
  endif                                        // end of this conditional branch
endin

instr 2                                        // input (always on)
  gSigL@global:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  gSigR@global:a = gSigL
endin

// the effects...
instr 10                                       // volume
  // gui
  // Use VOLUMELED widget controller for effect ON/OFF light
  // Use VOLUMEOnOff widget button to Start/Stop effect (event i 1 0 0.01 0)

  Update:k = metro(10)
  if (Update == 1) then
  k1VOLUME:k init 0                            // Volume, 0 to 1

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch
  gSigL = gSigL * k1VOLUME                     // scale left channel amplitude using volume control knob
  gSigR = gSigR * k1VOLUME                     // scale right channel amplitude using volume control knob
endin

instr 11                                       // fileplay
  // gui
  // Use FILEPLAYLED widget controller for effect ON/OFF light
  // Use FILEPLAYOnOff widget button to Start/Stop effect (event i 1 0 0.01 1)

  Update:k = metro(10)
  if (Update == 1) then
  k1FILEPLAY:k init 0.38                       // File, 0 to 1
  k2FILEPLAY:k init 0.18                       // Live, 0 to 1

  Sfile_new:S = strcpy("")                     // init to empty string
  gSfile@global:S = "ClassicalGuitar.wav"      // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(gSfile)
  file:k = strcmpk(Sfile_new, Sfile_old)

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  New_file:k = changed(file)                   // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if New_file=1 then                           // if i-rate variable change trigger is '1'...
  reinit NEW_FILE                              // begin a reinitialisation pass from label 'new_file'
  endif
NEW_FILE:
  // outputs  opcode file  | speed|inskip|looping (0=off 1=on)
  FileL:a, FileR:a FilePlay2 gSfile, 1, 0, 1   // read a file from disk

  gSigL = sum:a(FileL * k1FILEPLAY, gSigL * k2FILEPLAY) // mix file player audio with live audio according to the setting of knob 1 & 2 (left channel)
  gSigR = sum:a(FileR * k1FILEPLAY, gSigR * k2FILEPLAY) // mix file player audio with live audio according to the setting of knob 1 & 2 (left channel)
endin

instr 12                                       // compressor
  // gui
  // Use COMPRESSORLED widget controller for effect ON/OFF light
  // Use COMPRESSOROnOff widget button to Start/Stop effect (event i 1 0 0.01 2)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 1.0, 128, 100.0) // table for exp slider
  Exp2:i = ftgentmp(0, 0, 129, -25, 0, 1.0, 128, 20.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1COMPRESSOR:k init 0.02                     // Compressor: Threshold, 0 to 0.05
  k2COMPRESSOR:k = 0.44                        // Compressor: Ratio, 0 to 1
  k2COMPRESSOR = tablei:k(k2COMPRESSOR, Exp1, 1)

  k3COMPRESSOR:k init 0.1869                   // Compressor: Attack, 0.01 to 0.3
  k4COMPRESSOR:k = 0.12                        // Compressor: Post gain, 0 to 1
  k4COMPRESSOR = tablei:k(k4COMPRESSOR, Exp2, 1)

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  ktrigger:k = changed(k2COMPRESSOR, k3COMPRESSOR) // ratio and attack time are i-rate so re-initialization is required in order for them to take effect
  if ktrigger=1 then                           // if a reinitializatio trigger has been received...
  reinit UPDATE                                // begin a reinitialization pass from label 'update'
  endif                                        // end of this conditional branch

UPDATE:                                        // label
  CompL:a = dam(gSigL, k1COMPRESSOR, 1 / i(k2COMPRESSOR), 1, i(k3COMPRESSOR), 0.1) // compressor (left channel)
  CompR:a = dam(gSigR, k1COMPRESSOR, 1 / i(k2COMPRESSOR), 1, i(k3COMPRESSOR), 0.1) // compressor (right channel)
  rireturn                                     // return from intialization pass
  gSigL = CompL * k4COMPRESSOR                 // redefine global audio signal with compressor output audio (left channel)
  gSigR = CompR * k4COMPRESSOR                 // redefine global audio signal with compressor output audio (right channel)
endin

instr 13                                       // envfollower
  // gui
  // Use ENVFOLLOWERLED widget controller for effect ON/OFF light
  // Use ENVFOLLOWEROnOff widget button to Start/Stop effect (event i 1 0 0.01 3)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 100.0, 128, 10000.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1ENVFOLLOWER:k init 0.79                    // Envelope follower: Sensitivity, 0 to 1
  k2ENVFOLLOWER:k = 0.67                       // Envelope follower: Frequency, 0 to 1
  k2ENVFOLLOWER = tablei:k(k2ENVFOLLOWER, Exp1, 1)
  k3ENVFOLLOWER:k init 0.722                   // Envelope follower: Resonance, 0 to 0.95

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  aFollowL:a = follow2(gSigL, 0.01, 0.05)      // amplitude following audio signal (left channel)
  aFollowR:a = follow2(gSigR, 0.01, 0.05)      // amplitude following audio signal (right channel)
  kFollowL:k = downsamp(aFollowL)              // downsample to k-rate (left channel)
  kFollowR:k = downsamp(aFollowR)              // downsample to k-rate (right channel)
  FrqL:k = k2ENVFOLLOWER + (cpsoct(kFollowL * k1ENVFOLLOWER * 150)) // create a left channel modulating frequency base on the static value created by knob 2 and the amount of dynamic envelope following governed by knob 3
  FrqR:k = k2ENVFOLLOWER + (cpsoct(kFollowR * k1ENVFOLLOWER * 150)) // create a right channel modulating frequency base on the static value created by knob 2 and the amount of dynamic envelope following governed by knob 3
  FrqL = port(FrqL, 0.05)                      // smooth control signal using portamento (left channel)
  FrqR = port(FrqR, 0.05)                      // smooth control signal using portamento (right channel)
  FrqL = limit:k(FrqL, 20, 18000)              // limit frequency range to prevent out of range frequencies (left channel)
  FrqR = limit:k(FrqR, 20, 18000)              // limit frequency range to prevent out of range frequencies (right channel)

  gSigL = moogladder(gSigL, FrqL, k3ENVFOLLOWER) // redefine global audio signal as filtered version of itself (left channel)
  gSigR = moogladder(gSigR, FrqR, k3ENVFOLLOWER) // redefine global audio signal as filtered version of itself (right channel)
endin

instr 14                                       // distortion
  // gui
  // Use DISTORTIONLED widget controller for effect ON/OFF light
  // Use DISTORTIONOnOff widget button to Start/Stop effect (event i 1 0 0.01 4)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 0.01, 128, 0.4) // table for exp slider
  Exp2:i = ftgentmp(0, 0, 129, -25, 0, 20.0, 128, 20000.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1DISTORTION:k init 0.504                    // Distortion: Level, 0 to 0.8
  k2DISTORTION:k = 0.59                        // Distortion: Drive, 0 to 1
  k2DISTORTION = tablei:k(k2DISTORTION, Exp1, 1)
  k3DISTORTION:k = 0.77                        // Distortion: Tone, 0 to 1
  k3DISTORTION = tablei:k(k3DISTORTION, Exp2, 1)

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  pregain:k = (k2DISTORTION * 100)             // define pregain from knob 2
  postgain:k = 0.5 * (((1 - k2DISTORTION) * 0.4) + 0.6) // define postgain from knob 2
  shape1:k = 0                                 // shape 1 parameter
  shape2:k = 0                                 // shape 2 parameter

  DistL:a = distort1(gSigL * 32000, pregain, postgain, shape1, shape2) // create distortion signal
  DistR:a = distort1(gSigR * 32000, pregain, postgain, shape1, shape2) // create distortion signal
  DistL = butlp(DistL / 32000, k3DISTORTION)   // lowpass filter distorted signal (left channel)
  DistR = butlp(DistR / 32000, k3DISTORTION)   // lowpass filter distorted signal (right channel)
  gSigL = DistL * k1DISTORTION                 // redefine global audio signal with distortion output audio. amplitude scaled by knob 1. (left channel)
  gSigR = DistR * k1DISTORTION                 // redefine global audio signal with distortion output audio. amplitude scaled by knob 1. (right channel)
endin

instr 15                                       // reverse
  // gui
  // Use REVERSELED widget controller for effect ON/OFF light
  // Use REVERSEOnOff widget button to Start/Stop effect (event i 1 0 0.01 5)

  Update:k = metro(10)
  if (Update == 1) then
  k1REVERSE:k init 0.453                       // Reverse time, 0.3 to 2

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  trig:k = changed(k1REVERSE)
  if trig=1 then
  reinit UPDATE
  endif

UPDATE:
  time:i = i(k1REVERSE)
  ptr:a = phasor:a(2 / time)
  ptr = ptr * time
  ienv:i = ftgentmp(0, 0, 1024, 7, 0, (1024 * 0.01), 1, (1024 * 0.98), 1, (0.01 * 1024), 0)
  aenv:a = poscil:a(1, 2 / time, ienv)
  buffer:a delayr time
  tapL:a = deltap3(ptr)
  delayw gSigL
  buffer delayr time
  tapR:a = deltap3(ptr)
  delayw gSigR
  rireturn
  gSigL = tapL * aenv
  gSigR = tapR * aenv
endin

instr 16                                       // pitch_shifter
  // gui
  // Use PITCH_SHIFTERLED widget controller for effect ON/OFF light
  // Use PITCH_SHIFTEROnOff widget button to Start/Stop effect (event i 1 0 0.01 6)

  Update:k = metro(10)
  if (Update == 1) then
  k1PITCH_SHIFTER:k init 0.82                  // Pitch shifter: Mix, 0 to 1
  k2PITCH_SHIFTER:k init -1.2                  // Pitch shifter: Pitch, -12 to 12
  k3PITCH_SHIFTER:k init -0.00166666           // Pitch shifter: Fine, -0.083333 to 0.083333
  k4PITCH_SHIFTER:k init 0.47                  // Pitch shifter: Feedback, 0 to 1

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  Wet:k = table:k(k1PITCH_SHIFTER, gWet, 1)    // RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
  Dry:k = table:k(k1PITCH_SHIFTER, gDry, 1)    // RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
  OutL:a init 0                                // INITIALIZE aOutL FOR FIRST PERFORMANCE TIME PASS
  OutR:a init 0                                // INITIALIZE aOutR FOR FIRST PERFORMANCE TIME PASS
  scal:k = octave((int(k2PITCH_SHIFTER) / 12) + k3PITCH_SHIFTER) // derive pitch scaling ratio. note that the 'coarse' pitch dial becomes stepped in semitone intervals

  fsig1L:f = pvsanal(gSigL + (OutL * k4PITCH_SHIFTER), 1024, 256, 1024, 0) // phase vocode analyse left channel
  fsig1R:f = pvsanal(gSigL + (OutR * k4PITCH_SHIFTER), 1024, 256, 2048, 0) // phase vocode analyse right channel
  fsig2L:f = pvscale(fsig1L, scal)             // rescale pitch (left channel)
  fsig2R:f = pvscale(fsig1R, scal)             // rescale pitch (right channel)

  OutL = pvsynth(fsig2L)                       // resynthesize from fsig (left channel)
  OutR = pvsynth(fsig2R)                       // resynthesize from fsig (right channel)

  gSigL = sum:a(gSigL * Dry, OutL * Wet)       // redefine global audio signal from mix of dry and wet signals (left channel)
  gSigR = sum:a(gSigR * Dry, OutR * Wet)       // redefine global audio signal from mix of dry and wet signals (right channel)
endin

instr 17                                       // freqshifter
  // gui
  // Use FREQSHIFTERLED widget controller for effect ON/OFF light
  // Use FREQSHIFTEROnOff widget button to Start/Stop effect (event i 1 0 0.01 7)

  Update:k = metro(10)
  if (Update == 1) then
  k1FREQSHIFTER:k init 1                       // Frequency shifter: Mix, 0 to 1
  k2FREQSHIFTER:k init 400                     // Frequency shifter: Frequency, -1000 to 1000
  k3FREQSHIFTER:k init -0.08                   // Frequency shifter: Mult, -1 to 1
  k4FREQSHIFTER:k init 0.3675                  // Frequency shifter: Feedback, 0 to 0.75

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  Wet:k = table:k(k1FREQSHIFTER, gWet, 1)      // RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
  Dry:k = table:k(k1FREQSHIFTER, gDry, 1)      // RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giDry
  OutL:a init 0
  OutR:a init 0
  InL:a = gSigL + (OutL * k4FREQSHIFTER)       // ADD FEEDBACK SIGNAL TO INPUT (AMOUNT OF FEEDBACK CONTROLLED BY 'Feedback Gain' SLIDER)
  InR:a = gSigR + (OutR * k4FREQSHIFTER)       // ADD FEEDBACK SIGNAL TO INPUT (AMOUNT OF FEEDBACK CONTROLLED BY 'Feedback Gain' SLIDER)

  realL:a, imagL:a hilbert InL                 // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other
  realR:a, imagR:a hilbert InR                 // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other

  porttime:k = linseg:k(0, 0.001, 0.02)
  fshift:k = portk(k2FREQSHIFTER * k3FREQSHIFTER, porttime)
  // quadrature oscillators. i.e. 90 out of phase with respect to each other
  // oututs opcode amplitude | freq. | function_table | initial_phase (optional;defaults to zero)
  sinL:a = oscili:a(1, fshift, gsine, 0)
  sinR:a = oscili:a(1, fshift, gsine, 0)
  cosL:a = oscili:a(1, fshift, gsine, 0.25)
  cosR:a = oscili:a(1, fshift, gsine, 0.25)

  // ring modulate each signal using the quadrature oscillators as modulators
  mod1L:a = realL * cosL
  mod1R:a = realR * cosR
  mod2L:a = imagL * sinL
  mod2R:a = imagR * sinR

  // upshifting output
  OutL = (mod1L - mod2L)
  OutR = (mod1R - mod2R)

  gSigL = sum:a(OutL * Wet, gSigL * Dry)
  gSigR = sum:a(OutR * Wet, gSigR * Dry)
endin

instr 18                                       // ringmodulator
  // gui
  // Use RINGMODULATORLED widget controller for effect ON/OFF light
  // Use RINGMODULATOROnOff widget button to Start/Stop effect (event i 1 0 0.01 8)

  Update:k = metro(10)
  if (Update == 1) then
  k1RINGMODULATOR:k init 0.51                  // Ring modulator: Mix, 0 to 1
  k2RINGMODULATOR:k init 1806.4                // Ring modulator: Frequency, 10 to 5000
  k3RINGMODULATOR:k init 0.36                  // Ring modulator: Envelope, 0 to 1

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  Wet:k = table:k(k1RINGMODULATOR, gWet, 1)    // RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
  Dry:k = table:k(k1RINGMODULATOR, gDry, 1)    // RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
  porttime:k = linseg:k(0, 0.001, 0.02)        // portamento variable
  ModFrq:k = portk(k2RINGMODULATOR, porttime)  // smooth variable changes
  RMSL:k = rms(gSigL)                          // follow the RMS value of the left channel
  RMSR:k = rms(gSigR)                          // follow the RMS value of the right channel
  ModFrqL:k = ModFrq + (cpsoct(RMSL * k3RINGMODULATOR * 100)) // create a left channel modulating frequency base on the static value created by knob 2 and the amount of dynamic envelope following governed by knob 3
  ModFrqR:k = ModFrq + (cpsoct(RMSR * k3RINGMODULATOR * 100)) // create a right channel modulating frequency base on the static value created by knob 2 and the amount of dynamic envelope following governed by knob 3

  ModL:a = poscil:a(1, ModFrqL, gsine)         // create ring modulating signal (left channel)
  ModR:a = poscil:a(1, ModFrqR, gsine)         // create ring modulating signal (right channel)
  gSigL = sum:a(gSigL * Dry, gSigL * ModL * Wet) // mix dry and wet signals (left channel)
  gSigR = sum:a(gSigR * Dry, gSigR * ModR * Wet) // mix dry and wet signals (right channel)
endin

instr 19                                       // phaser
  // gui
  // Use PHASERLED widget controller for effect ON/OFF light
  // Use PHASEROnOff widget button to Start/Stop effect (event i 1 0 0.01 9)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 0.01, 128, 14.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1PHASER:k = 0.33                            // Phaser: Rate, 0 to 1
  k1PHASER = tablei:k(k1PHASER, Exp1, 1)
  k2PHASER:k init 5.52                         // Phaser: Depth, 0 to 8
  k3PHASER:k init 6.9                          // Phaser: Frequency, 6 to 11
  k4PHASER:k init 0.702                        // Phaser: Feedback, 0 to 0.9

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  klfo:k = lfo:k(k2PHASER * 0.5, k1PHASER, 1)  // LFO for the phaser (triangular shape)
  gSigL = phaser1(gSigL, cpsoct((klfo + (k2PHASER * 0.5) + k3PHASER)), 8, k4PHASER) // PHASER1 is applied to the left channel
  gSigR = phaser1(gSigR, cpsoct((klfo + (k2PHASER * 0.5) + k3PHASER)), 8, k4PHASER) // PHASER1 is applied to the right channel
endin

instr 20                                       // LoFi
  // gui
  // Use LoFiLED widget controller for effect ON/OFF light
  // Use LoFiOnOff widget button to Start/Stop effect (event i 1 0 0.01 10)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 1.0, 128, 256.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1LoFi:k init 0.32                           // Low fi: Bits, 0 to 1
  k2LoFi:k = 0.73                              // Low fi: Fold, 0 to 1
  k2LoFi = tablei:k(k2LoFi, Exp1, 1)

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  values:k = pow:k(2, ((1 - k1LoFi) * 15) + 1) // RAISES 2 TO THE POWER OF kbitdepth. THE OUTPUT VALUE REPRESENTS THE NUMBER OF POSSIBLE VALUES AT THAT PARTICULAR BIT DEPTH
  k16bit:k = pow:k(2, 16)                      // raises 2 to the power of 16

  gSigL = (int((gSigL * 32768 * values) / k16bit) / 32768) * (k16bit / values) // bit depth reduce audio signal (left channel)
  gSigR = (int((gSigR * 32768 * values) / k16bit) / 32768) * (k16bit / values) // bit depth reduce audio signal (right channel)
  gSigL = fold(gSigL, k2LoFi)                  // apply sampling rate foldover (left channel)
  gSigR = fold(gSigR, k2LoFi)                  // apply sampling rate foldover (right channel)
endin

instr 21                                       // filter
  // gui
  // Use FILTERLED widget controller for effect ON/OFF light
  // Use FILTEROnOff widget button to Start/Stop effect (event i 1 0 0.01 11)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 20.0, 128, 20000.0) // table for exp slider
  Exp2:i = ftgentmp(0, 0, 129, -25, 0, 1.0, 128, 20.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1FILTER:k = 0.49                            // Filter: Highpass, 0 to 1
  k1FILTER = tablei:k(k1FILTER, Exp1, 1)
  k2FILTER:k = 0.69                            // Filter: Lowpass, 0 to 1
  k2FILTER = tablei:k(k2FILTER, Exp1, 1)
  k3FILTER:k = 0.46                            // Filter: Gain, 0 to 1
  k3FILTER = tablei:k(k3FILTER, Exp2, 1)

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  porttime:k = linseg:k(0, 0.001, 0.02)        // ramping up portamento time variable
  HPF:k = portk(k1FILTER, porttime)            // apply portamento to high-pass filter cutoff variable
  LPF:k = portk(k2FILTER, porttime)            // apply portamento to high-pass filter cutoff variable

  FiltL:a = buthp(gSigL, HPF)                  // high-pass filter global audio signal (left channel)
  FiltR:a = buthp(gSigR, HPF)                  // high-pass filter global audio signal (right channel)
  FiltL = buthp(FiltL, HPF)                    // high-pass filter audio signal from previous filter (left channel)
  FiltR = buthp(FiltR, HPF)                    // high-pass filter audio signal from previous filter (right channel)
  FiltL = butlp(FiltL, LPF)                    // low-pass filter global audio signal (left channel)
  FiltR = butlp(FiltR, LPF)                    // low-pass filter global audio signal (right channel)
  FiltL = butlp(FiltL, LPF)                    // low-pass filter audio signal from previous filter (left channel)
  FiltR = butlp(FiltR, LPF)                    // low-pass filter audio signal from previous filter (right channel)
  gSigL = FiltL * k3FILTER                     // redefine global audio left channel signal with output from last filter. rescale with gain control (left channel)
  gSigR = FiltR * k3FILTER                     // redefine global audio right channel signal with output from last filter. rescale with gain control (right channel)
endin

instr 22                                       // pantrem
  // gui
  // Use PANTREMLED widget controller for effect ON/OFF light
  // Use PANTREMOnOff widget button to Start/Stop effect (event i 1 0 0.01 12)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 0.1, 128, 50.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1PANTREM:k = 0.1                            // Pan and tremolo: Rate, 0 to 1
  k1PANTREM = tablei:k(k1PANTREM, Exp1, 1)
  k2PANTREM:k init 0.82                        // Pan and tremolo: Depth, 0 to 1
  k3PANTREM:k init 0                           // Pan tremolo
  k4PANTREM:k init 0                           // Pan and tremolo: Wave, 0 to 2: Sine | Tri | Sq

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  trig:k = changed(k4PANTREM)                  // if LFO waveform type is changed generate a momentary '1' (bang)
  if trig=1 then                               // if a 'bang' has been generated in the above line
  reinit UPDATE                                // begin a reinitialization pass from label 'update' so that LFO waveform type can be updated
  endif                                        // end of this conditional branch

UPDATE:                                        // label called update
  klfo:k = lfo:k(k2PANTREM, k1PANTREM, i(k4PANTREM)) // create an LFO
  rireturn                                     // return from reinitialization pass
  klfo = (klfo * 0.5) + 0.5                    // rescale and offset LFO so it stay within the range 0 - 1 about the value 0.5
  if k4PANTREM=2 then                          // if square wave modulation has been chosen...
  klfo = portk(klfo, 0.001)                    // smooth the wave a tiny bit to prevent clicks
  endif                                        // end of this conditional branch
  if k3PANTREM=0 then                          // pan if panning mode is chosen from button bank...
  alfo:a = interp(klfo)                        // interpolate k-rate LFO and create a-rate variable
  gSigL = gSigL * sqrt(alfo)                   // redefine global audio left channel signal with auto-panning
  gSigR = gSigR * (1 - sqrt(alfo))             // redefine global audio right channel signal with auto-panning
  elseif k3PANTREM=1 then                      // trem if tremelo mode is chosen from button bank...
  klfo = klfo + (0.5 - (k2PANTREM * 0.5))      // modify LFO at zero depth value is 1 and at max depth centre of modulation is 0.5
  alfo = interp(klfo)                          // interpolate k-rate LFO and create a-rate variable
  gSigL = gSigL * (alfo^2)                     // redefine global audio left channel signal with tremelo
  gSigR = gSigR * (alfo^2)                     // redefine global audio right channel signal with tremelo
  endif                                        // end of this conditional branch
endin

instr 23                                       // chorus
  // gui
  // Use CHORUSLED widget controller for effect ON/OFF light
  // Use CHORUSOnOff widget button to Start/Stop effect (event i 1 0 0.01 13)

  Update:k = metro(10)
  if (Update == 1) then
  k1CHORUS:k init 2.59063                      // Chorus: Rate, 0.001 to 7
  k2CHORUS:k init 5.1                          // Chorus: Depth, 0 to 10
  k3CHORUS:k init 0.315                        // Chorus: Width, 0 to 0.5

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  lfoshape:i = ftgentmp(0, 0, 131072, 19, 1, 0.5, 0, 0.5) // positive domain inly sine wave
  porttime:k = linseg:k(0, 0.001, 0.02)        // ramping up portamento variable
  kChoDepth:k = portk(k2CHORUS * 0.001, porttime) // smooth variable changes with portk
  aChoDepth:a = interp(kChoDepth)              // interpolate to create a-rate version of k-rate variable
  modL:a = osciliktp(k1CHORUS, lfoshape, 0)    // left channel LFO
  modR:a = osciliktp(k1CHORUS, lfoshape, k3CHORUS) // the phase of the right channel LFO is adjustable
  modL = (modL * aChoDepth) + 0.01             // rescale and offset LFO (left channel)
  modR = (modR * aChoDepth) + 0.01             // rescale and offset LFO (right channel)
  ChoL:a = vdelay(gSigL, modL * 1000, 1.2 * 1000) // create varying delayed / chorused signal (left channel)
  ChoR:a = vdelay(gSigR, modR * 1000, 1.2 * 1000) // create varying delayed / chorused signal (right channel)
  gSigL = sum:a(ChoL * 0.6, gSigL * 0.6)       // mix dry and wet signal (left channel)
  gSigR = sum:a(ChoR * 0.6, gSigR * 0.6)       // mix dry and wet signal (right channel)
endin

instr 24                                       // flanger
  // gui
  // Use FLANGERLED widget controller for effect ON/OFF light
  // Use FLANGEROnOff widget button to Start/Stop effect (event i 1 0 0.01 14)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 0.001, 128, 7.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1FLANGER:k = 0.52                           // Flanger: Rate, 0 to 1
  k1FLANGER = tablei:k(k1FLANGER, Exp1, 1)
  k2FLANGER:k init 7.7                         // Flanger: Depth, 0 to 10
  k3FLANGER:k init 0.991                       // Flanger: Delay, 0.1 to 10
  k4FLANGER:k init 0.693                       // Flanger: Feedback, 0 to 0.99

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  lfoshape:i = ftgentmp(0, 0, 131072, 19, 0.5, 1, 180, 1) // u-shape parabola for LFO
  porttime:k = linseg:k(0, 0.001, 0.1)         // use of an envelope value that quickly ramps up from zeron to the required value prevents variables gliding to their required values each time the instrument is started
  kdlt:k = portk(k3FLANGER * 0.001, porttime)  // PORTAMENTO IS APPLIED TO A VARIABLE. A NEW VARIABLE 'kdlt' IS CREATED.
  adlt:a = interp(kdlt)                        // A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'
  dep:k = portk(k2FLANGER * 0.001, porttime)   // PORTAMENTO IS APPLIED TO A VARIABLE. A NEW VARIABLE 'kdlt' IS CREATED.
  mod:a = oscili:a(dep, k1FLANGER, lfoshape)   // OSCILLATOR THAT MAKES USE OF THE POSITIVE DOMAIN ONLY U-SHAPE PARABOLA WITH FUNCTION TABLE NUMBER gilfoshape
  adlt = sum:a(adlt, mod)                      // static delay time and modulating delay time are summed
  delsigL:a = flanger(gSigL, adlt, k4FLANGER, 1.2) // flanger signal created (left channel)
  delsigR:a = flanger(gSigR, adlt, k4FLANGER, 1.2) // flanger signal created (right channel)
  gSigL = sum:a(gSigL * 0.5, delsigL * 0.5)    // create dry/wet mix (left channel)
  gSigR = sum:a(gSigR * 0.5, delsigR * 0.5)    // create dry/wet mix (right channel)
endin

instr 25                                       // delay
  // gui
  // Use DELAYLED widget controller for effect ON/OFF light
  // Use DELAYOnOff widget button to Start/Stop effect (event i 1 0 0.01 15)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 0.01, 128, 5.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1DELAY:k init 0.79                          // Delay: Mix, 0 to 1
  k2DELAY:k = 0.51                             // Delay: Time, 0 to 1
  k2DELAY = tablei:k(k2DELAY, Exp1, 1)
  k3DELAY:k init 0.47                          // Delay: Feedback, 0 to 1
  k4DELAY:k init 4595                          // Delay: High frequency loss, 500 to 20000

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  Wet:k = table:k(k1DELAY, gWet, 1)            // RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
  Dry:k = table:k(k1DELAY, gDry, 1)            // RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
  porttime:k = linseg:k(0, 0.001, 0.1)         // ramping up portamento time
  kTime:k = portk(k2DELAY, porttime * 3)       // apply portamento smoothing to delay time parameter
  kTone:k = portk(k4DELAY, porttime)           // apply portamento smoothing to tone parameter
  aTime:a = interp(kTime)                      // interpolate and creat a-rate version of delay time parameter
  Buffer:a delayr 5                            // read from (and initialize) buffer (left channel)
  tapL:a = deltap3(aTime)                      // tap delay buffer (left channel)
  tapL = tone(tapL, kTone)                     // low-pass filter delay tap within delay buffer (left channel)
  delayw gSigL + (tapL * k3DELAY)              // write input audio and feedback signal into delay buffer (left channel)
  Buffer delayr 5                              // read from (and initialize) buffer (right channel)
  tapR:a = deltap3(aTime)                      // tap delay buffer (left channel)
  tapR = tone(tapR, kTone)                     // low-pass filter delay tap within delay buffer (left channel)
  delayw gSigR + (tapR * k3DELAY)              // write input audio and feedback signal into delay buffer (left channel)
  gSigL = sum:a(gSigL * Dry, tapL * Wet)       // redefine global audio signal from mix of dry and wet signals (left channel)
  gSigR = sum:a(gSigR * Dry, tapR * Wet)       // redefine global audio signal from mix of dry and wet signals (right channel)
endin

instr 26                                       // reverb
  // gui
  // Use REVERBLED widget controller for effect ON/OFF light
  // Use REVERBOnOff widget button to Start/Stop effect (event i 1 0 0.01 16)

  Exp1:i = ftgentmp(0, 0, 129, -25, 0, 20.0, 128, 20000.0) // table for exp slider

  Update:k = metro(10)
  if (Update == 1) then
  k1REVERB:k init 0.51                         // Reverb: Mix, 0 to 1
  k2REVERB:k init 0.6238                       // Reverb: Size, 0.01 to 1
  k3REVERB:k = 0.81                            // Reverb: Tone, 0 to 1
  k3REVERB = tablei:k(k3REVERB, Exp1, 1)

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  Wet:k = table:k(k1REVERB, gWet, 1)           // RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
  Dry:k = table:k(k1REVERB, gDry, 1)           // RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet

  RvbL:a, RvbR:a reverbsc gSigL, gSigR, k2REVERB, k3REVERB // create stereo reverb signal
  gSigL = sum:a(gSigL * Dry, RvbL * Wet)       // redefine global audio signal from mix of dry and wet signals (left channel)
  gSigR = sum:a(gSigR * Dry, RvbR * Wet)       // redefine global audio signal from mix of dry and wet signals (right channel)
endin

instr 27                                       // equalizer
  // gui
  // Use EQUALIZERLED widget controller for effect ON/OFF light
  // Use EQUALIZEROnOff widget button to Start/Stop effect (event i 1 0 0.01 17)

  Update:k = metro(10)
  if (Update == 1) then
  k1EQUALIZER:k init 0.00000000                // Equalizer 100, 0 to 1
  k2EQUALIZER:k init 0.00000000                // Equalizer 200, 0 to 1
  k3EQUALIZER:k init 0.00000000                // Equalizer 400, 0 to 1
  k4EQUALIZER:k init 0.00000000                // Equalizer 800, 0 to 1
  k5EQUALIZER:k init 0.00000000                // Equalizer 1k6, 0 to 1
  k6EQUALIZER:k init 0.00000000                // 3k2, 0 to 1
  k7EQUALIZER:k init 0.00000000                // 6k4, 0 to 1
  k8EQUALIZER:k init 0.00000000                // Equalizer gain, 0 to 1

  endif

  Status:k = table:k(p1 - 10, gOnOffStatus)    // read effect on/off status from table
  if Status=0 then                             // if this effect has been turned off

  turnoff                                      // turn this instrument off
  endif                                        // end of this conditional branch

  iQ:i = 1                                     // q of the filters
  EQcurve:i = ftgentmp(0, 0, 4096, -16, 1 / 64, 4096, 7.9, 64) // amplitude gain curve
  GainCurve:i = ftgentmp(0, 0, 4096, -16, 0.5, 4096, 3, 4) // global gain curve

  k1:k = table:k(k1EQUALIZER, EQcurve, 1)      // rescale input 1 using the curve defined above
  k2:k = table:k(k2EQUALIZER, EQcurve, 1)      // rescale input 2 using the curve defined above
  k3:k = table:k(k3EQUALIZER, EQcurve, 1)      // rescale input 3 using the curve defined above
  k4:k = table:k(k4EQUALIZER, EQcurve, 1)      // rescale input 4 using the curve defined above
  k5:k = table:k(k5EQUALIZER, EQcurve, 1)      // rescale input 5 using the curve defined above
  k6:k = table:k(k6EQUALIZER, EQcurve, 1)      // rescale input 6 using the curve defined above
  k7:k = table:k(k7EQUALIZER, EQcurve, 1)      // rescale input 7 using the curve defined above
  k8:k = table:k(k8EQUALIZER, GainCurve, 1)    // rescale input 7 using the curve defined above

  InL:a = gSigL * 0.15 * k8                    // input signal (left channel)
  InR:a = gSigR * 0.15 * k8                    // input signal (right channel)
  a1L:a = pareq(InL, 100, k1, iQ, 1)           // low shelving filter (left channel)
  a2L:a = pareq(InL, 200, k2, iQ, 0)           // peaking filter (left channel)
  a3L:a = pareq(InL, 400, k3, iQ, 0)           // peaking filter (left channel)
  a4L:a = pareq(InL, 800, k4, iQ, 0)           // peaking filter (left channel)
  a5L:a = pareq(InL, 1600, k5, iQ, 0)          // peaking filter (left channel)
  a6L:a = pareq(InL, 3200, k6, iQ, 0)          // peaking filter (left channel)
  a7L:a = pareq(InL, 6400, k7, iQ, 2)          // high shelving filter (left channel)
  a1R:a = pareq(InR, 100, k1, iQ, 1)           // low shelving filter (right channel)
  a2R:a = pareq(InR, 200, k2, iQ, 0)           // peaking filter (right channel)
  a3R:a = pareq(InR, 400, k3, iQ, 0)           // peaking filter (right channel)
  a4R:a = pareq(InR, 800, k4, iQ, 0)           // peaking filter (right channel)
  a5R:a = pareq(InR, 1600, k5, iQ, 0)          // peaking filter (right channel)
  a6R:a = pareq(InR, 3200, k6, iQ, 0)          // peaking filter (right channel)
  a7R:a = pareq(InR, 6400, k7, iQ, 2)          // high shelving filter (right channel)

  gSigL = sum:a(a1L, a2L, a3L, a4L, a5L, a6L, a7L) // sum the filter outputs (left channel)
  gSigR = sum:a(a1R, a2R, a3R, a4R, a5R, a6R, a7R) // sum the filter outputs (right channel)
endin

instr 99                                       // output (always on)
  outs gSigL * 0.85, gSigR * 0.85              // send audio from the final active effect to the outputs
endin
</CsInstruments>
<CsScore>
i 2  0 30  // INPUT
i 99 0 30  // OUTPUT
</CsScore>
</CsoundSynthesizer>
