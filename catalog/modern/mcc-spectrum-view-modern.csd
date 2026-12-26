<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-spectrum-view-modern.csd: Filters Under the Microscope
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gcos@global:i = ftgen(0, 0, 131072, 11, 1)
giFFTSizes@global:i[] = fillarray:i(512, 1024, 2048, 4096, 8192)

instr 1
  FFTIndex:k init 2  // FFT size, 1 to 5: 512 | 1024 | 2048 | 4096 | 8192
  kFFTSize:k = giFFTSizes[FFTIndex - 1]
  kFFTSize init 1024
  porttime:k = linseg:k(0, 0.01, 0.05)
  kcf:k = 1000       // Frequency, 1 to 20000
  kcf = portk(kcf, porttime)
  res:k init 0.5     // Res./f back, -0.99 to 0.99
  ord:k init 8       // Ordinates, 1 to 80
  kQ:k init 1        // Q, 0.1 to 10
  sep:k init 1       // Separation, -3 to 3
  Mode1:k init 1     // Mode 1
  Mode2:k init 0     // Mode 2
  kMode:k = Mode1 + (Mode2 * 2)
  kMode init 1
  Bypass:k init 1    // Bypass
  LPF:k init 0       // Lowpass
  HPF:k init 0       // Highpass
  kBPF:k init 0      // Bandpass
  BRF:k init 0       // Bandreject
  LPFRes:k init 0    // Lowpass resonance
  Phaser:k init 0    // Phaser
  kComb:k init 0     // Comb
  Live:k init 1      // Live
  White:k init 0     // White noise
  Pink:k init 0      // Pink noise
  Sawtooth:k init 0  // Sawtooth
  Square:k init 0    // Square
  Pulse:k init 0     // Pulse
  kBuzz:k init 0     // Buzz
  OscillatorFreq:k = 300 // Oscillator frequency, 1 to 11025
  kNH:k init 40      // Number of harmonics, 1 to 80
  kLH:k init 1       // Lowest harmonic, 1 to 20
  Mul:k init 1       // Power mult, 0 to 2
  kPW:k init 0.005   // Pulse width, 0.005 to 0.995
  OscillatorFreq = portk(OscillatorFreq, porttime)

  Smooth:k init 0.5  // Smooth, 0 to 5
  kAudioGain:k = 0.1 // Audio gain, 0 to 5
  kAudioGain = portk(kAudioGain, porttime)

  if Live == 1 then
  Sig:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  elseif White == 1 then
  Sig = noise(1, 0)
  elseif Pink == 1 then
  Sig = pinkish(1)
  elseif Sawtooth == 1 then
  Sig = vco2(0.4, OscillatorFreq)
  elseif Square == 1 then
  Sig = vco2(0.4, OscillatorFreq, 2, 0.5)
  elseif Pulse == 1 then
  Sig = vco2(3, OscillatorFreq, 2, kPW)
  elseif kBuzz == 1 then
  Sig = gbuzz(3, OscillatorFreq, kNH, kLH, Mul, gcos)
  endif

  // Hide osc. freq control of not an oscillator
  if changed(Live, White, Pink) == 1 then
  if Live + White + Pink == 0 then
  chnset "visible(1)", "OscFreqID"
  else
  chnset "visible(0)", "OscFreqID"
  endif
  endif

  // Hide buzz controls if not buzz
  if changed(kBuzz) == 1 then
  if kBuzz == 1 then
  chnset "visible(1)", "Buzz1ID"
  chnset "visible(1)", "Buzz2ID"
  chnset "visible(1)", "Buzz3ID"
  else
  chnset "visible(0)", "Buzz1ID"
  chnset "visible(0)", "Buzz2ID"
  chnset "visible(0)", "Buzz3ID"
  endif
  endif

  // Hide buzz controls if not buzz
  if changed(Pulse) == 1 then
  if Pulse == 1 then
  chnset "visible(1)", "PWID"
  else
  chnset "visible(0)", "PWID"
  endif
  endif

  acf:a = interp(kcf)
  if changed(LPF, HPF, kBPF, BRF, LPFRes, Phaser, kComb) == 1 then
  reinit REINIT_FILTER
  endif
