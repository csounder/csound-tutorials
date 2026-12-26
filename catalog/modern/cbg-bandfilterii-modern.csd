<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-bandfilterii-modern.csd: Band Filter: A High-Pass and a Low-Pass Together
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by host

// Author: Iain McCurdy (2015)

opcode HighpassNetwork(aL:a, aR:a, HPF:k, HPF_res:k, HPF_type:k):(a, a)
  if HPF_type == 1 then
  aL = atone(aL, cpsoct(HPF))
  aR = atone(aR, cpsoct(HPF))
  elseif HPF_type == 2 then
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  elseif HPF_type == 3 then
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  elseif HPF_type == 4 then
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  elseif HPF_type == 5 then
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  aL = buthp(aL, cpsoct(HPF))
  aR = buthp(aR, cpsoct(HPF))
  elseif HPF_type == 6 then
  aL = bqrez(aL, cpsoct(HPF), 1 + (HPF_res * 40), 1)
  aR = bqrez(aR, cpsoct(HPF), 1 + (HPF_res * 40), 1)
  endif
  xout aL, aR
endop

opcode LowpassNetwork(aL:a, aR:a, LPF:k, LPF_res:k, LPF_type:k):(a, a)
  if LPF_type == 1 then
  aL = tone(aL, cpsoct(LPF))
  aR = tone(aR, cpsoct(LPF))
  elseif LPF_type == 2 then
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  elseif LPF_type == 3 then
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  elseif LPF_type == 4 then
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  elseif LPF_type == 5 then
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  aL = butlp(aL, cpsoct(LPF))
  aR = butlp(aR, cpsoct(LPF))
  elseif LPF_type == 6 then
  aL = moogladder(aL, cpsoct(LPF), LPF_res)
  aR = moogladder(aR, cpsoct(LPF), LPF_res)
  endif
  xout aL, aR
endop

instr 1
  shift:k init 0.5     // shift
  width:k init 0.3     // width
  kgain:k init 1       // Gain, 0 to 1
  PassRej:k init 1     // Pass rej, 1 to 3: Bandpass | Bandreject | Bypass

  TestSound:k init 0   // Test sound
  Smoothing:k init 0.03 // Smoothing, 0 to 0.1

  LPF_type:k init 2    // LPF type
  HPF_type:k init 2    // HPF type

  LPF_res:k init 0     // Lowpass resonance, 0 to 1
  HPF_res:k init 0     // Highpass resonance, 0 to 1

  LPF_active:k init 1  // Lowpass active
  HPF_active:k init 1  // Highpass active

  if changed(HPF_type) == 1 then
  if HPF_type == 6 then

  else

  endif
  endif

  if changed(LPF_type) == 1 then
  if LPF_type == 6 then

  else

  endif
  endif

  Lim1:k = limit:k(scale:k(limit:k(shift - (width * shift), 0, 1), 14, 4), 4, 14)
  Lim2:k = limit:k(scale:k(limit:k(shift + (width * shift), 0, 1), 14, 4), 4, 14)

  if TestSound == 1 then
  aL:a = pinkish(0.5)  // use for testing
  aR:a = pinkish(0.5)  // use for testing
  else
  aL = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR = aL
  endif

  porttime:k = linseg:k(0, 0.01, 1)
  porttime *= Smoothing
  Lim1 = portk(Lim1, porttime)
  Lim2 = portk(Lim2, porttime)

  if PassRej == 1 then
  if HPF_active == 1 then
  aL, aR HighpassNetwork aL, aR, Lim1, HPF_res, HPF_type
  endif
  if LPF_active == 1 then
  aL, aR LowpassNetwork aL, aR, Lim2, LPF_res, LPF_type
  endif
  elseif PassRej == 2 then
  if HPF_active == 1 then
  aL1:a, aR1:a HighpassNetwork aL, aR, Lim2, HPF_res, HPF_type
  endif
  if LPF_active == 1 then
  aL2:a, aR2:a LowpassNetwork aL, aR, Lim1, LPF_res, LPF_type
  endif
  aL1, aR1, aL2, aR2 init 0
  aL = sum:a(aL1, aL2)
  aR = sum:a(aR1, aR2)
  clear aL1, aR1, aL2, aR2
  endif

  outs aL * kgain, aR * kgain

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
