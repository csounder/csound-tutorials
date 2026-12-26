<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-risset-rhythm-modern.csd: A Rhythm That Always Gets Faster
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gExp1@global:i = ftgen(0, 0, 129, -25, 0, 0.25, 128, 4.0) // table for exp slider

gAmpWindow1@global:i = ftgen(11, 0, 131073, 9, 0.5, 1, 0) // half sine
gAmpWindow2@global:i = ftgen(12, 0, 131073, 20, 3, 1)  // bartlett (triangle)
gAmpWindow3@global:i = ftgen(13, 0, 131073, 20, 5, 1)  // blackman-harris

gLongSine@global:i = ftgen(0, 0, 131073, 9, 1200, 1, 0)

instr 1                                                // gui
  trig:k = metro(10)
  if (trig == 1) then
  // sliders
  grate@global:k init 0.009                            // Rate, -0.1 to 0.1
  GSpeed:k init 0.5                                    // Global speed, 0 to 1
  gGSpeed@global:k = tablei:k(GSpeed, gExp1, 1)

  gk1@global:k init 0.48888889                         // K1, 0 to 1
  gk2@global:k init 0.48888889                         // K2, 0 to 1
  gk3@global:k init 0.48888889                         // K3, 0 to 1
  gk4@global:k init 0.48888889                         // K4, 0 to 1
  gk5@global:k init 0.48888889                         // K5, 0 to 1
  gk6@global:k init 0.48888889                         // K6, 0 to 1
  gk7@global:k init 0.48888889                         // K7, 0 to 1
  gk8@global:k init 0.48888889                         // K8, 0 to 1

  gOutGain@global:k init 0.2                           // Output gain, 0 to 1

  // counters
  glayers@global:k init 8                              // No of layers, 2 to 8
  trig_layer:k = changed(glayers)
  schedkwhen trig_layer, 0, 0, 2, 0, 0.1               // restart instrument 2

  gSineOnOff@global:k init 0                           // Sine on off

  // menus
  gAmpWindow@global:k init 0                           // Amplitude windows, 0 to 2: Half-sine | Bartlett (triangle) | Blackman-Harris

  // audio file change / load in tables
  Sfile_new:S = strcpy("")                             // init to empty string
  Sfile:S = "MFEM.wav"                                 // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  file:k = strcmpk(Sfile_new, Sfile_old)

  gfile_new@global:k init 0
  if file != 0 then                                    // if a bang had been generated in the line above
  gfile_new = 1                                        // Flag to inform instr 1 that a new file is loaded
  reinit NEW_FILE                                      // reinitialize from label 'new_file'
  endif
NEW_FILE:
  len:i = filelen(Sfile)                               // Find length
  isr:i = filesr(Sfile)                                // Find sample rate
  samps:i = len * isr                                  // Total number of samples

  size:i = 1
LOOP:
  size = size * 2
  if (size < samps) igoto LOOP                         // Loop until isize is greater than number of samples

  gloop@global:i = ftgen(0, 0, size, 1, Sfile, 0, 0, 1) // read audio file channel 1
  endif
endin

instr 2
  layers:i = i(glayers)

  if layers < 3 then

  endif
  if layers < 4 then

  endif
  if layers < 5 then

  endif
  if layers < 6 then

  endif
  if layers < 7 then

  endif
  if layers < 8 then

  endif
endin

instr 3
  kSwitch:k = changed(gAmpWindow, glayers, gSineOnOff)

  if gfile_new == 1 || kSwitch == 1 then
  gfile_new = 0
  reinit REINIT
  endif

