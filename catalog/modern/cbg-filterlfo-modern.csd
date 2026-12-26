<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-filterlfo-modern.csd: Filter with an LFO
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by the host

// Author: Iain McCurdy (2013)

opcode resony2(ain:a, kbf:k, kbw:k, num:i, sep:k, sepmode:i, scl:i):a

  // IF 'Octaves (Total)' MODE SELECTED...
  if sepmode == 0 then
  reScale:i = divz:i(num, num - 1, 1) // prevent error if number of filters = zero
  sep = sep * reScale        // rescale separation

  // IF 'Hertz' MODE SELECTED...
  elseif sepmode == 1 then
  num = num + 1
  sep = num

  // IF 'Octaves (Adjacent)' MODE SELECTED...
  elseif sepmode == 2 then
  reScale = divz:i(num, num - 1, 1) // prevent error if number of filters = zero
  sep = sep * reScale        // rescale separation
  sep = sep * (num - 1)      // rescale separation interval according to the number of filters chosen
  sepmode = 0
  endif

  aout:a = resony(ain, kbf, kbw, num, sep, sepmode, scl, 0)
  xout aout
endop

instr 1
  porttime:k = linseg:k(0, 0.001, 1)

  kcf:k = 300                // Frequency, 1 to 20000
  kcf = portk(kcf, porttime * 0.05)
  res:k = 0.75               // Resonance, 0 to 1
  model:k init 6             // Model, 1 to 8: Tone | Butterworth | Moogladder | cl-Butterworth | cl-Chebychev I | resonz | phaser2 | resony
  type:k init 1              // Type, 1 to 2: Low-pass | High-pass
  resync:k init 0            // Resync

  mix:k init 1               // Mix, 0 to 1
  level:k init 0.2           // Level, 0 to 1

  pbr:k init 1               // Clfilt: Ripple, 0.1 to 50

  npol:k init 2              // Clfilt: Number of poles, 2 to 80

  kq:k init 3                // Phaser 2: Q, 0.0001 to 4
  kmode:k init 1             // Phaser 2: Separation mode, 1 to 2: Equal | Power

  kmode init i(kmode) - 1
  sep:k = 0.9                // Phaser 2: Separation, -3 to 3
  feedback:k = chnget:k("feedback")
  ord:k init 8               // Phaser 2: Number of orders, 1 to 256

  // resony
  kbw:k init 13              // Resony: Bandwidth, 0.01 to 1000
  num:k init 10              // Resony: Number, 1 to 80
  sepR:k init 2              // Resony: Separation octave, -11 to 11
  sepR2:k init 24            // Resony: Separation semitones, -48 to 48
  sepmode:k = 1              // Resony: Separation mode, 1 to 3: octs.total | hertz | octs.adjacent
  sepmode = sepmode - 1

  scl:k = 2                  // Resony: Scaling mode, 1 to 3: none | peak response | RMS
  scl = scl - 1

  // kbalance    chnget    "balance"

  LFOtype:k init 3           // LFO: 2, 1 to 8: Sine | Triangle | Square[bi] | Square[uni] | Saw Up | Saw Down | Rand.S&H | Rand.Spline
  LFOamp:k = 0.67            // LFO: Amplitude, 0 to 9
  LFOamp = portk(LFOamp, porttime * 0.05)
  LFOBPM:k init 60           // LFO: BPM, 0 to 480
  LFOBPMDiv:k init 1         // LFO: BPM division, 1 to 64
  LFOcps:k = (LFOBPM * 4) / (60 * LFOBPMDiv)
  LFOport:k init 0.005       // LFO: Portamento, 0 to 0.1

  LFOtype2:k init 8          // LFO: Type, 1 to 8: Sine | Triangle | Square[bi] | Square[uni] | Saw Up | Saw Down | Rand.S&H | Rand.Spline
  LFOamp2:k = 2.5            // LFO: Amplitude 2, 0 to 9
  LFOamp2 = portk(LFOamp2, porttime * 0.05)
  LFOBPM2:k init 1           // LFO: BPM 2, 0 to 480
  LFOBPMDiv2:k init 1        // LFO: BPM division 2, 1 to 64
  LFOcps2:k = (LFOBPM2 * 4) / (60 * LFOBPMDiv2)
  LFOport2:k init 0.001      // LFO: Portamento 2, 0 to 0.1

  RateLink:k init 0          // Link rates
  if RateLink=1 then
  trig1:k = changed(LFOBPM)
  trig2:k = changed(LFOBPM2)
  if trig1=1 then
  chnset LFOBPM, "LFOBPM2"
  elseif trig2=1 then
  chnset LFOBPM2, "LFOBPM"
  endif
  endif

  input:k init 2             // Input, 1 to 3: Live | Tone | Noise
  if input=1 then
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL
  elseif input=2 then
  aL = vco2(0.2, 150)
  aR = aL
  else
  aL = pinkish(0.2)
  aR = pinkish(0.2)
  endif

  // retriggering for i-rate variable

  trig:k = changed(npol, pbr, LFOtype, LFOtype2, model, type, ord, kmode, scl, num, sepmode, resync, LFOBPMDiv, LFOBPMDiv2, RateLink)
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:

  // LFO
  if i(LFOtype) == 7 then
  klfo:k = randomh:k(-LFOamp, LFOamp, LFOcps)
  elseif i(LFOtype) == 8 then
  klfo = jspline:k(LFOamp, LFOcps, LFOcps * 5)
  else
  klfo = lfo:k(LFOamp, LFOcps, i(LFOtype) - 1)
  endif
  klfo = portk(klfo, porttime * LFOport)
  // kcf        limit    kcf * octave(klfo),20,sr/2

  // LFO2
  if i(LFOtype2) == 7 then
  lfo2:k = randomh:k(-LFOamp2, LFOamp2, LFOcps2)
  elseif i(LFOtype2) == 8 then
  lfo2 = jspline:k(LFOamp2, LFOcps2, LFOcps2 * 5)
  else
  lfo2 = lfo:k(LFOamp2, LFOcps2, i(LFOtype2) - 1)
  endif
  lfo2 = portk(lfo2, porttime * LFOport2)
  kcf = limit:k(kcf * octave(klfo) * octave(lfo2), 20, sr / 2)

  // filter model select
  if i(model) == 1 then
  if i(type) == 1 then       // tone
  FiltL:a = tone(aL, kcf)
  FiltR:a = tone(aR, kcf)
  else
  FiltL = atone(aL, kcf)
  FiltR = atone(aR, kcf)
  endif
  elseif i(model) == 2 then  // butterworth
  if i(type) == 1 then
  FiltL = butlp(aL, kcf)
  FiltR = butlp(aR, kcf)
  else
  FiltL = buthp(aL, kcf)
  FiltR = buthp(aR, kcf)
  endif
  elseif i(model) == 3 then  // moogladder
  res = scale(res, 0.95, 0)
  FiltL = moogladder(aL, kcf, res)
  FiltR = moogladder(aR, kcf, res)
  elseif i(model) == 4 then  // cl-butterworth
  if i(type) == 1 then
  FiltL = clfilt(aL, kcf, 0, i(npol))
  FiltR = clfilt(aR, kcf, 0, i(npol))
  else
  FiltL = clfilt(aL, kcf, 1, i(npol))
  FiltR = clfilt(aR, kcf, 1, i(npol))
  endif
  elseif i(model) == 5 then  // cl-chebychev I
  if i(type) == 1 then
  FiltL = clfilt(aL, kcf, 0, i(npol), 1, i(pbr))
  FiltR = clfilt(aR, kcf, 0, i(npol), 1, i(pbr))
  else
  FiltL = clfilt(aL, kcf, 1, i(npol), 1, i(pbr))
  FiltR = clfilt(aR, kcf, 1, i(npol), 1, i(pbr))
  endif
  elseif i(model) == 6 then  // resonz
  res = logcurve(res, 4)
  kbw = scale(1 - res, 3, 0.1)
  FiltL = resonz(aL, kcf, kcf * kbw, 1)
  FiltR = resonz(aR, kcf, kcf * kbw, 1)
  elseif i(model) == 7 then  // phaser2
  feedback = scale(res, 0.99, 0)
  FiltL = phaser2(aL, kcf, kq, ord, kmode, sep, feedback) // PHASER2 is applied to the left channel
  FiltR = phaser2(aR, kcf, kq, ord, kmode, sep, feedback) // PHASER1 is applied to the right channel
  elseif i(model) == 8 then  // resony
  // CALL resony2 UDO
  FiltL = resony2(aL, kcf, kbw, i(num), sepR, i(sepmode), i(scl))
  FiltR = resony2(aR, kcf, kbw, i(num), sepR, i(sepmode), i(scl))
  endif

  rireturn

  aL = ntrpol:a(aL, FiltL, mix)
  aR = ntrpol:a(aR, FiltR, mix)
  outs (aL * level) * 28, (aR * level) * 28
endin

instr UpdateWidgets
  sepR:k init 2              // Resony: Separation octave, -11 to 11
  sepR2:k init 24            // Resony: Separation semitones, -48 to 48
  trig1:k = changed(sepR)
  trig2:k = changed(sepR2)
  if trig1 == 1 then
  chnset sepR * 12, "sepR2"
  elseif trig2 == 1 then
  chnset sepR2 / 12, "sepR"
  endif
endin

instr 1000                   // launches plant popups

  launch:k init 0

  pressed:k = chnget:k("clfiltButton")
  if changed(pressed) == 1 then

  endif
  pressed = chnget:k("phaser2Button")
  if changed(pressed) == 1 then

  endif
  pressed = chnget:k("resonyButton")
  if changed(pressed) == 1 then

  endif

  launch = 1

endin
</CsInstruments>
<CsScore>
i 1               0 40
i "UpdateWidgets" 0 40
i 1000            0 36  // plant pop-ups
</CsScore>
</CsoundSynthesizer>
