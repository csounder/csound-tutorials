<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-harp-filter-modern.csd: A Harp That Rings by Itself
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gTriDist@global:i = ftgen(0, 0, 1024, 21, 3, 1)

gFilterType@global:k init 1

// a recursive udo is used to create the stack of WGUIDE1S
opcode filterstack(ain:a, freq:k, RndFactor:k, cutoff:k, LowCut:k, feedback:k, kint:k, PortTime:k, type:k, icount:i, imax:i):a // opcode definition
  // input arg names
  mix:a = a(0)
  iRnd:i = trirand:i(1)
  kRnd:k = iRnd * RndFactor
  if type == 0 then                            // if geometric mode has been chosen...
  freq2:k = freq * semitone(kint * (icount - 1) + kRnd) // define frequency for this WGUIDE1 according to the base frequency, interval and the counter (location in series)
  else                                         // otherwise must be arithmetic mode
  freq2 = (freq + (freq * (icount - 1) * kint)) * semitone(kRnd) // define frequency for this WGUIDE1 according to the base frequency, interval and the counter (location in series)
  endif                                        // end of conditional
  if abs(freq2) > sr / 3 || abs(freq2) < 20 then // if frequency is outside of a sensible range jump the creation of the WGUIDE1 altogether
  sig:a = a(0)
  else
  ramp:k = linseg:k(0, 0.001, 1)
  freq2 = portk(freq2, PortTime * ramp)
  if gFilterType == 1 then
  sig = wguide1(ain, freq2, cutoff, feedback)  // create the WGUIDE1 signal
  else
  sig = streson(ain, freq2, feedback)
  // asig butlp asig,a(kcutoff)
  sig = clfilt(sig, cutoff, 0, 2)
  endif
  if LowCut == 1 then
  sig = buthp(sig, freq2)
  sig = buthp(sig, freq2)
  endif
  endif
  if icount < imax then                        // if there are still more wguides to create in the stack...
  mix = filterstack(ain, freq, RndFactor, cutoff, LowCut, feedback, kint, PortTime, type, icount + 1, imax) // call the udo again
  endif                                        // end of conditional
skip:                                          // label - skip to here if the frequency was out of range
  xout sig + mix                               // send mix of all audio back to caller instrument
endop                                          // end of udo

