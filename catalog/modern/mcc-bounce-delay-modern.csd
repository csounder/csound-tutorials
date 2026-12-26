<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bounce-delay-modern.csd: The Bouncing Delay
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gCurveRange@global:i = 4                 // extent of the control over shaping curves. This governs all curves: amplitude, LPF and HPF but it might be preferrable to have independent global variables for independent control.
gMaxDelay@global:i = 4                   // maximum delay time (this should correspond with the maximum value used for the 'Total Time' widget)

// UDO that defines a single delay layer
// recursion is used to generate multiple delays. Layer counting is used to differentiate between layers.
opcode EchoDelays(InL:a, InR:a, TotTim:k, Warp:k, Feedback:k, AmpCurve:k, LPFCurve:k, LPFType:k, HPFCurve:k, HPFType:k, Number:i, iCount:i):(a, a)
  // read in input arguments
  // setksmps 1
  Ratio:k = pow:k((iCount - 1) / (Number - 1), Warp) // define delay time ratio according to layer number and 'Warp' amount.
  kTim:k = TotTim * Ratio                // scale ratio by total delay time
  aTim:a = interp(kTim)                  // create interpolated a-rate version. Creates higher quality results than just using a k-rate variable in the delay.
  buf:a delayr gMaxDelay                 // establish delay buffer (establish memory/RAM needed)
  tapL:a = deltapi(aTim)                 // read from within delay buffer
  delayw InL + (tapL * Feedback)         // write into delay buffer
  buf delayr gMaxDelay                   // do the same for the right channel
  tapR:a = deltapi(aTim)
  delayw InR + (tapR * Feedback)

  // define amplitude
  if AmpCurve <= 0 then                  // negative or zero curve values
  AmpVal:k = pow:k(1 - (iCount / Number), octave((abs(AmpCurve) * gCurveRange) - gCurveRange / 2)) // calculate amplitude scaling value (will be a value between zero and 1). Each layer will have its own value.
  else                                   // positive curve values
  AmpVal = pow:k((iCount / Number), octave((abs(AmpCurve) * gCurveRange) - gCurveRange / 2))
  endif

  // define LPF
  if LPFCurve < -0.01 || LPFCurve > 0.01 then // only apply filtering if curve value is moved away from zero (!=0 didn't seem to be working)
  if LPFCurve <= 0 then                  // when curve widget is negative or zero
  LPFVal:k = pow:k(1 - (iCount / Number), octave((abs(LPFCurve) * gCurveRange) - gCurveRange / 2)) // calculate lowpass filtering ratio (a value between 0 and 1)
  else                                   // positive values
  LPFVal = pow:k(iCount / Number, octave((LPFCurve * gCurveRange) - gCurveRange / 2))
  endif
  if LPFType == 2 then                   // choose between 6db and 12dB/oct filter slopes i.e. tone or butlp opcodes
  tapL = tone(tapL, cpsoct((LPFVal * 10) + 4))
  tapR = tone(tapR, cpsoct((LPFVal * 10) + 4))
  elseif LPFType == 3 then
  tapL = butlp(tapL, cpsoct((LPFVal * 10) + 4))
  tapR = butlp(tapR, cpsoct((LPFVal * 10) + 4))
  endif
  endif

  // define HPF
  if HPFCurve < -0.01 || HPFCurve > 0.01 then
  if HPFCurve <= 0 then
  HPFVal:k = pow:k(1 - (iCount / Number), octave((abs(HPFCurve) * gCurveRange) - gCurveRange / 2))
  else
  HPFVal = pow:k(iCount / Number, octave((HPFCurve * gCurveRange) - gCurveRange / 2))
  endif
  if HPFType == 2 then
  tapL = atone(tapL, cpsoct(((1 - HPFVal) * 10) + 4))
  tapR = atone(tapR, cpsoct(((1 - HPFVal) * 10) + 4))
  elseif HPFType == 3 then
  tapL = buthp(tapL, cpsoct(((1 - HPFVal) * 10) + 4))
  tapR = buthp(tapR, cpsoct(((1 - HPFVal) * 10) + 4))
  endif
  endif

  // call the next echo (if required)
  if iCount < Number then
  MixL:a, MixR:a EchoDelays InL, InR, TotTim, Warp, Feedback, AmpCurve, LPFCurve, LPFType, HPFCurve, HPFType, Number, iCount + 1
  endif

  // send back to instrument
  xout tapL * AmpVal + MixL, (tapR * AmpVal) + MixR
  MixL = 0
  MixR = 0
