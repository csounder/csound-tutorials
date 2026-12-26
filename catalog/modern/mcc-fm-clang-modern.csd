<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fm-clang-modern.csd: FM Clang
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)       // a sine wave. used by the lfos.

gdetuning@global:i = ftgen(0, 0, 128, 21, 1, 1) // random array used for fixing unique detune values for each note
gDryMap@global:i = ftgen(0, 0, 4096, 7, 1, 2048, 1, 2048, 0) // dry mixer control mapping
gWetMap@global:i = ftgen(0, 0, 4096, 7, 0, 2048, 1, 2048, 1) // wet mixer control mapping
gSendL@global:a, gSendR@global:a init 0         // initialise variable used for sending audio between instruments
gImp@global:i = ftgen(0, 0, 4097, 9, 0.5, 1, 0) // shape for the hammer inpulse
gstereo@global:i = ftgen(0, 0, 256, 21, 1, 1)   // random array used for fixing unique stereo values for each note
gidetune@global:i = ftgen(0, 0, 256, 21, 1, 1)  // random array used for fixing unique detune values for each note

gscale@global:i = ftgen(0, 0, 128, -7, -1, 128, 1)
gSendM@global:a, gSendL, gSendR init 0

opcode Oscil1a(amp:i, frq:i, ifn:i):a           // an oscillator that plays a single cycle of an audio waveform at a-rate
  ptr:a = line:a(0, 1 / frq, 1)
  sig:a = tablei:a(ptr, ifn, 1)
  env:a = linseg:a(1, 1 / frq, 1, 0.001, 0)
  xout sig * amp * env
endop

instr 1                                         // Read in widgets
  porttime:i = 0.05
  gmod@global:k = 2.29                          // Modulator: Ratio, 1 to 17
  gmod = port(gmod, porttime)
  gNdxVel@global:k init 1                       // Modulator: Index, 0 to 2
  gDur@global:k init 12                         // Amplitude: Duration, 0.1 to 24
  gFiltFund@global:k init 1                     // Filter: Fundamental
  gNdxCurve@global:k init 16                    // Modulator: Decay, 8 to 256
  gLPF@global:k init 16                         // Filter: Lowpass, 1 to 16
  gModDep@global:k init 0.1                     // LFO: Depth, 0 to 1
  gModRte@global:k init 3                       // LFO: Rate, 0 to 32
  gModRteKyb@global:k init 0                    // LFO: Keyboard follow, -4 to 4
  gModMix@global:k init 1                       // LFO: Mix, 0 to 1
  gSustain@global:k init 1                      // Amplitude: Sustain
  gCarKyb@global:k init 0                       // Keyboard scale, -4 to 4
  gStWidth@global:k init 0.01                   // Stereo: Width, 0 to 0.2

  gStMix@global:k init 0.5                      // Stereo: Dry/wet, 0 to 1
  gDryWet@global:k init 0.3                     // Reverb: Dry/wet, 0 to 1
  gDry@global:k = table:k(gDryWet, gDryMap, 1)  // map dry/wet control
  gWet@global:k = table:k(gDryWet, gWetMap, 1)
  gRvbSize@global:k init 0.55                   // Reverb: Size, 0 to 1
  gkDetune@global:k init 1.5                    // Detune: Amount, 0 to 25
  gDtnMix@global:k init 1                       // Detune: Mix, 0 to 1
  gAmp@global:k = 0.5                           // Amplitude: Level, 0 to 8
  gAmp = port(gAmp, porttime)
  gAttTim@global:k init 0                       // Amplitude: Attack, 0 to 0.1
  gAttVel@global:k init 0                       // Amplitude: Velocity attack, 0 to 1
  gNseAmp@global:k init 1000                    // Noise: Amount, 0 to 2000
  gNseBW@global:k init 0.001                    // Noise: Filter, 0.0005 to 1
  gNseFllw@global:k init 0                      // Noise: Follow modulator
endin

