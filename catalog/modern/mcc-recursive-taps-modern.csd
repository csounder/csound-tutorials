<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-recursive-taps-modern.csd: Thirty Taps with a Recursive UDO
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label     | width | height | x | y
// counters       min | max | STEP1 | STEP2 | type | width | height | x  | y | opcode
gNTaps@global:k init 30                                  // No of taps, 1 to 128
// borders    type | font | size | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | dur
gFiltOnOff@global:k init 1                               // Filter: On

// value display boxes    width | height |  x  |  y

// sliders                   min  | max | exp | type |   disp    | width | height | x | y
gTotTime@global:k init 2.5                               // Total time, 0.1 to 10
gTimeCurve@global:k init -3                              // Time curve, -8 to 8
gAmpEnv@global:k init 0.3                                // Amplitude: Envelope, 0 to 1
gAmpCurve@global:k init -3                               // Amplitude: Curve, -8 to 8
gLPFEnv@global:k init 0.15                               // Filter: Lowpass envelope, 0 to 1
gLPFCurve@global:k init -3                               // Filter: Lowpass curve, -8 to 8
gLPFOffset@global:k init 20                              // Filter: Lowpass offset, 0 to 20
gLPFRes@global:k init 0.5                                // Filter: Lowpass resonance, 0 to 0.9
gPanDep@global:k init 0.5                                // Pan depth, 0 to 1
gDryGain@global:k init 0                                 // Dry gain, 0 to 1
gDelaysGain@global:k init 1                              // Delays gain, 0 to 1
gInGain@global:k init 0.5                                // Input gain, 0 to 1
// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// set initial values of fltk valuators

// instructions and info panel
// text boxes            type | font | size | width | height | x |  y

// end of fltk interface code
gaIn@global:a init 0                                     // input signal
// technique of iteration within a udo was inspired by steven yi's article in summer 2006 csound journal - thanks steven!
// udos
opcode delaytap(LPFRes:k, TimeTable:i, AmpTable:i, LPFTable:i, taps:i, ipan:i, icount:i):(a, a) // define udo. no outputs (audio is written to ZAK space). one k-rate input, six i-rate inputs.
  // name input arguments
  time:i = tablei:i((icount - 1) / taps, TimeTable, 1)   // READ DELAY TIME OF CURRENT TAP FROM FUNCTION TABLE WITH TABLE NUMBER iTimeTable (CREATED IN INSTR 3)
  amp:i = table:i((icount - 1) / taps, AmpTable, 1)      // READ AMPLITUDE OF CURRENT TAP FROM FUNCTION TABLE WITH TABLE NUMBER iAmpTable (CREATED IN INSTR 3)
  // prints "Count%d Time%5.2f Amp%5.2f\\n", icount, itime, iamp ;PRINTING LINE - USE FOR CHECKING AND TROUBLE SHOOTING
  a1:a = deltap(time)                                    // create delay tap
  if gFiltOnOff == 0 goto SKIP
  LPFoct:i = tablei:i((icount - 1) / taps, LPFTable, 1)  // READ FILTER CUTOFF OF CURRENT TAP FROM FUNCTION TABLE WITH TABLE NUMBER iLPFTable (CREATED IN INSTR 3)
  a1 = moogvcf(a1, cpsoct(LPFoct), LPFRes)               // apply resonant lowpass filter
SKIP:
  ipan = abs(ipan - 1)                                   // pan position alternating between left and right
  a1, a2:a pan2 a1 * 2, ((ipan * gPanDep) + (0.5 * (1 - gPanDep))) // PANNING APPLIED USING pan2 OPCODE, DEPTH OF PANNING EFFECT IS DEFINED BY 'Pan Depth' SLIDER
  icount = icount + 1                                    // increment tap counter
  if icount <= taps then                                 // CHECK IF WE ARE ON THE FINAL TAP, IF NOT, CALL delaytap UDO AGAIN
  a1mix:a, a2mix:a delaytap LPFRes, TimeTable, AmpTable, LPFTable, taps, ipan, icount // CALL delaytap UDO
  endif                                                  // end of conditional branching
  xout a1 * amp + a1mix, (a2 * amp) + a2mix              // send audio back to caller instrument
endop
instr 1                                                  // generate note events for input signal
  if ginput=0 then
  dur:k = random:k(0.01, 0.1)                            // note duration slightly randomised
  trig:k = metro(1 / (gTotTime + 0.5))                   // note event trigger is timed to occur once every delay cycle
  schedkwhen trig, 0, 0, 2, 0, dur                       // trigger note event in instrument 2
  else
  a1:a = diskin2:a("fox.wav", 1, 0, 1)                   // the live input
  gaIn = gaIn + a1 * gInGain                             // mix into global input audio signal
  endif
