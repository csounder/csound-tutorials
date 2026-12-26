<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-lowpass-res-modern.csd: Lowpass, Gentle or Steep
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)
  kcf:k = 900         // cf, 20 to 20000
  res:k init 0        // res, 0 to 1
  mix:k init 1        // mix, 0 to 1
  steepness:k init 0  // steepness
  ResType:k init 0    // ResType
  klevel:k = 1        // level, 0 to 1
  klevel = portk(klevel, porttime)
  alevel:a = interp(klevel)
  kcf = portk(kcf, porttime)
  acf:a = interp(kcf)
  // input
  input:k init 1      // input, 1 to 3: Live | Tone | Noise
  if input=1 then
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL
  elseif input=2 then
  aL = vco2(0.2, 100)
  aR = aL
  else
  aL = pinkish(0.2)
  aR = pinkish(0.2)
  endif
  if steepness == 0 && ResType != 1 then
  FiltL:a = tone(aL, kcf)
  FiltR:a = tone(aR, kcf)
  elseif steepness == 1 && ResType != 1 then
  FiltL = butlp(aL, acf)
  FiltR = butlp(aR, acf)
  elseif ResType == 1 then
  FiltL = moogladder(aL, acf, res)
  FiltR = moogladder(aR, acf, res)
  endif
  aL = ntrpol:a(aL, FiltL, mix)
  aR = ntrpol:a(aR, FiltR, mix)
  outs aL * alevel, aR * alevel
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