instr 2                                         // Sound producing instrument. Triggered by MIDI notes.
  cps:i = cpsmidinn(p4)
  num:i = p4
  KybdScl:i = table:i(num, gscale)              // Keyboard scaling value. Note '0' maps to a value of -1, note 64 maps to a value of zero and note 127 maps to a value of 1.

  // Amplitude Envelope
  dur:i = i(gDur)
  AmpCurve:i = -8
  RelTim:i = (i(gSustain) == 1 ? dur : 0.1)
  AttVel:i = i(gAttVel) * 0.05 + p5 * (0 - (i(gAttVel) * 0.05)) / 127
  AttTim:i = AttVel + i(gAttTim)
  if AttTim == 0 then
  AEnv:a = transegr:a(1, dur, AmpCurve, 0, RelTim, AmpCurve, 0)
  else
  AEnv = transegr:a(0, AttTim, AmpCurve, 1, dur, AmpCurve, 0, RelTim, AmpCurve, 0)
  endif

  // Key velocity to amplitude
  AVel:i = 0 + p5 * (0.1 - (0)) / 127

  // FM index
  Ndx:i = 0 + p5 * (i(gNdxVel) - (0)) / 127     // Key velocity to FM index
  IEnv:k = transeg:k(Ndx * octave(-KybdScl * 4), dur, -i(gNdxCurve), 0) // Index envelope. Amplitude influenced by 'Index' widget control and keyboard scaling (index reduced for higher notes, increased for lower notes)

  // Carrier frequency keyboard scaling
  car:i = 1 * octave(KybdScl * i(gCarKyb))

  // Carrier ratio modulation
  ModRte:i = table:i(num, gscale)
  ModRte = octave(ModRte * i(gModRteKyb))
  DepEnv:k = transeg:k(1, dur, -4, 0)
  mod:a = lfo:a(gModDep * 0.1 * DepEnv, gModRte * ModRte, 0)

  // Noise bandpass filter cutoff as it respond to the 'Carrier Follow' switch
  kcf:k = gNseFllw == 1 ? cps * gmod : cps

  // Noise amplitude keyboard following
  NseAmp:k = octave(KybdScl * -4) * gNseAmp

  // Main FM algorithm
  if gNseAmp > 0 then                           // If noise amplitude is greater than zero...
  Nse:a = gauss:a(NseAmp)                       // ... generate some gaussian noise
  Nse = butbp(Nse, kcf, kcf * gNseBW)           // bandpass filter the noise
  Nse = butbp(Nse, kcf, kcf * gNseBW)           // and again
  else
  Nse = 0                                       // Otherwise no noise signal!
  endif
  detune:i = table:i(num, gidetune)             // Read a detuning value from a random table
  sig:a = foscil(AVel, cps * cent(-gkDetune * detune), car + Nse, gmod, IEnv, gsine) // FM pair
  ModSig:a = foscil(AVel, cps * cent(-gkDetune * detune), car + mod + Nse, gmod, IEnv, gsine) // FM pair with modulation
  sig = sig + (ModSig * gModMix)                // Mix the two FM pairs.

  // Auxilliary FM algorithm (used for detuning)
  if gDtnMix > 0 && gkDetune > 0 then
  if gNseAmp > 0 then
  Nse = gauss:a(NseAmp)
  Nse = butbp(Nse, kcf, kcf * gNseBW)
  Nse = butbp(Nse, kcf, kcf * gNseBW)
  else
  Nse = 0
  endif
  detune = table:i(num + 128, gidetune)         // Read a detuning value from a random table
  sig2:a = foscil(AVel, cps * cent(gkDetune * detune), car + Nse, gmod, IEnv, gsine) // Detuning applied to fundemental
  ModSig2:a = foscil(AVel, cps * cent(gkDetune * detune), car + mod + Nse, gmod, IEnv, gsine)
  sig2 = sig2 + (ModSig2 * gModMix)
  sig = sig + sig2 * gDtnMix
  endif

  // Filter Fundemental
  if i(gFiltFund) == 1 then                     // If filter fundemental switch is active
  sig = butbr(sig, cps * car, cps * car * 0.3)  // Filter out fundemental
  sig = butbr(sig, cps * car, cps * car * 0.3)  // and again to make sure it is all gone
  endif

  // Lowpass Filter
  if i(gLPF) < 32 then                          // If lowpass filter is less than maximum...
  kCF:k = limit:k(cps * gLPF, 20, 20000)        // ...create the cutoff value in CPS based on fundemental and LPF ratio control. Limit to prevent out of range values.
  sig = clfilt(sig, kCF, 0, 2)                  // Butterworth lowpass filter
  endif

  // Amplitude Envelope
  sig = sig * AEnv * gAmp                       // Apply amplitude envelope

  // Stereo Effect
  DlyTimL:i = table:i(num, gstereo)             // Read a delay time value from a random table based on note played
  DlyTimR:i = table:i(num + 128, gstereo)       // Read a different delay time value from a random table based on note played
  if gStWidth > 0 && gStMix > 0 then            // If 'width' is above zero and 'mix' is above zero...
  aL:a = vdelay(sig, DlyTimL * gStWidth * 1000, 0.2 * 1000) // ...left channel delay
  aR:a = vdelay(sig, DlyTimR * gStWidth * 1000, 0.2 * 1000) // right channel delay
  aL = ntrpol:a(sig, aL, gStMix)                // Mix delayed and dry signal
  aR = ntrpol:a(sig, aR, gStMix)
  outs (aL * gDry) * 5.7, (aR * gDry) * 5.7     // Send to outputs
  gSendL = gSendL + aL                          // Send to reverb
  gSendR = gSendR + aR
  else
  outs (sig * gDry) * 5.7, (sig * gDry) * 5.7   // Send to outputs
  gSendL = gSendL + sig                         // Send to reverb
  gSendR = gSendR + sig
  endif
