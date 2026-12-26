<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gate-with-filter-modern.csd: A Gate That Also Closes a Filter
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2015)

opcode SwitchPort(kin:k, upport:k, dnport:k):k
  old:k init 0
  porttime:k = (kin < old ? dnport : upport)
  kout:k = portk(kin, porttime)
  old = kout
  xout kout
endop

instr 1
  // read in widgets
  OnThresh:k init 0.01                     // On threshold: Level, 0 to 0.1
  OffThresh:k init 0.007                   // Off threshold: Level, 0 to 0.1
  AttTime:k init 0.04                      // On threshold: Time, 0 to 0.3
  RelTime:k init 0.03                      // Off threshold: Time, 0 to 0.3
  Atten:k init 90                          // Master: Attenuation, 0 to 90
  kGain:k = 1                              // Master: Gain, 0 to 2
  FilterGate:k init 1                      // Filter gate: Gate, 1 to 3: Bypass | 12 dB/Oct | 24 dB/Oct
  FiltGateMin:k init 2                     // Filter gate: Minimum, 2 to 14
  FiltGateMax:k init 14                    // Filter gate: Maximum, 2 to 14
  InputMode:k init 1                       // Processing configuration mode, 1 to 3: Stereo Mixed | Stereo Separate | Right Channel Side Chain
  HPF:k init 0                             // Highpass, 20 to 20000
  LPF:k init 0                             // Lowpass, 20 to 20000
  PreFiltOnOff:k init 0                    // PreFiltOnOff
  DelTim:k init 0                          // Master: Delay, 0 to 0.1

  porttime:k = linseg:k(0, 0.001, 0.05)
  kGain = portk(kGain, porttime)

  // input
  // aL,aR diskin2 "029_HPF.wav",1,0,1 ; use diskin for testing
  aL:a = diskin2:a("fox.wav", 1, 0, 1)     // the live input
  aR:a = aL

  // show or hide pre-filter sliders
  if changed(PreFiltOnOff) == 1 then
  if PreFiltOnOff == 1 then
  chnset "visible(1)", "Filter"
  chnset "visible(1)", "FilterL"
  else
  chnset "visible(0)", "Filter"
  chnset "visible(0)", "FilterL"
  endif
  endif

  // stereo mix mode
  if InputMode == 1 then

  InSig:a = sum:a(aL, aR)                  // mix left and right inputs

  if PreFiltOnOff == 1 then                // if pre-filter switch is on...
  InSig = buthp(InSig, HPF)                // highpass filter
  InSig = buthp(InSig, HPF)                // and again to steepen slope
  InSig = butlp(InSig, LPF)                // lowpass filter
  InSig = butlp(InSig, LPF)                // and again to steepen slope
  endif

  kRMS:k = rms(InSig)                      // scan rms of input signal

  // open and close gate
  kGate:k init 1
  if kRMS < OffThresh && kGate == 1 then
  kGate = 0
  elseif kRMS >= OnThresh && kGate == 0 then
  kGate = 1
  endif

  // turn gate status indicators on and off
  if changed(kGate) == 1 then
  chnset 1 - kGate, "GateIndicCl"
  chnset kGate, "GateIndicOp"
  endif

  // smooth gate opening and closing (call udo)
  GateD:k = SwitchPort(kGate, AttTime, RelTime) // smooth opening and closing

  // amplitude gate
  GateDA:k = scale(GateD, 1, ampdb(-Atten)) // modify gating function according to user defined attenuation setting
  aGate:a = interp(GateDA)                 // create an arate version (smoother)

  // delay
  if DelTim > 0 then
  aL = vdelay(aL, DelTim * 1000, 100)
  aR = vdelay(aR, DelTim * 1000, 100)
  endif

  // apply gate
  aL *= aGate
  aR *= aGate

  // filter gate
  if FilterGate > 1 then
  cfoct:k = scale(GateD, FiltGateMax, FiltGateMin)
  acf:a = interp(cpsoct(cfoct))
  if FilterGate == 2 then
  aL = tone(aL, acf)
  aR = tone(aR, acf)
  else
  aL = butlp(aL, acf)
  aR = butlp(aR, acf)
  endif
  endif

  // stereo separate mode
  elseif InputMode == 2 then

  InSigL:a = aL
  InSigR:a = aR

  if PreFiltOnOff == 1 then
  InSigL = buthp(InSigL, HPF)
  InSigL = buthp(InSigL, HPF)
  InSigL = butlp(InSigL, LPF)
  InSigL = butlp(InSigL, LPF)
  InSigR = buthp(InSigR, HPF)
  InSigR = buthp(InSigR, HPF)
  InSigR = butlp(InSigR, LPF)
  InSigR = butlp(InSigR, LPF)
  endif

  RMSL:k = rms(InSigL * 2)
  RMSR:k = rms(InSigR * 2)

  kGateL:k, kGateR:k init 1

  if RMSL < OffThresh && kGateL == 1 then
  kGateL = 0
  elseif RMSL >= OnThresh && kGateL == 0 then
  kGateL = 1
  endif

  if RMSR < OffThresh && kGateR == 1 then
  kGateR = 0
  elseif RMSR >= OnThresh && kGateR == 0 then
  kGateR = 1
  endif

  if changed(kGateL) == 1 then
  chnset 1 - kGateL, "GateIndicCl"
  chnset kGateL, "GateIndicOp"
  endif

  GateDL:k = SwitchPort(kGateL, AttTime, RelTime) // smooth opening and closing
  GateDR:k = SwitchPort(kGateR, AttTime, RelTime) // smooth opening and closing

  GateDAL:k = scale(GateDL, 1, ampdb(-Atten))
  GateDAR:k = scale(GateDR, 1, ampdb(-Atten))

  aGateL:a = interp(GateDAL)
  aGateR:a = interp(GateDAR)

  // delay
  if DelTim > 0 then
  aL = vdelay(aL, DelTim * 1000, 100)
  aR = vdelay(aR, DelTim * 1000, 100)
  endif

  // apply gate
  aL *= aGateL
  aR *= aGateR

  if FilterGate > 1 then
  cfoctL:k = scale(GateDL, FiltGateMax, FiltGateMin)
  cfoctR:k = scale(GateDR, FiltGateMax, FiltGateMin)
  cfL:a = interp(cpsoct(cfoctL))
  cfR:a = interp(cpsoct(cfoctR))
  if FilterGate == 2 then
  aL = tone(aL, cfL)
  aR = tone(aR, cfR)
  else
  aL = butlp(aL, cfL)
  aR = butlp(aR, cfR)
  endif
  endif

  // Right Channel Side Chain
  else

  if PreFiltOnOff == 1 then                // if pre-filter switch is on...
  aR = buthp(aR, HPF)                      // highpass filter
  aR = buthp(aR, HPF)                      // and again to steepen slope
  aR = butlp(aR, LPF)                      // lowpass filter
  aR = butlp(aR, LPF)                      // and again to steepen slope
  endif

  kRMS = rms(aR)                           // scan rms of input signal

  // open and close gate
  kGate init 1
  if kRMS < OffThresh && kGate == 1 then
  kGate = 0
  elseif kRMS >= OnThresh && kGate == 0 then
  kGate = 1
  endif

  // turn gate status indicators on and off
  if changed(kGate) == 1 then
  chnset 1 - kGate, "GateIndicCl"
  chnset kGate, "GateIndicOp"
  endif

  // smooth gate opening and closing (call udo)
  GateD = SwitchPort(kGate, AttTime, RelTime) // smooth opening and closing

  // amplitude gate
  GateDA = scale(GateD, 1, ampdb(-Atten))  // modify gating function according to user defined attenuation setting
  aGate = interp(GateDA)                   // create an arate version (smoother)

  // delay
  if DelTim > 0 then
  aL = vdelay(aL, DelTim * 1000, 100)
  endif

  // apply gate
  aL *= aGate

  // filter gate
  if FilterGate > 1 then
  cfoct = scale(GateD, FiltGateMax, FiltGateMin)
  acf = interp(cpsoct(cfoct))
  if FilterGate == 2 then
  aL = tone(aL, acf)
  else
  aL = butlp(aL, acf)
  endif
  endif
  aR = aL

  endif
  outs (aL * kGain) * 0.88, (aR * kGain) * 0.88

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
