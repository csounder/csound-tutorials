<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-prepared-piano-modern.csd: Prepared Piano
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label       | width | height | x | y

// borders    type | font | size | width | height | x | y

// borders                                                                                                                                                  type | font | size | width | height | x | y

// text boxes      type | font | size | width | height | x | y

// buttons      on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 0       // Note On/Off(MIDI)
grattle1@global:k init 1     // On/Off
grubber1@global:k init 1     // On/Off

// value display boxes label  | width | height | x |  y

// text box input      min | max |  step | type | width | height | x | y
gposRat1@global:k init 0.6   // Position, 0 to 1
gMDRRat1@global:k init 1000  // Mass Density Ratio, 0 to 10000
gFrqRat1@global:k init 30    // Frequency, 0.1 to 1000
gLenRat1@global:k init 0.001 // Length, 0 to 1
gposRub1@global:k init 0.7   // Position, 0 to 1
gMDRRub1@global:k init 1000  // Mass Density Ratio, 0 to 10000
gFrqRub1@global:k init 40    // Frequency, 0 to 1000
gLosRub1@global:k init 1000  // Loss, 0 to 10000
// set initial values  value | handle

// sliders                     min |   max   | exp | type |   disp    | width | height | x  | y
gMuteThresh@global:k init 0.9 // Mute Thresh., 0.1 to 1
gmute@global:k init 0        // MUTE, 0 to 1

greinit@global:k init 0      // REINIT., 0 to 1

gfreqS@global:k init 100     // String Frequency (i-rate), 20 to 10000
gkD@global:k init 0          // Detuning (i-rate), 0 to 5000
gkK@global:k init 1          // Stiffness (i-rate), 1 to 1000
gT30@global:k init 12        // 30 dB Decay time (i-rate), .1 to 30
gkB@global:k init 0.002      // High Frequency Loss (i-rate), 0.0001 to 1
gmass@global:k init 1        // Hammer Mass (i-rate), 0.0001 to 10
gfreqH@global:k init 10000   // Hammer Frequency (i-rate), 20 to 40000
ginit@global:k init -0.01    // Hammer Initial Position (i-rate), 0 to 0.5
gpos@global:k init 0.09      // Hammer Position Along String (i-rate), .004 to .996
gvel@global:k init 50        // Normalised String Velocity (i-rate), 0 to 100
gsfreq@global:k init 0       // Scanning Frequency (i-rate), 0 to 100
gsspread@global:k init 0.1   // Scanning Frequency Spread (i-rate), 0 to 1
gOutGain@global:k init 0.75  // Output Gain, 0 to 1
// counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gkNS@global:k init 3         // Number of Strings, 1 to 50

// ;;;;;;;;;;;;;;;;;;boundary conditions
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gbcL@global:k init 0
gbcR@global:k init 0
// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// set initial values of fltk valuators
// value | handle

// instructions and info panel
// width | height | x | y

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
// count | position | mass density ratio of rattle/string | frequency of rattle | vertical length of the rattle/ rubber loss
grattles@global:i = ftgen(1, 0, 8, -2, 1, 0.6, 10, 100, 0.001)
grubbers@global:i = ftgen(2, 0, 8, -2, 1, 0.7, 50, 500, 1000)
instr 2
  OnTrig:k = trigger(gOnOff, 0.5, 0)
  OffTrig:k = trigger(gOnOff, 0.5, 1)
  if OnTrig == 1 then
  event "i", 1, 0, 3600, gfreqS
  endif
endin

instr 1                      // sound producing instrument
  midiflag:i = 0
  mididefault 1, midiflag
  if gOnOff == 0 && midiflag=0 then
  turnoff
  endif
  freqS:i = cpsmidinn(p4)
  kreinit:k = changed(gkD, gkK, gT30, gkB - 0.0001, gmass, gfreqH, ginit, gpos, gvel, gsfreq, gsspread, gkNS, grattle1, gposRat1, gMDRRat1, gFrqRat1, gLenRat1, grubber1, gposRub1, gMDRRub1, gFrqRub1, gLosRub1)
  trig:k = changed(kreinit)
  trig2:k = delayk(trig, 0.05)
  trig = samphold:k(trig, trig + trig2)

  if kreinit == 1 then
  reinit RESTART_PREPIANO
  endif
RESTART_PREPIANO:
  // count        |  position    | mass density ratio of rattle/string | frequency of rattle | vertical length of the rattle/ rubber loss
  grattles = ftgen(1, 0, 8, -2, i(grattle1), i(gposRat1), i(gMDRRat1), i(gFrqRat1), i(gLenRat1))
  grubbers = ftgen(2, 0, 8, -2, i(grubber1), i(gposRub1), i(gMDRRub1), i(gFrqRub1), i(gLosRub1))
  // outputs opcode  base-freq | num_of_strings | detuning | stiffness | 30 db decay time | high_frequency_loss | left_boundary_condition | right_boundary_condition | hammer_mass | hammer_frequency | hammer_initial_position | position_along_string | hammer_velocity | scanning_freq | scanning_freq_spread | rattles_function_table | rubbers_function_table
  al:a, ar:a prepiano freqS, i(gkNS), i(gkD), i(gkK), i(gT30), i(gkB), i(gbcL) + 1, i(gbcR) + 1, i(gmass), i(gfreqH), i(ginit), i(gpos), i(gvel), i(gsfreq), i(gsspread), grattles, grubbers
  env:a = linsegr:a(1, 0.1, 0)

  // EMERGENCY GATE - CUTS AUDIO OUT COMPLETELY IF prepiano STARTS TO EXPLODE ON ACCOUNT OF A PARTICULAR COMBINATION OF INPUT PARAMETERS
  krms:k = rms(al)           // scan RMS of left channel
  kgate:k = krms > i(gMuteThresh) ? 0 : 1 // gate 'on' or 'off' (1 or zero) depending on rms value
  agate:a = interp(kgate)    // interpolate to a-rate. agate will ramp from 1 to zero (or vice versa) across the duration of ksmps. This will be a bit smoother and less 'clicky' than a simple zero to 1 switch (i.e. if using 'upsamp')
  trig = changed(kgate)      // trigger for updating FLTK indicator
  rel:k = release()          // sense release
  if rel == 1 then           // always deactivate indicator when note is released
  endif
  al = al * gOutGain * env * agate
  ar = ar * gOutGain * env * agate
  outs al, ar
endin
</CsInstruments>
<CsScore>
i 2 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
