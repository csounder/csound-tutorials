<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-modmatrix-modern.csd: A Modulation Matrix
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// basic waveforms
gSine@global:i = ftgen(0, 0, 65537, 10, 1)            // sine wave
gSaw@global:i = ftgen(0, 0, 4097, 7, 1, 4096, -1)     // saw (linear)
gSoftSaw@global:i = ftgen(0, 0, 65537, 30, gSaw, 1, 10) // soft saw (only 10 first harmonics)

// modmatrix tables
gMaxNumParam@global:i = 128
gMaxNumMod@global:i = 32
gParam_In@global:i = ftgen(0, 0, gMaxNumParam, 2, 0)  // input parameters table
// output parameters table (parameter values with added modulators)
gParam_Out@global:i = ftgen(0, 0, gMaxNumParam, 2, 0)
gModulators@global:i = ftgen(0, 0, gMaxNumMod, 2, 0)  // modulators table
// modulation scaling and routing (mod matrix) table, start with empty table
gModScale@global:i = ftgen(0, 0, gMaxNumParam * gMaxNumMod, -2, 0)

// generate the modulator signals
instr 1

  // LFO1, 1.5 Hz, normalized range (0.0 to 1.0)
  LFO1:k = oscil:k(0.5, 1.5, gSine)                   // generate LFO signal
  LFO1 = LFO1 + 0.5                                   // offset

  // LFO2, 0.4 Hz, normalized range (0.0 to 1.0)
  LFO2:k = oscil:k(0.5, 0.4, gSine)                   // generate LFO signal
  LFO2 = LFO2 + 0.5                                   // offset

  // write modulators to table
  tablew LFO1, 0, gModulators
  tablew LFO2, 1, gModulators

endin

// set parameter values
instr 2

  // Here we can set the parameter values
  cps1:i = p4
  cps2:i = p5
  cutoff:i = p6

  // write parameters to table
  tablew cps1, 0, gParam_In
  tablew cps2, 1, gParam_In
  tablew cutoff, 2, gParam_In

endin

// mod matrix edit
instr 3

  // Here we can write to the modmatrix table by using tablew or tableiw

  Lfo1ToCps1:i = p4
  Lfo1ToCps2:i = p5
  Lfo1ToCutoff:i = p6
  Lfo2ToCps1:i = p7
  Lfo2ToCps2:i = p8
  Lfo2ToCutoff:i = p9

  tablew Lfo1ToCps1, 0, gModScale
  tablew Lfo1ToCps2, 1, gModScale
  tablew Lfo1ToCutoff, 2, gModScale
  tablew Lfo2ToCps1, 3, gModScale
  tablew Lfo2ToCps2, 4, gModScale
  tablew Lfo2ToCutoff, 5, gModScale

  // and set the update flag for modulator matrix
  // (must update to enable changes)
  trig:k init 1
  chnset trig, "modulatorUpdateFlag"
  trig = 0

endin

// mod matrix
instr 4

  // get the update flag
  update:k = chnget:k("modulatorUpdateFlag")

  // run the mod matrix
  num_mod:i = 2
  num_parm:i = 3
  modmatrix gParam_Out, gModulators, gParam_In, gModScale, num_mod, num_parm, update

  // and reset the update flag
  chnset 0, "modulatorUpdateFlag"                     // reset the update flag

endin

// audio generator to test values
instr 5

  // basic parameters
  amp:i = ampdbfs(-5)

  // read modulated parameters from table
  cps1:k = table:k(0, gParam_Out)
  cps2:k = table:k(1, gParam_Out)
  cutoff:k = table:k(2, gParam_Out)

  // set filter parameters
  CF_freq1:k = cps1 * cutoff
  CF_freq2:k = cps2 * cutoff
  Reso:k = 0.7
  Dist:k = 0.3

  // oscillators and filters
  a1:a = oscili:a(amp, cps1, gSoftSaw)
  a1 = lpf18(a1, CF_freq1, Reso, Dist)

  a2:a = oscili:a(amp, cps2, gSoftSaw)
  a2 = lpf18(a2, CF_freq2, Reso, Dist)

  outs a1, a2

endin
</CsInstruments>
<CsScore>
// set initial parameters
// cps1 cps2 cutoff
i 2 0 1 400 800 3

// set modmatrix values
// lfo1ToCps1 lfo1ToCps2 lfo1ToCut lfo2ToCps1 lfo2ToCps2 lfo2ToCut
i 3 0 1 40 0 -2 -50 100 3

// start "always on" instruments

i 1 0 20  // start modulators
i 4 0 20  // start mod matrix
i 5 0 20  // start audio oscillator

e
</CsScore>
</CsoundSynthesizer>
