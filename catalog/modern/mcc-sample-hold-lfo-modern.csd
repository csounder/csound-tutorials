<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-sample-hold-lfo-modern.csd: Sample and Hold an LFO
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// label               | width | height | x | y

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// switches                                   on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                     // Note On/Off
gEnvOnOff@global:k init 1                  // Envelope On/Off

// value display boxes label  | width | height | x |  y

// sliders                    min | max | exp | type |   disp   | width | height | x  | y
ggain@global:k init 0.7                    // Output Gain, 0 to 1
gSHrate@global:k init 5                    // Sample and Hold Trigger Rate, 0.1 to 50
gLFOrate@global:k init 0.5                 // LFO Rate, 0.01 to 10
gLFOrange@global:k init 2                  // LFO Range, 0.01 to 4
gLFOoffset@global:k init 7                 // LFO Offset, 5 to 11
gEnvDur@global:k init 0.8                  // Envelope Duration, 0.05 to 3

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gSourceType@global:k init 2
gSound@global:k init 0
// general_text_settings   size | font | align | red | green | blue

// text boxes     type | font | size | width | height | x  | y

// set initial values of fltk valuators
// value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

gsine@global:i = ftgen(0, 0, 65536, 10, 1)

instr 1                                    // sample and hold note sequencer
  if gOnOff=0 then                         // if on/off switch is 'off'...
  turnoff                                  // turn off this instrument
  endif                                    // end of conditional branch
  // make various settings based on LFO type choice
  if gSourceType=0 then
  LFOtype:k = 0                            // sine wave
  elseif gSourceType=1 then
  LFOtype = 1                              // triangle
  elseif gSourceType=2 then
  LFOtype = 5                              // sawtooth down (unipolar)
  elseif gSourceType=3 then
  LFOtype = 4                              // sawtooth up (unipolar)
  endif
  if gSourceType=4 then
  aoct:a = noise(gLFOrange, 0)             // noise waveform
  else
  trig:k = changed(LFOtype)                // generate a 'bang' trigger (momentary '1') if LFO type selection is changed
  if trig=1 then                           // if 'bang' is received...
  reinit RESTART_LFO                       // begin a reinitialisation pass beginning from label 'restart_lfo'
  endif                                    // end of conditional branch
RESTART_LFO:                               // label
  aoct = lfo:a(gLFOrange, gLFOrate, i(LFOtype)) // LFO generates frequency values for oscillator
  rireturn                                 // return from reinitialisation pass
  if gSourceType=2 || gSourceType=3 then   // SAWTOOTH WAVEFORMS WITH lfo OPCODE ARE UNIPOLAR. WE WILL RE-RANGE LFO OUTPUT SO THAT IT IS BI-POLAR IF EITHER OF THESE TYPES HAS BEEN SELECTED
  aoct = (aoct * 2) - gLFOrange            // re-range LFO
  endif                                    // end of conditional branch
  endif                                    // end of conditional branch
  gate:k = metro(gSHrate)                  // train of gate triggers to be used by sample and hold mechanism
  if gEnvOnOff=1 then                      // if 'envelope' option has been selected...
  // also restart a percussive envelope whenever a gate trigger is received to articulate changes in pitch in the oscillator
  if gate=1 then                           // if trigger is received (i.e. = 1)...
  reinit RESTART_ENVELOPE                  // re-initialise from label 'restart_envelope'
  endif                                    // end of conditional branch
RESTART_ENVELOPE:                          // a label
  env:a = expseg:a(0.001, 0.01, 1, i(gEnvDur), 0.0001) // percussive type amplitude envelope
  rireturn                                 // return from re-initialisation pass to normal performance passes
  env = tone(env, 500)                     // smooth amplitude envelope a little (to remove clicks whenever an envelope is interrupted by a re-initialisation)
  else                                     // otherwise...
  env = 1                                  // amplitude is a constant (no envelope)
  endif                                    // end of conditional branch
  aoct = samphold:a(aoct + gLFOoffset, gate) // apply sample-and-hold to the LFO generated frequency values (and add an offset)

  // a simple sine wave sonification
  if gSound == 0 then
  sig:a = poscil:a(0.7 * env * ggain, cpsoct(aoct), gsine) // audio oscillator
  outs sig, sig                            // send audio to outputs

  // a more complex synth sonification
  else
  koct:k = downsamp(aoct)                  // NEED TO DOWNSAMPLE TO K-RATE FOR vco2
  sig = vco2(0.4 * ggain, cpsoct(koct))    // create a VCO sawtooth oscillator
  cfbas:k = rspline:k(7, 12, 0.05, 0.2)    // filter freq. base value
  envdep:k = rspline:k(0, 2, 0.1, 0.5)     // filter freq. envelope depth
  cfenv:k = loopseg(gSHrate, 0, 0, envdep, 1, 0) // filter freq. envelope
  res:k = rspline:k(0.4, 0.85, 0.05, 0.2)  // filter resonance
  dist:k = rspline:k(0, 10, 0.1, 0.2)      // filter distortion
  filt:a = lpf18(sig, cpsoct(cfenv + cfbas), res, dist) // filter the sawtooth audio
  sig = balance(filt, sig)                 // balance the signal to prevent large variations in amplitude when distortion or resonance are high
  sig = sig * env                          // apply the amplitude envelope
  timL:a = rspline:a(10, 100, 0.01, 0.1)   // left channel delay time
  timR:a = rspline:a(10, 100, 0.01, 0.1)   // right channel delay time
  aL:a = vdelay(sig, timL, 1000)           // create left channel delay
  aR:a = vdelay(sig, timR, 1000)           // create right channel delay
  RvTim:k = rspline:k(0.5, 0.9, 0.05, 0.2) // reverb time
  RvMix:k = rspline:k(0, 1, 0.03, 0.09)    // reverb mix
  RvL:a, RvR:a reverbsc aL, aR, 0.5, 8000  // stereo reverb signal created
  outs aL + RvL * RvMix, aR + RvR * RvMix  // send audio to ouput
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
