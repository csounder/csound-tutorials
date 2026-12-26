<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pitch-amdf-modern.csd: Follow the Pitch in Hertz
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  width | height | x | y

// switches                     on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                  // On/Off
gmeters@global:k init 1                 // Meters On/Off

// value display boxes   label | width | height | x | y

// sliders                     min   | max | exp | type |  disp   | width | height | x  | y
gInGain@global:k init 1                 // Input gain, 0 to 2
gGateThresh@global:k init 0.02          // Gate threshold, 0 to 0.3
gmincps@global:k init 100               // Minimum Frequency (cps), 20 to 10000
gmaxcps@global:k init 600               // Maximum Frequency (cps), 20 to 10000
ginitcps@global:k init 0                // Initial CPS, 0 to 10000
grms@global:k init 0                    // Rms, 0 to 1
gcps@global:k init 20                   // Cps, 20 to 10000
// counters      min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gmedi@global:k init 1                   // Median CPS, 0 to 111
gdowns@global:k init 1                  // Downsamp, 1 to 4
gexcps@global:k init 0                  // Analysis frequency, 0 to 1000
gRMSmedi@global:k init 1                // Median RMS, 0 to 111

// set initial values for sliders  value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gWave@global:i = ftgen(0, 0, 1024, 10, 1, 0.2, 0.15, 0.1, 0.2, 0.1, 0.05, 0.02, 0.01) // a rich tone - used by the pitch tracking synthesiser
instr 1
  if gOnOff=0 then                      // if fltk on/off switch is off...
  turnoff                               // ...turn this instrument off immediately
  endif                                 // end of this conditional branch
  aL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aL = aL * gInGain                     // rescale audio signal using input gain control
  // ;;;;;;;;audio gate
  afollow:a = follow2(aL, 0.0001, 0.03) // create a amplitude following unipolar signal
  kfollow:k = downsamp(afollow)         // downsample to create a k-rate version of the amplitude following signal
  gate:k = (kfollow < gGateThresh ? 0 : 1) // create a gate signal (either 1 or zero depending upon comparison with the threshold value
  gateport:k = port(gate, 0.01)         // smooth the opening and closing of the gate to prevent clicks
  aL = aL * gateport                    // apply the gating signal
  // CREATE A PITCH TRACKING VARIABLE AND AN AMPLITUDE TRACKING VARIABLE USING THE 'pitchamdf' OPCODE - IMPROVED RESULTS CAN BE ACHIEVED BY FIRST ATTENUATING THE AMPLITUDE OF THE INPUT SIGNAL, YOU WILL NOTICE THAT 'aL' IS FIRST DIVIDED BY 10
  kSwitch:k = changed(gmincps, gmaxcps, ginitcps, gmedi, gdowns, gexcps, gRMSmedi) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                     // if a change has been detected...
  reinit UPDATE                         // begin a reinitialisation pass beginning at label 'update'
  endif                                 // end of conditional branching
UPDATE:                                 // label
  cps:k, krms:k pitchamdf aL, i(gmincps), i(gmaxcps), i(ginitcps), i(gmedi), i(gdowns), i(gexcps), i(gRMSmedi) // track pitch and RMS
  rireturn                              // end of initialisation pass
  arms:a = interp(krms * 10)            // recalibrate the amplitude following signal upwards - also interpolate to create an a-rate signal to prevent clicks as the amplitude fluctuates
  sig:a = poscil:a(1, cps, gWave)       // create a synthesized tone that mimics the frequency and amplitude attributes of the input signal
  res:a = gain(sig, krms)
  outs res, res                         // send the synthesized tone to the outputs
  // ;;;;;;;update meters
  if gate=0 then                        // if gate is on...
  krms = 0                              // set RMS to minimum - this is to prevent erratic meter movement when gate is on
  cps = 20                              // set CPS to minimum - this is to prevent erratic meter movement when gate is on
  endif                                 // end of conditional branching
  if gmeters == 1 then
  ktrigger:k = metro(ksmps)             // update rate for meters

  endif
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 PLAYS A NOTE FOR 1 HOUR (THIS ALSO KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
