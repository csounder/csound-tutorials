<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-wandering-filters-modern.csd: Two Filters That Wander
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  RateMin:k init 0.5 // Rate: Minimum, 0.01 to 20
  RateMax:k init 3   // Rate: Maximum, 0.01 to 20
  LPFtype:k init 3   // Lowpass: Type, 1 to 5: Bypass | 6 db/oct | 12 db/oct | 24 db/oct | Resonant
  LPFres:k init 0.3  // Lowpass: Resonance, 0 to 1
  LPFmin:k init 6    // Lowpass: Minimum, 4 to 14
  LPFmax:k init 14   // Lowpass: Maximum, 4 to 14

  HPFtype:k init 3   // Highpass: Type, 1 to 5: Bypass | 6 db/oct | 12 db/oct | 24 db/oct | Resonant
  HPFres:k init 0.3  // Highpass: Resonance, 0 to 1
  HPFmin:k init 4    // Highpass: Minimum, 4 to 14
  HPFmax:k init 6    // Highpass: Maximum, 4 to 14

  PanWidth:k init 1  // Panning: Width, 0 to 1
  PanDepth:k init 1  // Panning: Depth, 0 to 1

  AmpMin:k init 0.4  // Amplitude: Minimum, 0 to 2
  AmpMax:k init 0.8  // Amplitude: Maximum, 0 to 2

  Bypass:k init 0    // Rate: Bypass

  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL

  if Bypass == 1 then
  outs aL, aR
  kgoto BYPASS
  endif

  // aL vco2 0.1,100
  // aR vco2 0.1,100

  kLPFoct:k = rspline:k(LPFmin, LPFmax, RateMin, RateMax)
  kHPFoct:k = rspline:k(5, 14, RateMin, RateMax)

  kLPFoct = limit:k(kLPFoct, 4, 14)
  kHPFoct = limit:k(kHPFoct, 4, 14)

  if LPFtype == 2 then
  aL = tone(aL, cpsoct(kLPFoct))
  aR = tone(aR, cpsoct(kLPFoct))
  elseif LPFtype == 3 then
  aLPFoct:a = interp(kLPFoct)
  aL = butlp(aL, cpsoct(aLPFoct))
  aR = butlp(aR, cpsoct(aLPFoct))
  elseif LPFtype == 4 then
  aLPFoct = interp(kLPFoct)
  aL = butlp(aL, cpsoct(aLPFoct))
  aR = butlp(aR, cpsoct(aLPFoct))
  aL = butlp(aL, cpsoct(aLPFoct))
  aR = butlp(aR, cpsoct(aLPFoct))
  elseif LPFtype == 5 then
  aL = moogladder(aL, cpsoct(kLPFoct), LPFres)
  aR = moogladder(aR, cpsoct(kLPFoct), LPFres)
  endif

  if HPFtype == 2 then
  aL = atone(aL, cpsoct(kHPFoct))
  aR = atone(aR, cpsoct(kHPFoct))
  elseif HPFtype == 3 then
  aHPFoct:a = interp(kHPFoct)
  aL = buthp(aL, cpsoct(aHPFoct))
  aR = buthp(aR, cpsoct(aHPFoct))
  elseif HPFtype == 4 then
  aHPFoct = interp(kHPFoct)
  aL = buthp(aL, cpsoct(aHPFoct))
  aR = buthp(aR, cpsoct(aHPFoct))
  aL = buthp(aL, cpsoct(aHPFoct))
  aR = buthp(aR, cpsoct(aHPFoct))
  elseif HPFtype == 5 then
  aL = bqrez(aL, cpsoct(kHPFoct), 1 + (HPFres * 40), 1)
  aR = bqrez(aR, cpsoct(kHPFoct), 1 + (HPFres * 40), 1)
  endif

  aPan:a = rspline:a(-PanWidth, PanWidth, RateMin, RateMax)
  aPan = (aPan * 0.5) + 0.5
  OutL:a = aL * sin((aPan + 0.5) * 1.5707963)
  OutR:a = aR * cos((aPan + 0.5) * 1.5707963)

  if PanDepth > 0 then
  OutL = vdelay(OutL, 0.1 + (aPan * PanDepth * 3), 20)
  OutR = vdelay(OutR, 0.1 + ((1 - aPan) * PanDepth * 3), 20)
  endif

  Amp:a = rspline:a(AmpMin, AmpMax, RateMin, RateMax)

  outs OutL * Amp, OutR * Amp
BYPASS:
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