endop

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)
  TotTim:k = 1.7                         // Total time, 0.01 to 4
  TotTim = portk(TotTim, porttime)
  kNumber:k init 10                      // Number, 1 to 32

  Warp:k init 1                          // Warp, -3 to 3
  Warp = portk(octave(Warp), porttime)

  Feedback:k init 0                      // Feedback, 0 to 1
  kAmpCurve:k init 0                     // Amplitude curve, -1 to 1

  LPFCurve:k init -0.8                   // Lowpass filter: Curve, -1 to 1
  LPFType:k init 2                       // Lowpass filter: Slope, 1 to 3: Bypass | 6dB/oct | 12dB/oct
  HPFCurve:k init 0                      // Highpass filter: Curve, -1 to 1
  HPFType:k init 1                       // Highpass filter: Slope, 1 to 3: Bypass | 6dB/oct | 12dB/oct
  Mix:k init 0.5                         // Mix, 0 to 1
  Level:k init 1                         // Level, 0 to 1

  InL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  InR:a = InL

  // reinitialise if 'Number' (of layers) changes
  if changed(kNumber) == 1 then
  reinit UPDATE
  endif
UPDATE:

  iNumber:i = i(kNumber)
  if iNumber > 1 then                    // only call UDO if more than one layer is asked for (the dry/undelayed signal is the first layer)
  DelL:a, DelR:a EchoDelays InL, InR, TotTim, Warp, Feedback, kAmpCurve, LPFCurve, LPFType, HPFCurve, HPFType, iNumber, 1
  else
  DelL = 0
  DelR = 0
  endif

  // define amplitude
  if kAmpCurve > 0 then                  // attenuate dry signal completely if 'Amp.Curve' is positive
  InL = 0
  InR = 0
  endif

  // define LPF
  if LPFCurve > 0 then                   // if (Lowpass) curve is positive we need to apply maximum lowpass filtering to the first sound iteration (the dry signal)
  if LPFType == 2 then                   // choose between filter types
  InL = tone(InL, cpsoct(4))
  InR = tone(InR, cpsoct(4))
  elseif LPFType == 3 then
  InL = butlp(InL, cpsoct(4))
  InR = butlp(InR, cpsoct(4))
  endif
  endif

  // if (Highpass) curve is positive we need to apply maximum highpass filtering to the first sound iteration (the dry signal)
  if HPFCurve > 0 then
  if HPFType == 2 then
  InL = atone(InL, cpsoct(14))
  InR = atone(InR, cpsoct(14))
  elseif HPFType == 3 then
  InL = buthp(InL, cpsoct(14))
  InR = buthp(InR, cpsoct(14))
  endif
  endif

  MixL:a = ntrpol:a(InL, DelL, Mix)      // dry/wet mixing
  MixR:a = ntrpol:a(InR, DelR, Mix)

  outs (MixL * Level) * 0.61, (MixR * Level) * 0.61

  // move display bars
  if changed(kNumber) == 1 then          // hide all
  reinit HideAndShow
  endif
HideAndShow:
  icount:i = 1
loop0:
  Sident:S = sprintf("Bars_ident%i", icount)
  chnset "visible(0)", Sident
  loop_le icount, 1, 32, loop0
  icount = 1
loop1:
  Sident = sprintf("Bars_ident%i", icount)
  chnset "visible(1)", Sident
  loop_lt icount, 1, i(kNumber), loop1
  rireturn

  if metro(5) == 1 then
  if changed(kNumber, TotTim, Warp, kAmpCurve) == 1 then
  reinit MoveBars
  endif
  endif
MoveBars:
  icount = 1
  num:i = i(kNumber)
  wid:i = 450 * (i(TotTim) / gMaxDelay)
  pos:i = 0
loop:
  Sident = sprintf("Bars_ident%i", icount)
  Ratio:i = pow:i((icount - 1) / (num - 1), i(Warp))
  pos = wid * Ratio

  iAmpCurve:i = i(kAmpCurve)
  if iAmpCurve > -0.01 && iAmpCurve < 0.01 then
  AmpVal:i = 1
  elseif iAmpCurve <= 0 then             // negative or zero curve values
  AmpVal = pow:i(1 - (icount / num), octave((abs(iAmpCurve) * gCurveRange) - gCurveRange / 2)) // calculate amplitude scaling value (will be a value between zero and 1). Each layer will have its own value.
  else                                   // positive curve values
  AmpVal = pow:i((icount / num), octave((abs(iAmpCurve) * gCurveRange) - gCurveRange / 2))
  endif

  Smess:S = sprintf("bounds(%i, %i, 1, %i)", pos, 20 + (100 * (1 - AmpVal)), 100 * AmpVal)
  chnset Smess, Sident
  loop_le icount, 1, num, loop
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
