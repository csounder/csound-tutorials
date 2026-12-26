<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-modulating-delays-modern.csd: Delays That Drift
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode DelayIteration, aa, aakkkkkkkkkkkKiii
  aL:a, aR:a, MinTime:k, MaxTime:k, MinRate:k, MaxRate:k, MinFB:k, MaxFB:k, width:k, MinTone:k, MaxTone:k, RvbAmt:k, RvbTime:k, damping:k, spread:i, icount:i, layers:i xin

  kdel:k = rspline:k(MinTime, MaxTime, MinRate, MaxRate)
  kdel = limit:k(kdel, 0.001, 10)
  adel:a = interp(kdel)
  kFB:k = rspline:k(MinFB, MaxFB, MinRate, MaxRate)
  kFB = limit:k(kFB, 0, 1)

  MaxDel:i = 10
  iws:i = 4
  out1:a, out2:a init 0

  ktone:k = rspline:k(MinTone, MaxTone, MinRate, MaxRate)
  ktone = cpsoct(ktone)

  delOS:i = random:i(0, spread)

  buf:a delayr MaxDel + delOS
  out1 = deltap3(adel + delOS)
  rvb:a = nreverb(out1, RvbTime, damping)
  out1 = out1 + rvb * RvbAmt
  out1 = dcblock2(out1)
  out1 = tone(out1, ktone)
  delayw aL + out1 * kFB

  buf delayr MaxDel + delOS
  out2 = deltap3(adel + delOS)
  rvb = nreverb(out2, RvbTime, damping)
  out2 = out2 + rvb * RvbAmt
  out2 = dcblock2(out2)
  out2 = tone(out2, ktone)
  delayw aR + out2 * kFB

  kpan:k = rspline:k(0.5 - width, 0.5 + width, MinRate, MaxRate)
  kpan = limit:k(kpan, 0, 1)
  apan:a = interp(kpan)
  out1 = out1 * (1 - apan)
  out2 = out2 * (apan)
  mix1:a, mix2:a init 0

  mix1 = 0
  mix2 = 0

  if icount < layers then
  mix1, mix2 DelayIteration aL, aR, MinTime, MaxTime, MinRate, MaxRate, MinFB, MaxFB, width, MinTone, MaxTone, RvbAmt, RvbTime, damping, spread, icount + 1, layers
  endif

  xout out1 + mix1, out2 + mix2
endop

opcode SwitchPort(kin:k, upport:k, dnport:i):k
  old:k init 0
  porttime:k = (kin < old ? dnport : upport)
  kout:k = portk(kin, porttime)
  old = kout
  xout kout
endop

instr 1
  porttime:k = linseg:k(0, 0.001, 1)
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL
  // aL,aR diskin2 "SynthPad.wav",1,0,1
  // aL diskin2 "loop.wav",1,0,1
  // aR = aL

  MinTime:k = 1        // Minimum: Time, 0.001 to 10
  MaxTime:k = 1        // Maximum: Time, 0.001 to 10
  MinTime = portk(MinTime, MinTime)
  MaxTime = portk(MaxTime, MaxTime)
  spread:k init 1      // Spread, 0 to 4
  MinRate:k init 1     // Minimum: Rate, 0.001 to 10
  MaxRate:k init 1     // Maximum: Rate, 0.001 to 10
  MinFB:k init 0.95    // Minimum: Feedback, 0 to 0.999
  MaxFB:k init 0.95    // Maximum: Feedback, 0 to 0.999
  width:k init 0.5     // Pan width, 0 to 0.5
  MinTone:k init 11    // Minimum: Tone, 4 to 14
  MaxTone:k init 11    // Maximum: Tone, 4 to 14
  res:k = chnget:k("res")
  layers:k init 1      // Layers, 1 to 22

  dry:k init 0         // Dry, 0 to 4
  wet:k init 1         // Wet, 0 to 4
  GateActive:k init 1  // GateActive
  OnThreshold:k init 0.05 // On threshold, 0 to 1
  OffThreshold:k init 0.01 // Off threshold, 0 to 1
  RiseTime:k init 1    // Rise time, 0 to 10
  RelTime:k init 0.01  // Release time, 0 to 10

  RvbAmt:k init 0.06   // Amount, 0 to 0.2
  RvbTime:k init 7     // Time, 0.01 to 10
  damping:k init 0.5   // Damping, 0 to 1

  // gate
  if GateActive=1 then
  krms:k = rms((aL + aR) * 0.5)
  threshold:k init i(OnThreshold)
  kon:k = 1
  off:k = 0
  if krms > threshold then
  kgate:k = 1
  threshold = OnThreshold
  chnset off, "gating"
  else
  kgate = 0
  threshold = OffThreshold
  chnset kon, "gating"
  endif
  kgate = SwitchPort(kgate, RiseTime, 0.1)
  kgate = expcurve(kgate, 8)
  agate:a = interp(kgate)
  aL = aL * agate
  aR = aR * agate
  endif
  trig:k = trigger(GateActive, 0.5, 1)
  if trig=1 then
  chnset off, "gating"
  endif

  // reinitialising
  trig = changed(layers, spread)
  if trig=1 then
  reinit UPDATE
  endif
UPDATE:

  // call the udo
  out1:a, out2:a DelayIteration aL, aR, MinTime, MaxTime, MinRate, MaxRate, MinFB, MaxFB, width, MinTone, MaxTone, RvbAmt, RvbTime, damping, i(spread), 1, i(layers)
  rireturn

  outs ((out1 * wet) + (aL * dry)) * 3.9, ((out2 * wet) + (aR * dry)) * 3.9
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