instr 1
  gInSigMode@global:k init 1                   // Audio input, 1 to 4: Live | Dust | P.Noise | W.Noise
  ginput@global:k init 1                       // Frequency input, 1 to 3: Freq. | Note Number | Keyboard

  if gInSigMode == 1 then
  gsigL@global:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  gsigR@global:a = gsigL
  elseif gInSigMode == 2 then                  // &&gkinput!=1(temporaraily shelved) ; don't generate dust if 'keyboard' input is selected. It will be generated in instr 2.
  gsigL = dust2:a(0.5, 10 * randomh:k(0.5, 2, 4))
  gsigR = dust2:a(0.5, 10 * randomh:k(0.5, 2, 4))
  gsigL = tone(gsigL, cpsoct(randomh:k(4, 14, 50)))
  gsigR = tone(gsigR, cpsoct(randomh:k(4, 14, 50)))
  elseif gInSigMode == 3 then
  gsigL = pinker() * 0.2
  gsigR = pinker() * 0.2
  else
  gsigL = noise(0.2, 0)
  gsigR = noise(0.2, 0)
  endif

  porttime:k = linseg:k(0, 0.001, 0.03)

  gfreq@global:k init 150                      // Frequency, 1 to 5000
  gNoteNumber@global:k init 50                 // Note number, 10 to 110
  // gkfreq  portk  gkfreq,kporttime
  gCutoffMode@global:k init 1                  // Filter: Cutoff, 1 to 2: Fixed | Ratio
  gcutoff@global:k = 8000                      // Hertz, 20 to 22000
  gcutoff = portk(gcutoff, porttime)
  gCutoffRatio@global:k init 21                // Ratio, 1 to 60
  gfeedback@global:k = 0.99                    // Feedback, -0.99999 to 0.99999
  gfeedback = portk(gfeedback, porttime)
  ginterval@global:k init 0.25                 // Interval, -12 to 12
  // gkinterval portk  gkinterval,kporttime
  gmax@global:k init 11                        // Number, 1 to 100
  gmin@global:k init 1                         // Lowest, 1 to 100
  type:k init 2                                // Spacing, 1 to 2: Geometric | Arithmetic

  gtype@global:k = type - 1                    // combobox to 0-1
  gAtt@global:k init 0.05                      // Envelope: Attack, 0.05 to 10
  gDec@global:k init 0.05                      // Envelope: Decay, 0.05 to 2
  gRel@global:k init 15                        // Envelope: Release, 0.05 to 20
  gMix@global:k init 1                         // Mix, 0 to 1
  gamp@global:k init 0.7                       // Level, 0 to 2
  gPortamento@global:k init 0.1                // Portamento, 0.1 to 99
  gdual@global:k init 0                        // Reflect
  gLowCut@global:k init 0                      // Low cut
  gStWidth@global:k init 0                     // Width, -0.5 to 0.5
  gRndFactor@global:k init 0                   // Random, 0 to 5
  gTune@global:k = 0                           // Tune, -100 to 100
  gTune *= 0.01                                // convert from cents to semitones
  gLDiff@global:k = semitone(-gStWidth + gTune)
  gRDiff@global:k = semitone(gStWidth + gTune)
  gIterations@global:k init 1                  // Strength, 1 to 4: Single | Double | Triple | Quadruple
  gFilterType init 1                           // Filter: Type, 1 to 2: wguide1 | streson
  if changed(gCutoffMode) == 1 then
  if gCutoffMode == 1 then
  chnset "visible(1)", "cutoff_ident"
  chnset "visible(0)", "CutoffRatio_ident"
  else
  chnset "visible(0)", "cutoff_ident"
  chnset "visible(1)", "CutoffRatio_ident"
  endif
  endif

  if changed(ginput) == 1 then
  if ginput == 1 then                          // frequency
  chnset "visible(1)", "freqID0"
  chnset "visible(1)", "freqID1"
  chnset "visible(1)", "freqID2"
  chnset "visible(0)", "NNID0"
  chnset "visible(0)", "NNID1"
  chnset "visible(0)", "NNID2"
  elseif ginput == 2 then                      // note number
  chnset "visible(0)", "freqID0"
  chnset "visible(0)", "freqID1"
  chnset "visible(0)", "freqID2"
  chnset "visible(1)", "NNID0"
  chnset "visible(1)", "NNID1"
  chnset "visible(1)", "NNID2"
  else                                         // keyboard
  chnset "visible(0)", "freqID0"
  chnset "visible(0)", "freqID1"
  chnset "visible(0)", "freqID2"
  chnset "visible(0)", "NNID0"
  chnset "visible(0)", "NNID1"
  chnset "visible(0)", "NNID2"
  endif
  endif

  event_i "i", 2, 0.001, -1                    // start instr 2 at startup

  if changed(ginput) == 1 then
  if ginput < 3 then
  event "i", 2, 0, -1
  endif
  endif
endin

instr 2
  // MIDI and gui interoperability
  MIDIflag:i = 0                               // if MIDI activated = 1, non-MIDI = 0
  mididefault 1, MIDIflag                      // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH '1'

  if MIDIflag == 1 then                        // if this is a MIDI activated note...
  num:i = p4
  vel:i = 0 + p5 * (1 - (0)) / 127
  p1 = p1 + (rnd(1000) * 0.0001)
  if ginput < 3 then
  turnoff
  endif
  cps:i = cpsmidinn(p4)                        // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  freq:k init cps
  else
  if ginput == 1 then                          // frequency input
  freq = gfreq
  elseif ginput == 2 then                      // note number input
  freq = cpsmidinn(gNoteNumber)
  endif
  endif                                        // end of this conditional branch

  if trigger:k(ginput, 2.5, 0) == 1 && MIDIflag == 0 then // turnoff non-midi notes if keyboard mode is selected
  turnoff
  endif

  kRelease:k = release()

  // input signal envelope
  aenv:a = linsegr:a(0, i(gAtt), 1, i(gDec), 0)

  // generating asig within MIDI instrument seems unreliable so is shelved in the meantime...

  sigL:a = gsigL * aenv
  sigR:a = gsigR * aenv

  // derive lowpass filetr cutoff depending upon mode selection
  if gCutoffMode == 2 then
  cutoff:k = limit:k(gCutoffRatio * freq, 20, sr / 2)
  else
  cutoff = gcutoff
  endif

  // portamento time function
  PortTime:k = linseg:k(0, 0.001, 1)
  PortTime *= gPortamento

  change:k = changed(gmax, gmin, gIterations, gdual, gFilterType, gLowCut) // reiniting can also smooths interruptions and prevent very loud clicks
  if change == 1 then                          // if number of WGUIDE1S needed or the start point in the series has changed...
  reinit update                                // reinitialise the stack creation
  endif
