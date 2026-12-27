<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// csm-low-pass-modern.csd: COSMO: Low-Pass
// Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Lowpass, a, akkkO
  ain:a, fco0:k, res0:k, dist0:k, kmode:k xin
  fco:k = fco0
  res:k = res0
  dist:k = dist0
  // LPF18
  if kmode == 0 then
  // Controller value scalings
  fco = expcurve(fco, 30)
  fco = scale(fco, 19000, 20)
  fco = limit:k(fco, 20, 19000)
  dist = scale(dist, 1, 0)
  res = scale(res, 1.25, 0)
  fco = port(fco, 0.1)
  res = port(res, 0.01)
  dist = port(dist, 0.01)
  aout:a = lpf18(ain, fco, res, dist)
  // Moogladder
  elseif kmode == 1 then
  // Controller value scalings
  fco = expcurve(fco, 30)
  fco = scale(fco, 19000, 20)
  fco = limit:k(fco, 20, 19000)
  res = scale(res, 1.25, 0)
  fco = port(fco, 0.1)
  res = port(res, 0.01)
  aout = moogladder(ain, fco, res)
  // Add some distortion ??
  // K35
  elseif kmode == 2 then
  // Controller value scalings
  fco = expcurve(fco, 30)
  fco = scale(fco, 19000, 20)
  fco = limit:k(fco, 20, 19000)
  res = scale(res, 1.25 * 10, 0)
  dist = scale(dist, 1 * 10, 1)
  fco = port(fco, 0.1)
  res = port(res, 0.01)
  dist = port(dist, 0.01)
  nonlinear:k = 1
  aout = K35_lpf(ain, fco, res, nonlinear, dist)
  // zdf
  elseif kmode == 3 then
  // Controller value scalings
  fco = expcurve(fco, 30)
  fco = scale(fco, 19000, 20)
  fco = limit:k(fco, 20, 19000)
  res = scale(res, 1.25 * 25, 0.5)
  res = port(res, 0.01)
  fco = port(fco, 0.1)
  aout = zdf_2pole(ain, fco, res)
  // Add some distortion ??
  endif
  aout = 2 * taninv(aout) / 3.1415927            // limit output
  xout aout
endop

instr 1
  Cutoff:k init 0.5                              // Cutoff, 0 to 1
  Res:k init 0.5                                 // Resonance, 0 to 0.75
  Dist:k init 0.3                                // Distortion, 0 to 1
  kMode:k init 0                                 // Filter model, 0 to 3: lpf18|Moog ladder|K35|ZDF
  ain:a = diskin2:a("808loopMono.wav", 1, 0, 1)  // the live input
  aout:a = Lowpass(ain, Cutoff, Res, Dist, kMode)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
