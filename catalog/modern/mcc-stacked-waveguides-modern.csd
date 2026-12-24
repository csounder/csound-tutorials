<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-stacked-waveguides-modern.csd: Up to a Hundred Waveguides
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label          | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                   // On/Off(MIDI)
gdual@global:k init 0                    // Dual

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
gtype@global:k init 1

// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value display boxes   label  | width | height | x | y

// sliders                    min   | max | exp | type |  disp     | width | height | x   | y
gfreq@global:k init 150                  // Frequency, 20 to 10000
gcutoff@global:k init 8000               // LPF Cutoff Frequency, 20 to 20000
gfeedback@global:k init 0.99             // Feedback, -0.999 to 0.999
ginterval@global:k init 0.25             // Interval, -12 to 12
gHPF@global:k init 20                    // Highpass Filter, 20 to sr/2
gLPF@global:k init sr / 2                // Lowpass Filter, 20 to sr/2
gAtt@global:k init 0.05                  // Attack Time, 0.05 to 10
gRel@global:k init 2                     // Release Time, 0.05 to 10
gamp@global:k init 0.05                  // Output Amplitude Scaling, 0.0001 to 1
gingain@global:k init 0                  // Live Input Gain, 0 to 1

// counters             min | max | STEP1 | STEP2 | type | width | height |  x | y  | opcode
gmax@global:k init 14                    // Num. wguide1s, 1 to 100
gmin@global:k init 1                     // Lowest, 1 to 100
ginterval init 0.25                      // Interval, -24 to 24

// set initial values of fltk valuators
// value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

// a recursive udo is used to create the stack of WGUIDE1S
opcode wguide1stack(ain:a, freq:k, cutoff:k, feedback:k, kint:k, type:k, icount:i, imax:i):a // opcode definition
  // input arg names
  mix:a = a(0)
  if type == 0 then                      // if geometric mode has been chosen...
  freq2:k = freq * semitone(kint * (icount - 1)) // define frequency for this WGUIDE1 according to the base frequency, interval and the counter (location in series)
  else                                   // otherwise must be arithmetic mode
  freq2 = freq + (freq * (icount - 1) * kint) // define frequency for this WGUIDE1 according to the base frequency, interval and the counter (location in series)
  endif                                  // end of conditional
  if abs(freq2) > sr / 3 || abs(freq2) < 20 then // if frequency is outside of a sensible range jump the creation of the WGUIDE1 altogether
  sig:a = a(0)
  else
  sig = wguide1(ain, freq2, cutoff, feedback) // create the WGUIDE1 signal
  endif
  if icount < imax then                  // if there are still more wguides to create in the stack...
  icount = icount + 1                    // increment counter then....
  mix = wguide1stack(ain, freq, cutoff, feedback, kint, type, icount, imax) // call the udo again
  endif                                  // end of conditional
skip:                                    // label - skip to here if the frequency was out of range
  xout sig + mix                         // send mix of all audio back to caller instrument
endop                                    // end of udo

instr 2
  if ginput == 0 then                    // IF INPUT 'Seashore' IS SELECTED...
  gsigL@global:a, gsigR@global:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  elseif ginput == 1 then                // IF INPUT 'Live' IS SELECTED...
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL
  gsigL = sigL * gingain                 // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * gingain                 // SCALE USING 'Input Gain' SLIDER ;END OF CONDITIONAL BRANCHING
  else                                   // otherwise...
  kint:k = random:k(0.02, 0.4)           // interval between impulses is randomised
  a1:a = mpulse(4, kint)                 // generate impulses
  cfoct:k = randomi:k(6, 12, 2)          // generate random values for filter cutoff frequency (oct format)
  a1 = butlp(a1, cpsoct(cfoct))          // lowpass filter stream of clicks
  dlyL:k = randomh:k(1, 10, 4)           // random delay times for left and right channels
  dlyR:k = randomh:k(1, 10, 4)
  gsigL = vdelay(a1, dlyL, 10)           // delay impulse to create left channel audio
  gsigR = vdelay(a1, dlyR, 10)           // delay impulse to create right channel audio
  endif

  porttime:k = linseg:k(0, 0.01, 0.1)    // ramping up from zero version of portamento time variable

  HPF:k = portk(gHPF, porttime)
  gsigL = buthp(gsigL, HPF)
  gsigR = buthp(gsigR, HPF)

  LPF:k = portk(gLPF, porttime)
  gsigL = butlp(gsigL, LPF)
  gsigR = butlp(gsigR, LPF)
endin

instr 1
  porttime:k = linseg:k(0, 0.01, 0.1)    // ramping up from zero version of portamento time variable

  MIDIActiveValue:i = 1                  // if MIDI activated
  iMIDIflag:i = (p4 > 0 ? 1 : 0)         // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220) // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches

  kMIDIflag:k init iMIDIflag

  if gOnOff=0 && kMIDIflag=0 then        // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                                // turnoff this instrument immediately
  endif                                  // endi of this conditional branch

  if kMIDIflag=1 then                    // if this is a MIDI activated note...
  freq:k = cps                           // map MIDI note value to WGUIDE1 frequency
  else                                   // otherwise...
  freq = portk(gfreq, porttime)          // smooth variable changes with portk
  endif                                  // end of this conditional branch

  Attack:a = expsega(0.001, i(gAtt), 1, 1, 1)
  krelease:k = release()                 // sense if we are in a release stage - this will be used to mute the input to allow the sound to die away naturally
  krelease = portk(krelease, porttime)
  aRelease:a = interp((1 - krelease))
  InputEnv:a = Attack * aRelease

  interval:k = portk(ginterval, porttime)
  change:k = changed(gmax, gmin)         // if valuators that define the number of WGUIDE1S needed or the start point in the series change generate a momentary impulse
  if change == 1 then                    // if number of WGUIDE1S needed or the start point in the series has changed...
  reinit update                          // reinitialise the stack creation
  endif
update:                                  // reinit from here
  // call the udo. (once for each channel.)
  resL:a = wguide1stack(gsigL * InputEnv, freq, gcutoff, gfeedback, interval, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  resR:a = wguide1stack(gsigR * InputEnv, freq, gcutoff, gfeedback, interval, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  if gdual == 1 then                     // DUAL DIRECTION WGUIDE1S SELECTED (NOTE NEGATIVE 'kinterval'
  if i(gmin) == 1 then                   // DON'T DOUBLE UP FUNDEMENTAL IF 'Lowest' IS '1'
  imin:i = i(gmin) + 1
  imax:i = i(gmax) + i(gmin) - 2
  else
  imin = i(gmin)
  imax = i(gmax) + i(gmin) - 1
  endif
  if gmin == 1 && gmax == 1 kgoto skip   // IF 'Num.wguides' AND 'Lowest' ARE BOTH '1', DON'T CREATE ANY REFLECTED WGUIDE1S AT ALL
  resL = wguide1stack(gsigL * InputEnv, freq, gcutoff, gfeedback, -interval, gtype, imin, imax)
  resR = wguide1stack(gsigR * InputEnv, freq, gcutoff, gfeedback, -interval, gtype, imin, imax)
skip:
  endif
  rireturn                               // return from reinit

  env:a = expsegr:a(1, i(gRel), 0.0001)  // create amplitude envelope
  outs resL * gamp * env, resR * gamp * env // SEND wguide OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
endin
</CsInstruments>
<CsScore>
i 2 0 36  // INPUT SOUND (ALWAYS ON)
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
