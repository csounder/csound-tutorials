<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bowed-bar-modern.csd: A Bowed Bar
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label |      width | height | x | y

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gFLTK_MIDI@global:k init 0
// text boxes     type | font | size | width | height | x | y

// buttons       on | off | type | width | height | x | y | opcode | ins | starttim | idur
gAmpLim@global:k init 1     // Amplitude Limit

// value display boxes label  | width | height | x |  y

// sliders                      min |   max  | exp | type |  disp    | width | height | x  | y
gamp@global:k init 0.3      // Amplitude, 0 to 1
gfreq@global:k init 400     // Frequency, 20 to 20000
gpos@global:k init 0.7      // Bow Position On Bar, 0 to 1
gbowpres@global:k init 3    // Bow Pressure, .1 to 5
ggain@global:k init 0.95    // Gain Of Filter, 0 to 1
gconst@global:k init 0.2    // Integration Constant, -1 to 1
gbowpos@global:k init 0     // Bow Position Affecting Velocity Trajectory, -1 to 1
glow@global:k init 20       // Lowest Frequency Required, 20 to 2000
gOutGain@global:k init 0.4  // Output Gain, 0 to 1
// counters       min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gtvel@global:k init 0       // Bow Velocity: 0=ADSR 1=Exponential, 0 to 1

// set_initial_values  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
opcode AmpLimit(sig:a, imax:i, att:i, rel:i):a
  krms:k init 0
  GainCtrl:k init 1
  if krms > imax then
  GainCtrl = limit:k(GainCtrl - att, 0, 1)
  else
  GainCtrl = limit:k(GainCtrl + rel, 0, 1)
  endif
  sig = sig * GainCtrl
  krms = rms(sig)
  xout sig
endop

instr 1                     // wgbowedbar INSTRUMENT
  MIDIActiveValue:i = 1     // if MIDI activated
  MIDIflag:i = 0            // if fltk activated
  mididefault MIDIActiveValue, MIDIflag // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
  cps:i = cpsmidinn(p4)     // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  vel:i = 0 + p5 * (1 - (0)) / 127 // read note velocity. will be within the range 0 and 1
  bend:k init 0             // PITCH BEND VARIABLE (IN oct FORMAT)
  if gFLTK_MIDI == 0 && MIDIflag == 0 then // sense fltk on/off switch & if this is not a MIDI note
  turnoff                   // turn off this instrument immediately
  endif                     // end of this conditional branch
  if MIDIflag == 1 && gFLTK_MIDI == 1 then
  turnoff
  endif
  if MIDIflag == 1 then     // if this is a MIDI activated note...
  cps = cpsmidinn(p4)
  iamp:i = 1 * p5 / 127
  freq:k = cps              // set fundemental to received p4 received from instr 1. i.e. MIDI pitch
  kamp:k = iamp * gamp      // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
  else                      // otherwise...
  kamp = gamp               // SET kamp TO FLTK SLIDER VALUE gkamp
  freq = gfreq              // SET FUNDEMENTAL TO FLTK SLIDER gkfund
  endif                     // end of this conditional branch
  kSwitch:k = changed(gconst, gtvel, gbowpos, glow)
  if kSwitch=1 then         // if i-rate variable change trigger is '1'...
  reinit UPDATE             // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  bowedbar:a = wgbowedbar(kamp, freq, gpos, gbowpres, ggain, i(gconst), i(gtvel), i(gbowpos), i(glow))
  rireturn                  // return from reinitialisation pass to performance time passes
  env:a = linsegr:a(1, 0.05, 0) // anti-click envelope
  bowedbar = bowedbar * env
  if gAmpLim == 1 then
  // input     | amp_limit | attack | release
  bowedbar = AmpLimit(bowedbar, 0.9, 0.01, 0.01)
  endif
  outs bowedbar * gOutGain, bowedbar * gOutGain
endin
</CsInstruments>
<CsScore>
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
e
</CsScore>
</CsoundSynthesizer>