endin

instr 2                                                  // input signal - a short 'blip' sound
  env:a = expsega(1, p3, 0.001)                          // percussive type amplitude envelope
  oct:i = random:i(6, 12)                                // oscillator pitch (oct format) slightly randomised
  a1:a = pinkish(1)                                      // pink noise
  cfoct:i = random:i(8, 13)                              // generate a random cutoff frequency for upcomimg low-pass filter
  a1 = butlp(a1, cpsoct(cfoct))                          // filter audio signal
  gaIn = gaIn + a1 * env                                 // mix into global input audio signal
endin

instr 3                                                  // (always on - see score) plays file and senses fader movement and restarts instr 2 for i-rate controllers
  trig:k = changed(gNTaps, gTotTime, gTimeCurve, gAmpEnv, gAmpCurve, gLPFEnv, gLPFCurve, gLPFOffset) // IF ANY OF THE LISTED K-RATE VARIABLES ARE CHANGED PART OF THIS INSTRUMENT GENERATE A MOMENTARY 1 VALUE IN THE OUTPUT ktrig
  if trig=1 then                                         // IF ktrig=1 ...
  reinit RESTART                                         // reinitialise from label 'restart'
  endif                                                  // end of conditional branching
RESTART:                                                 // label
  // generate table of delay times
  TimeTable:i = ftgen(1, 0, 4096, -16, 1 / kr, 4096, i(gTimeCurve), i(gTotTime)) // TABLE OF DELAY TIMES DEFINES AS A UUSER DEFINABLE CURVE (DELAY OFFSET IS 1/kr)
  // generate table of amplitudes
  AmpStart:i = (1 - i(gAmpEnv)) * 2                      // AMPLITUDE ENVELOPE START VALUE DEFINED WITH RESPECT TO gkAmpEnv CONTROL
  AmpStart = limit:i(AmpStart, 0, 1)                     // limit values between 0 and 1
  AmpEnd:i = i(gAmpEnv) * 2                              // AMPLITUDE ENVELOPE END VALUE DEFINED WITH RESPECT TO gkAmpEnv CONTROL
  AmpEnd = limit:i(AmpEnd, 0, 1)                         // limit values between 0 and 1
  AmpTable:i = ftgen(2, 0, 4096, -16, AmpStart, 4096, i(gAmpCurve), AmpEnd) // define amplitude envelope that will be applied over the entire delay cycle
  if gFiltOnOff == 0 goto SKIP
  // generate table of filter cutoff values
  LPFStart:i = ((1 - i(gLPFEnv)) * i(gLPFOffset)) + 4    // LOW-PASS FILTER ENVELOPE START VALUE DEFINED WITH RESPECT TO gkLPFEnv CONTROL
  LPFStart = limit:i(LPFStart, 4, 14)                    // limit values between 4 and 14
  LPFEnd:i = (i(gLPFEnv) * i(gLPFOffset)) + 4            // LOW-PASS FILTER ENVELOPE END VALUE DEFINED WITH RESPECT TO gkLPFEnv CONTROL
  LPFEnd = limit:i(LPFEnd, 4, 14)                        // limit values between 4 and 14
  LPFTable:i = ftgen(3, 0, 4096, -16, LPFStart, 4096, i(gLPFCurve), LPFEnd) // define low-pass filter envelope that will be applied over the entire delay cycle
SKIP:
  icount:i = 1                                           // delay tap counter is initialised
  ipan:i = 0                                             // ipan VARIABLE IS DEFINED
  buffer:a delayr i(gTotTime)                            // define entire delay buffer
  aL:a, aR:a delaytap gLPFRes, TimeTable, AmpTable, LPFTable, i(gNTaps), ipan, icount // CALL UDO delaytap
  delayw gaIn                                            // write audio into delay buffer
  rireturn                                               // return from initialisation pass
  dry:a = delay(gaIn, 1 / kr)                            // delay input signal to align dry signal with first delay tap
  outs (aL * gDelaysGain) + (dry * gDryGain), (aR * gDelaysGain) + (dry * gDryGain) // send audio to outputs
  clear gaIn
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 INPUT
i 3 0 36  // INSTRUMENT 2 CREATES DELAYS
</CsScore>
</CsoundSynthesizer>