REINIT_FILTER:
  if i(LPF) == 1 then
  Sig = butlp(Sig, acf)
  Sig = butlp(Sig, acf)
  Sig = butlp(Sig, acf)
  Sig = butlp(Sig, acf)
  elseif i(HPF) == 1 then
  Sig = buthp(Sig, acf)
  Sig = buthp(Sig, acf)
  Sig = buthp(Sig, acf)
  Sig = buthp(Sig, acf)
  elseif i(kBPF) == 1 then
  Sig = butbp(Sig, acf, kcf * abs(1 - res))
  elseif i(BRF) == 1 then
  Sig = butbr(Sig, acf, kcf * abs(1 - res))
  elseif i(LPFRes) == 1 then
  Sig = moogladder(Sig, kcf, abs(res))
  elseif i(Phaser) == 1 then
  if changed(ord, kMode) == 1 then
  reinit UPDATE
  endif
UPDATE:
  Sig = phaser2(Sig, kcf, kQ, ord, kMode, sep, res)
  rireturn
  elseif i(kComb) == 1 then
  Sig = streson(Sig, kcf, res)
  // a_ delayr 1
  // aSig2 deltap3 a(1/kcf)
  // delayw aSig+aSig2*kres
  // aSig +=  aSig2
  endif

  if changed(kFFTSize) == 1 then
  reinit RESTART_FFT
  endif
RESTART_FFT:
  TabSize:i = i(kFFTSize)

  ampFFT:i = ftgen(1, 0, TabSize, 2, 0)

  // FFT attributes
  ifftsize:i = TabSize * 2
  overlap:i = ifftsize / 4
  winsize:i = ifftsize
  wintype:i = 1

  kgain:k init 6     // Y zoom, 0 to 99

  fSig:f = pvsanal(Sig * kgain * 2, ifftsize, overlap, winsize, wintype)
  fSig2:f = pvsblur(fSig, Smooth, 5)

  if metro(16) == 1 then
  flag:k = pvsftw(fSig2, ampFFT)
  endif
  if flag == 1 then
  chnset "tablenumber(1)", "ampFFT"
  endif

  aAudioGain:a = interp(kAudioGain)
  outs (Sig * aAudioGain) * 8.5, (Sig * aAudioGain) * 8.5

  if changed(Phaser) == 1 then
  if Phaser == 1 then
  chnset "visible(1)", "Phs1ID"
  chnset "visible(1)", "Phs2ID"
  chnset "visible(1)", "Phs3ID"
  chnset "visible(1)", "Phs4ID"
  chnset "visible(1)", "Phs5ID"
  else
  chnset "visible(0)", "Phs1ID"
  chnset "visible(0)", "Phs2ID"
  chnset "visible(0)", "Phs3ID"
  chnset "visible(0)", "Phs4ID"
  chnset "visible(0)", "Phs5ID"
  endif
  endif

  if changed(LPF, HPF, Bypass) == 1 then
  if LPF == 1 || HPF == 1 || Bypass == 1 then
  chnset "visible(0)", "ResID"
  else
  chnset "visible(1)", "ResID"
  endif
  endif

  if changed(Bypass) == 1 then
  if Bypass == 1 then
  chnset "visible(0)", "CFID"
  else
  chnset "visible(1)", "CFID"
  endif
  endif

  MOUSE_X:k = chnget:k("MOUSE_X")
  MOUSE_Y:k = chnget:k("MOUSE_Y")
  if changed(MOUSE_X, MOUSE_Y) == 1 then
  if MOUSE_X > 1 && MOUSE_X < 609 && MOUSE_Y > 1 && MOUSE_Y < 299 then
  MOUSEFreq:k = (MOUSE_X / 610) * (11025 * (1024 / kFFTSize))
  Spos:S = sprintfk("pos(%d, %d), text(%d Hz), visible(1)", limit:k(MOUSE_X, 0, 553), MOUSE_Y - 10, MOUSEFreq)
  chnset Spos, "MOUSEFreqID"
  else
  chnset "visible(0)", "MOUSEFreqID"
  endif
  endif

endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