REINIT:
  if i(gSineOnOff) == 1 then
  ifn:i = gLongSine
  len:i = ftlen(ifn)
  else
  ifn = gloop
  len = nsamp(ifn)
  endif

  AmpWindow:i = i(gAmpWindow) + 11
  SpeedRatio:k = sr * gGSpeed / len                    // playback speed ratio based on file length and 'global speed' slider
  layers:i = i(glayers)

  update:k = metro(20)

  aout:a init 0                                        // accumulating audio variable initialised

  // create first layer
  speed1:k = phasor:k(grate)                           // phasor that traces amplitude envelope
  env1:k = tablei:k(speed1, AmpWindow, 1)              // amplitude envelope
  if update == 1 then

  endif
  ratio1:k = octave((speed1 * layers) - (layers * 0.5)) // moving playback ratio
  ptr1:a = phasor:a(ratio1 * SpeedRatio)               // phasor that traces movement through the sound file
  sig1:a = tablei:a(ptr1 * len, ifn)                   // read audio from table
  aout = aout + (sig1 * env1 * gk1)                    // add audio to accumulating audio variable

  // macro defined for all subsequent layers

  // execute macro multiple times
  speed2:k = phasor:k(grate, (2 - 1) / layers)
  env2:k = tablei:k(speed2, AmpWindow, 1)
  if update == 1 then

  endif
  ratio2:k = octave((speed2 * layers) - (layers * 0.5))
  ptr2:a = phasor:a(ratio2 * SpeedRatio)
  sig2:a = tablei:a(ptr2 * len, ifn)
  aout = aout + (sig2 * env2 * gk2)
  if glayers == 2 goto FINISH
  speed3:k = phasor:k(grate, (3 - 1) / layers)
  env3:k = tablei:k(speed3, AmpWindow, 1)
  if update == 1 then

  endif
  ratio3:k = octave((speed3 * layers) - (layers * 0.5))
  ptr3:a = phasor:a(ratio3 * SpeedRatio)
  sig3:a = tablei:a(ptr3 * len, ifn)
  aout = aout + (sig3 * env3 * gk3)
  if glayers == 3 goto FINISH
  speed4:k = phasor:k(grate, (4 - 1) / layers)
  env4:k = tablei:k(speed4, AmpWindow, 1)
  if update == 1 then

  endif
  ratio4:k = octave((speed4 * layers) - (layers * 0.5))
  ptr4:a = phasor:a(ratio4 * SpeedRatio)
  sig4:a = tablei:a(ptr4 * len, ifn)
  aout = aout + (sig4 * env4 * gk4)
  if glayers == 4 goto FINISH
  speed5:k = phasor:k(grate, (5 - 1) / layers)
  env5:k = tablei:k(speed5, AmpWindow, 1)
  if update == 1 then

  endif
  ratio5:k = octave((speed5 * layers) - (layers * 0.5))
  ptr5:a = phasor:a(ratio5 * SpeedRatio)
  sig5:a = tablei:a(ptr5 * len, ifn)
  aout = aout + (sig5 * env5 * gk5)
  if glayers == 5 goto FINISH
  speed6:k = phasor:k(grate, (6 - 1) / layers)
  env6:k = tablei:k(speed6, AmpWindow, 1)
  if update == 1 then

  endif
  ratio6:k = octave((speed6 * layers) - (layers * 0.5))
  ptr6:a = phasor:a(ratio6 * SpeedRatio)
  sig6:a = tablei:a(ptr6 * len, ifn)
  aout = aout + (sig6 * env6 * gk6)
  if glayers == 6 goto FINISH
  speed7:k = phasor:k(grate, (7 - 1) / layers)
  env7:k = tablei:k(speed7, AmpWindow, 1)
  if update == 1 then

  endif
  ratio7:k = octave((speed7 * layers) - (layers * 0.5))
  ptr7:a = phasor:a(ratio7 * SpeedRatio)
  sig7:a = tablei:a(ptr7 * len, ifn)
  aout = aout + (sig7 * env7 * gk7)
  if glayers == 7 goto FINISH
  speed8:k = phasor:k(grate, (8 - 1) / layers)
  env8:k = tablei:k(speed8, AmpWindow, 1)
  if update == 1 then

  endif
  ratio8:k = octave((speed8 * layers) - (layers * 0.5))
  ptr8:a = phasor:a(ratio8 * SpeedRatio)
  sig8:a = tablei:a(ptr8 * len, ifn)
  aout = aout + (sig8 * env8 * gk8)
  if glayers == 8 goto FINISH

FINISH:                                                // 'finish' label
  outs (aout * gOutGain) * 4.2, (aout * gOutGain) * 4.2 // send audio to outputs
  clear aout                                           // clear accumulating audio variable
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 36  // GUI
i 3 0 12
</CsScore>
</CsoundSynthesizer>