update:                                        // reinit from here
  // call the udo. (once for each channel.)
  resL:a = filterstack(sigL, freq * gLDiff, gRndFactor, cutoff, gLowCut, gfeedback, ginterval, PortTime, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  resR:a = filterstack(sigR, freq * gRDiff, gRndFactor, cutoff, gLowCut, gfeedback, ginterval, PortTime, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  if i(gIterations) > 1 then
  resL = filterstack(resL * 0.03, freq * gLDiff, gRndFactor, cutoff, gLowCut, gfeedback, ginterval, PortTime, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  resR = filterstack(resR * 0.03, freq * gRDiff, gRndFactor, cutoff, gLowCut, gfeedback, ginterval, PortTime, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  endif
  if i(gIterations) > 2 then
  resL = filterstack(resL * 0.03, freq * gLDiff, gRndFactor, cutoff, gLowCut, gfeedback, ginterval, PortTime, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  resR = filterstack(resR * 0.03, freq * gRDiff, gRndFactor, cutoff, gLowCut, gfeedback, ginterval, PortTime, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  endif
  if i(gIterations) > 3 then
  resL = filterstack(resL * 0.03, freq * gLDiff, gRndFactor, cutoff, gLowCut, gfeedback, ginterval, PortTime, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  resR = filterstack(resR * 0.03, freq * gRDiff, gRndFactor, cutoff, gLowCut, gfeedback, ginterval, PortTime, gtype, i(gmin), i(gmax) + i(gmin) - 1)
  endif

  if i(gdual) == 1 then                        // DUAL DIRECTION WGUIDE1S SELECTED (NOTE NEGATIVE 'kinterval'
  if i(gmin) == 1 then                         // DON'T DOUBLE UP FUNDEMENTAL IF 'Lowest' IS '1'
  imin:i = i(gmin) + 1
  imax:i = i(gmax) + i(gmin) - 2
  else
  imin = i(gmin)
  imax = i(gmax) + i(gmin) - 1
  endif
  if gmin == 1 && gmax == 1 kgoto skip         // IF 'Num.wguides' AND 'Lowest' ARE BOTH '1', DON'T CREATE ANY REFLECTED WGUIDE1S AT ALL
  resL2:a = filterstack(sigL, freq * gLDiff, gRndFactor, cutoff, gLowCut, gfeedback, -ginterval, PortTime, gtype, imin, imax)
  resR2:a = filterstack(sigR, freq * gRDiff, gRndFactor, cutoff, gLowCut, gfeedback, -ginterval, PortTime, gtype, imin, imax)
  if i(gIterations) > 1 then
  resL2 = filterstack(resL2 * 0.03, freq * gLDiff, gRndFactor, cutoff, gLowCut, gfeedback, -ginterval, PortTime, gtype, imin, imax)
  resR2 = filterstack(resR2 * 0.03, freq * gRDiff, gRndFactor, cutoff, gLowCut, gfeedback, -ginterval, PortTime, gtype, imin, imax)
  endif
  if i(gIterations) > 2 then
  resL2 = filterstack(resL2 * 0.03, freq * gLDiff, gRndFactor, cutoff, gLowCut, gfeedback, -ginterval, PortTime, gtype, imin, imax)
  resR2 = filterstack(resR2 * 0.03, freq * gRDiff, gRndFactor, cutoff, gLowCut, gfeedback, -ginterval, PortTime, gtype, imin, imax)
  endif
  if i(gIterations) > 3 then
  resL2 = filterstack(resL2 * 0.03, freq * gLDiff, gRndFactor, cutoff, gLowCut, gfeedback, -ginterval, PortTime, gtype, imin, imax)
  resR2 = filterstack(resR2 * 0.03, freq * gRDiff, gRndFactor, cutoff, gLowCut, gfeedback, -ginterval, PortTime, gtype, imin, imax)
  endif
  resL += resL2
  resR += resR2
skip:
  endif
  resL = dcblock2(resL)
  resR = dcblock2(resR)
  rireturn                                     // return from reinit

  // extend release
  kenv:k = linsegr:k(1, i(gRel), 0)
  resL = resL * kenv
  resR = resR * kenv
  time:k = timeinsts()
  krms:k = rms(resL, 3)
  if krms < 0.00001 && time > 0.2 && MIDIflag == 1 then
  turnoff2 p1, 4, 0
  endif

  // wet_dry mix
  OutL:a = ntrpol:a(sigL, resL, gMix)
  OutR:a = ntrpol:a(sigR, resR, gMix)

  outs (OutL * gamp) * 0.04, (OutR * gamp) * 0.04 // SEND wguide OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
endin
</CsInstruments>
<CsScore>
i 1 0 40
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