endin

instr 99                                        // Reverb (always on)
  RvbHiCut:i = 1000
  gSendL = butlp(gSendL, RvbHiCut)              // Remove some high frequencies
  gSendR = butlp(gSendR, RvbHiCut)
  aL:a, aR:a freeverb gSendL, gSendR, gRvbSize, 1
  outs (aL * gWet * 4) * 5.7, (aR * gWet * 4) * 5.7
  clear gSendL, gSendR
endin

instr 1000
  gpreset@global:k init 1                       // Presets select, 1 to 13: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13
  trig:k = changed(gpreset)

  if trig == 1 then
  reinit SEND_PRESET
  endif
SEND_PRESET:
  // N'Amp'AttTim'AttVel'Dur'Sustain'mod 'NdxVel'NdxCurve'CarKyb'DtnMix'Detune'LPF'FiltFund'NseAmp'NseBW'NseFllw'ModMix'ModDep'ModRte'ModRteKyb'StMix'StWidth'RvbDryWet'RvbSize)
  if i(gpreset) == 1 then
  chnset 0.5, "Amp"
  chnset 0, "AttTim"
  chnset 0, "AttVel"
  chnset 12, "Dur"
  chnset 1, "Sustain"
  chnset 2.29, "mod"
  chnset 1, "NdxVel"
  chnset 16, "NdxCurve"
  chnset 0, "CarKyb"
  chnset 1, "DtnMix"
  chnset 1.5, "Detune"
  chnset 16, "LPF"
  chnset 1, "FiltFund"
  chnset 1000, "NseAmp"
  chnset 0.001, "NseBW"
  chnset 0, "NseFllw"
  chnset 1, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.01, "StWidth"
  chnset 0.3, "RvbDryWet"
  chnset 0.55, "RvbSize"
  endif
  if i(gpreset) == 2 then
  chnset 0.8, "Amp"
  chnset 0, "AttTim"
  chnset 0, "AttVel"
  chnset 1.7, "Dur"
  chnset 1, "Sustain"
  chnset 5.04, "mod"
  chnset 0.55, "NdxVel"
  chnset 100, "NdxCurve"
  chnset 0, "CarKyb"
  chnset 0, "DtnMix"
  chnset 0, "Detune"
  chnset 3.8, "LPF"
  chnset 0, "FiltFund"
  chnset 0, "NseAmp"
  chnset 0.001, "NseBW"
  chnset 0, "NseFllw"
  chnset 0, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.01, "StWidth"
  chnset 0.1, "RvbDryWet"
  chnset 0.55, "RvbSize"
  endif
  if i(gpreset) == 3 then
  chnset 0.5, "Amp"
  chnset 0.1, "AttTim"
  chnset 0.5, "AttVel"
  chnset 3.8, "Dur"
  chnset 1, "Sustain"
  chnset 1.00, "mod"
  chnset 2, "NdxVel"
  chnset 28, "NdxCurve"
  chnset 0, "CarKyb"
  chnset 1, "DtnMix"
  chnset 15, "Detune"
  chnset 16, "LPF"
  chnset 0, "FiltFund"
  chnset 500, "NseAmp"
  chnset 0.0077, "NseBW"
  chnset 1, "NseFllw"
  chnset 1, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.01, "StWidth"
  chnset 0.3, "RvbDryWet"
  chnset 0.55, "RvbSize"
  endif
  if i(gpreset) == 4 then
  chnset 0.5, "Amp"
  chnset 0, "AttTim"
  chnset 0.006, "AttVel"
  chnset 24, "Dur"
  chnset 1, "Sustain"
  chnset 3.19, "mod"
  chnset 1, "NdxVel"
  chnset 15, "NdxCurve"
  chnset 0, "CarKyb"
  chnset 0.47, "DtnMix"
  chnset 2.5, "Detune"
  chnset 16, "LPF"
  chnset 1, "FiltFund"
  chnset 0, "NseAmp"
  chnset 0.001, "NseBW"
  chnset 0, "NseFllw"
  chnset 1, "ModMix"
  chnset 0.1, "ModDep"
  chnset 0.33, "ModRte"
  chnset 1.7, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.01, "StWidth"
  chnset 0.3, "RvbDryWet"
  chnset 0.55, "RvbSize"
  endif
  if i(gpreset) == 5 then
  chnset 0.8, "Amp"
  chnset 0, "AttTim"
  chnset 1, "AttVel"
  chnset 6.6, "Dur"
  chnset 0, "Sustain"
  chnset 1.12, "mod"
  chnset 1, "NdxVel"
  chnset 13, "NdxCurve"
  chnset -2.68, "CarKyb"
  chnset 1, "DtnMix"
  chnset 25, "Detune"
  chnset 3.8, "LPF"
  chnset 0, "FiltFund"
  chnset 0, "NseAmp"
  chnset 0.001, "NseBW"
  chnset 0, "NseFllw"
  chnset 0, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 1, "StMix"
  chnset 0.02, "StWidth"
  chnset 0.172, "RvbDryWet"
  chnset 0.21, "RvbSize"
  endif
  if i(gpreset) == 6 then
  chnset 3.25, "Amp"
  chnset 0.1, "AttTim"
  chnset 1, "AttVel"
  chnset 1.28, "Dur"
  chnset 0, "Sustain"
  chnset 2.55, "mod"
  chnset 0.55, "NdxVel"
  chnset 35, "NdxCurve"
  chnset -2.3, "CarKyb"
  chnset 0, "DtnMix"
  chnset 1.5, "Detune"
  chnset 16, "LPF"
  chnset 1, "FiltFund"
  chnset 2000, "NseAmp"
  chnset 0.0025, "NseBW"
  chnset 0, "NseFllw"
  chnset 0, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.01, "StWidth"
  chnset 0.68, "RvbDryWet"
  chnset 0.93, "RvbSize"
  endif
  if i(gpreset) == 7 then
  chnset 4, "Amp"
  chnset 0.1, "AttTim"
  chnset 1, "AttVel"
  chnset 2.39, "Dur"
  chnset 1, "Sustain"
  chnset 2.55, "mod"
  chnset 0.55, "NdxVel"
  chnset 35, "NdxCurve"
  chnset -2.3, "CarKyb"
  chnset 0, "DtnMix"
  chnset 1.5, "Detune"
  chnset 16, "LPF"
  chnset 1, "FiltFund"
  chnset 16, "NseAmp"
  chnset 0.1262, "NseBW"
  chnset 0, "NseFllw"
  chnset 0, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0, "StMix"
  chnset 0.01, "StWidth"
  chnset 1.00, "RvbDryWet"
  chnset 0, "RvbSize"
  endif
  if i(gpreset) == 8 then
  chnset 1, "Amp"
  chnset 0, "AttTim"
  chnset 0, "AttVel"
  chnset 14.25, "Dur"
  chnset 1, "Sustain"
  chnset 6.97, "mod"
  chnset 0.55, "NdxVel"
  chnset 35, "NdxCurve"
  chnset -2.3, "CarKyb"
  chnset 0.13, "DtnMix"
  chnset 1.5, "Detune"
  chnset 4.78, "LPF"
  chnset 1, "FiltFund"
  chnset 16, "NseAmp"
  chnset 0.0326, "NseBW"
  chnset 0, "NseFllw"
  chnset 1, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0, "StMix"
  chnset 0.01, "StWidth"
  chnset 0.6, "RvbDryWet"
  chnset 0, "RvbSize"
  endif
  if i(gpreset) == 9 then
  chnset 1.65, "Amp"
  chnset 0, "AttTim"
  chnset 0, "AttVel"
  chnset 1.7, "Dur"
  chnset 1, "Sustain"
  chnset 1.20, "mod"
  chnset 0.55, "NdxVel"
  chnset 100, "NdxCurve"
  chnset 0, "CarKyb"
  chnset 0, "DtnMix"
  chnset 0, "Detune"
  chnset 3.8, "LPF"
  chnset 0, "FiltFund"
  chnset 0, "NseAmp"
  chnset 0.001, "NseBW"
  chnset 0, "NseFllw"
  chnset 0, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.01, "StWidth"
  chnset 0.1, "RvbDryWet"
  chnset 0.55, "RvbSize"
  endif
  if i(gpreset) == 10 then
  chnset 2, "Amp"
  chnset 0, "AttTim"
  chnset 0, "AttVel"
  chnset 1, "Dur"
  chnset 1, "Sustain"
  chnset 2.15, "mod"
  chnset 0.55, "NdxVel"
  chnset 100, "NdxCurve"
  chnset 0, "CarKyb"
  chnset 0.21, "DtnMix"
  chnset 12, "Detune"
  chnset 3.8, "LPF"
  chnset 0, "FiltFund"
  chnset 0, "NseAmp"
  chnset 0.001, "NseBW"
  chnset 0, "NseFllw"
  chnset 0, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.01, "StWidth"
  chnset 0.35, "RvbDryWet"
  chnset 0.37, "RvbSize"
  endif
  if i(gpreset) == 11 then
  chnset 2, "Amp"
  chnset 0.1, "AttTim"
  chnset 1, "AttVel"
  chnset 3.44, "Dur"
  chnset 1, "Sustain"
  chnset 3.75, "mod"
  chnset 0.55, "NdxVel"
  chnset 100, "NdxCurve"
  chnset 0, "CarKyb"
  chnset 0.21, "DtnMix"
  chnset 25, "Detune"
  chnset 16, "LPF"
  chnset 0, "FiltFund"
  chnset 0, "NseAmp"
  chnset 0.001, "NseBW"
  chnset 1, "NseFllw"
  chnset 0, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.05, "StWidth"
  chnset 0, "RvbDryWet"
  chnset 0.37, "RvbSize"
  endif
  if i(gpreset) == 12 then
  chnset 2, "Amp"
  chnset 0.1, "AttTim"
  chnset 1, "AttVel"
  chnset 1.45, "Dur"
  chnset 1, "Sustain"
  chnset 2.66, "mod"
  chnset 1.00, "NdxVel"
  chnset 16, "NdxCurve"
  chnset 0, "CarKyb"
  chnset 0.21, "DtnMix"
  chnset 25, "Detune"
  chnset 16, "LPF"
  chnset 0, "FiltFund"
  chnset 0, "NseAmp"
  chnset 0.001, "NseBW"
  chnset 1, "NseFllw"
  chnset 0, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.05, "StWidth"
  chnset 0.6, "RvbDryWet"
  chnset 0.37, "RvbSize"
  endif
  if i(gpreset) == 13 then
  chnset 1.9, "Amp"
  chnset 0, "AttTim"
  chnset 0, "AttVel"
  chnset 24, "Dur"
  chnset 1, "Sustain"
  chnset 2.29, "mod"
  chnset 1.00, "NdxVel"
  chnset 23.25, "NdxCurve"
  chnset -4, "CarKyb"
  chnset 1, "DtnMix"
  chnset 1.5, "Detune"
  chnset 16, "LPF"
  chnset 1, "FiltFund"
  chnset 151, "NseAmp"
  chnset 0.0178, "NseBW"
  chnset 1, "NseFllw"
  chnset 1, "ModMix"
  chnset 0.1, "ModDep"
  chnset 3, "ModRte"
  chnset 0, "ModRteKyb"
  chnset 0.5, "StMix"
  chnset 0.01, "StWidth"
  chnset 0.3, "RvbDryWet"
  chnset 0.55, "RvbSize"
  endif
endin
</CsInstruments>
<CsScore>
i 1    0 14  // Read in widgets
i 99   0 40  // Reverb instrument
i 1000 0 40  // presets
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
