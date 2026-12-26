<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-highpass-res-modern.csd: Highpass, Gentle or Steep
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)
  // read in widgets
  kcf:k = 1500        // Frequency, 20 to 20000
  res:k init 0        // Resonance, 0 to 1
  mix:k init 1        // Mix, 0 to 1
  steepness:k init 0  // 12d b/oct
  ResType:k init 0    // Resonant
  klevel:k = 1        // Level, 0 to 1
  klevel = portk(klevel, porttime)
  alevel:a = interp(klevel)
  kcf = portk(kcf, porttime)
  acf:a = interp(kcf)
  // input
  input:k init 1      // Input, 1 to 3: Live | Tone | Noise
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
  // filter
  if steepness == 0 && ResType != 1 then
  FiltL:a = atone(aL, kcf)
  FiltR:a = atone(aR, kcf)
  elseif steepness == 1 && ResType != 1 then
  FiltL = buthp(aL, acf)
  FiltR = buthp(aR, acf)
  elseif ResType == 1 then
  FiltL = bqrez(aL, acf, 1 + (res * 40), 1)
  FiltR = bqrez(aR, acf, 1 + (res * 40), 1)
  endif
  aL = ntrpol:a(aL, FiltL, mix)
  aR = ntrpol:a(aR, FiltR, mix)
  outs (aL * alevel) * 2.2, (aR * alevel) * 2.2
endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
