<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pwm-synth-modern.csd: Pulse Width, LFO and Ladder
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label   | width | height | x | y

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gFLTK_MIDI@global:k init 0
// text boxes     type | font | size | width | height | x | y

// value display boxes   width | height | x | y

// sliders              min | max | exp | type | disp    | width | height | x | y
gcps@global:k init 100           // Frequency, 2 to 10000
gleak@global:k init 0            // Integrator leak, 0 to 1
gnyx@global:k init 0.5           // Number of Harmonics, 0 to 1
gkpw@global:k init 0.5           // Pulse width, 0 to 1
gPWMamt@global:k init 1          // PWM modulation amount, 0 to 1
gPWMspd@global:k init 0.15       // PWM modulation speed, 0.001 to 50
gMVCFcf@global:k init 12         // Moog VCF Cutoff Frequency (CC#1), 4 to 14
gMVCFres@global:k init 0.4       // Moog VCF resonance, 0 to .9
ggain@global:k init 0.5          // Output gain, 0 to 1

// counters       min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gwave@global:k init 2            // VCO waveform:, 1 to 3
gPWMwave@global:k init 0         // PWM modulation source:, 0 to 8

// text boxes      type | font | size | width | height | x | y

// kout,ihandle  FLtext "label",   imin, imax, istep, itype, iwidth, iheight, ix, iy
gAttTim@global:k init 0.01       // Attack time, 0 to 1
gAttLev@global:k init 0.9        // Attack level, 0 to 1
gDecTim@global:k init 0.1        // Decay time, 0 to 1
gSusLev@global:k init 0.1        // Sustain level, 0 to 1
gRelTim@global:k init 0.1        // Release time, 0 to 1
gRelLev@global:k init 0          // Release level, 0 to 1

// set initial values  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gsine@global:i = ftgen(0, 0, 131072, 10, 1) // audio function

instr 1                          // MIDI input instrument
  if gFLTK_MIDI=1 then           // if fltk/midi switch is set to 'fltk'...
  turnoff                        // turn this instrument off
  endif                          // end of conditional branching
  cps:i = cpsmidinn(p4)          // read cycles per second value from MIDI input
  amp:i = 1 * p5 / 127           // read in a note velocity value from the MIDI input
  // P1 | P4 | P5
  outL:a, outR:a subinstr 2, cps, amp // activate a sub-instrument
  outs outL, outR                // send audio to speakers
endin

instr 2                          // gbuzz instrument
  // MIDI input
  // output                 opcode          channel | cc.number | min | max
  MVCFcf:k = 0                   // controller 1, 0 to 1
  trig:k = changed(MVCFcf)       // IF THE VARIABLE 'kptr' CHANGES FROM ITS PREVIOUS VALUE,
  // I.E. IF THE MIDI SLIDER IS MOVED THEN THE VARIABLE ktrig WILL ASSUME THE VALUE '1', OTHERWISE IT WILL BE ZERO.
  MVCFcf = scale(MVCFcf, 14, 4)  // rescale variable
  // opcode      |   trigger | value | handle

  active1:k = active:k(1)        // sense number of active instances of instrument 1 (i.e. MIDI activated instrument)
  if gFLTK_MIDI=0 && active1=0 then // if fltk/midi switch is set to 'midi' and no MIDI notes are active...
  turnoff                        // turn this instrument
  endif                          // end of conditional branching
  if gFLTK_MIDI=1 then           // if fltk/midi switch is set to 'fltk'...
  kgain:k = ggain                // SET kamp TO FLTK SLIDER VALUE gkamp
  cps:k = gcps                   // SET FUNDEMENTAL TO FLTK SLIDER gkfund
  else                           // otherwise...
  cps = p4                       // set fundemental to received p4 received from instr 1. i.e. MIDI pitch
  kgain = p5 * ggain             // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
  endif                          // end of conditional branching

  // pitch bend
  SemitoneBendRange:i = 2        // pitch bend range in semitones (will be defined further later) - suggestion - this could be controlled by an fltk counter
  imin:i = 0                     // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333 // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0                  // PITCH BEND VARIABLE (IN oct FORMAT)
  oct:k = octcps(cps)
  cps = cpsoct(oct + bend)

  porttime:k = linseg:k(0, 0.001, 0.03)
  kpw:k = portk(gkpw, porttime)
  cps = portk(cps, porttime)
  MVCFcf = portk(gMVCFcf, porttime)

  ifn:i = gsine
  maxd:i = 1
  kSwitch:k = changed(gleak, gnyx, gwave, gPWMwave)
  if kSwitch=1 then              // if i-rate variable change trigger is '1'...
  reinit UPDATE                  // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  if i(gPWMwave) == 6 then
  PWMmod:k = randomh:k(-gPWMamt, gPWMamt, gPWMspd)
  elseif i(gPWMwave) == 7 then
  PWMmod = randomi:k(-gPWMamt, gPWMamt, gPWMspd)
  elseif i(gPWMwave) == 8 then
  PWMmod = linsegr:k(0, i(gAttTim) + 0.0001, i(gAttLev), i(gDecTim) + 0.0001, i(gSusLev), i(gRelTim) + 0.0001, i(gRelLev))
  PWMmod = PWMmod * gPWMamt
  else
  PWMmod = lfo:k(gPWMamt, gPWMspd, i(gPWMwave))
  endif
  kpw = mirror:k(kpw + ((PWMmod + gPWMamt) * 0.5), 0, 1) // reflect out of range values
  env:a = linsegr:a(0, 0.01, 1, 0.01 + i(gRelTim) + 0.0001, 0) // anti-click envelope
  sig:a = vco(ggain * env, cps, i(gwave), kpw, ifn, maxd, i(gleak), i(gnyx)) // , 0, 0
  rireturn                       // return from reinitialisation pass to performance time passes
  iscale:i = 1
  sig = moogvcf(sig, cpsoct(MVCFcf), gMVCFres, iscale)
  outs sig, sig
endin

instr 3                          // update fltk labels
  trig:k = changed(gPWMwave)
  if trig == 1 then
  reinit update
  endif
update:
  if i(gPWMwave) == 0 then
  SPWMwavename:S = "sine"
  elseif i(gPWMwave) == 1 then
  SPWMwavename = "triangle"
  elseif i(gPWMwave) == 2 then
  SPWMwavename = "square (bipolar)"
  elseif i(gPWMwave) == 3 then
  SPWMwavename = "square (unipolar)"
  elseif i(gPWMwave) == 4 then
  SPWMwavename = "sawtooth (up)"
  elseif i(gPWMwave) == 5 then
  SPWMwavename = "sawtooth (down)"
  elseif i(gPWMwave) == 6 then
  SPWMwavename = "random (samp+hold)"
  elseif i(gPWMwave) == 7 then
  SPWMwavename = "random (interp.)"
  elseif i(gPWMwave) == 8 then
  SPWMwavename = "envelope"
  endif

  rireturn

  trig2:k = changed(gwave)
  if trig2 == 1 then
  reinit update2
  endif
update2:
  if i(gwave) == 1 then
  Swavename:S = "saw"
  elseif i(gwave) == 2 then
  Swavename = "square/PWM"
  else
  Swavename = "Triangle/Saw/Ramp"
  endif

endin
</CsInstruments>
<CsScore>
i 3 0 14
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
