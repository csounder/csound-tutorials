<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-peeaaoooh-modern.csd: Peeaaoooh
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

opcode DelayLayer, a, akkkkkkkkkip
  InSig:a, Base:k, Shape:k, Interval:k, Scatter:k, Spread:k, SepMode:k, HPF:k, LPF:k, Feedback:k, Layers:i, iCount:i xin
  iRnd:i = random:i(-0.5, 0.5)     // i-time random value. A unique fixed value for each delay layer (and channel).
  kRnd:k = octave(iRnd * Scatter)  // scale random value by GUI widget control
  // select the separation mode
  if SepMode == 1 then             // linear
  Del:a = interp(limit:k(kRnd / (Base * semitone(Interval * (iCount - 1))), 1 / kr, 2))
  else                             // exponential
  Del = interp(limit:k(kRnd / (Base * semitone((Interval + 1)^iCount)), 1 / kr, 2))
  endif
  Amp:k = (iCount / Layers)^Shape
  buf:a delayr 2
  aWG:a = deltapi(Del)
  aWG = atone(aWG, HPF)
  aWG = tone(aWG, LPF)
  aWG = dcblock2(aWG)
  delayw InSig + (aWG * Feedback)
  if iCount < Layers then
  Mix:a = DelayLayer(InSig, Base, Shape, Interval, Scatter, 1 - Spread, SepMode, HPF, LPF, Feedback, Layers, iCount + 1)
  endif
  xout aWG * limit:k(Spread * 2, 0, 1) * Amp + Mix
  Mix = 0
endop

instr 1

  // read in widgets
  porttime:k = linseg:k(0, 0.001, 0.1)
  kBase:k = 50                     // Base, 0.5 to 1000
  iBase:i = 50                     // Base 2, 0.5 to 1000
  kBase init iBase
  kBase = portk(kBase, porttime)
  kInterval:k = 0.07               // Interval, 0.001 to 1
  iInterval:i = 0.07               // Interval 2, 0.001 to 1
  kinterval:k init iInterval
  kInterval = portk(kInterval, porttime)
  Scatter:k = 0                    // Scatter, 0 to 1
  Scatter = portk(Scatter, porttime)
  Spread:k init 0                  // Spread, 0 to 1
  Feedback:k init 0.95             // Feedback, 0 to 1.5
  Level:k init 1                   // Level, 0 to 2
  Layers:k init 8                  // Layers, 1 to 60
  Shape:k init 0                   // Shape, 0 to 3
  HPF:k init 20                    // Highpass, 20 to 20000
  LPF:k init 20000                 // Lowpass, 20 to 20000
  SepMode:k init 1                 // Separation mode, 1 to 2: Linear | Exponential
  PostHPF:k init 20                // Highpass 2, 20 to 20000
  PostLPF:k init 20000             // Lowpass 2, 20 to 20000
  Mix:k init 1                     // Mix, 0 to 1
  PrePostFilter:k init 2           // Pre post filter, 1 to 2: Pre-mix | Post-mix
  TestNoise:k init 0               // Test clicks

  if TestNoise == 1 then
  aL:a = dust2:a(1, 0.5 * randomi:k(0.5, 2, 1, 1))
  aR:a = dust2:a(1, 0.5 * randomi:k(0.5, 2, 1, 1))
  aL = butlp(aL, cpsoct(randomh:k(5, 11, 10)))
  aR = butlp(aR, cpsoct(randomh:k(5, 11, 10)))
  else
  aL = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR = aL
  endif

  // call delay stack (via a udo)
  if changed(Layers) == 1 then
  reinit UPDATE
  endif
UPDATE:
  AmpScl:i = sqrt(i(Layers))       // amplitude will be scaled according to the number of layers selected
  WG_L:a = DelayLayer(aL, kBase, Shape, kInterval, Scatter, 0.5 + Spread / 2, SepMode, HPF, LPF, Feedback, i(Layers))
  WG_R:a = DelayLayer(aR, kBase, Shape, kInterval, Scatter, 0.5 - Spread / 2, SepMode, HPF, LPF, Feedback, i(Layers))
  WG_L /= AmpScl                   // scale amplitude according to the number of layers chosen
  WG_R /= AmpScl
  rireturn

  // turn feedback knob red if greater than 1
  if trigger:k(Feedback, 1, 0) == 1 then // trigger to turn red
  chnset "colour(170, 60, 70)", "FeedbackID" // send message
  elseif trigger:k(Feedback, 1, 1) == 1 then // trigger to turn back to normal
  chnset "colour( 20, 60, 70)", "FeedbackID" // send message
  endif

  // prevent overloads
  kRMS:k = rms(WG_L)               // scan rms
  kOn:k = 1                        // on value (needs to be a k-rate var.)
  Off:k = 0                        // off value (needs to be a k-rate var.)
  Overload:k init 0                // Overload
  if kRMS > 0.9 then               // if rms exceeds a given value...
  chnset kOn, "Overload"           // turn on 'Overload' LED
  chnset Feedback - (0.00003), "Feedback" // decrement 'Feedback' slider. This will be repeated every k-cycle until rms is back below the threshold value prescribed above.
  elseif Overload == 1 then        // otherwise..., i.e. if 'Overload' LED is on but rms is beneath the threshold...
  chnset Off, "Overload"           // turn 'overload' LED off
  endif

  // global filtering can be applied to just the wet signal or a mixture of the wet and dry signals, according to a selection made using a combobox
  // pre-mixer filtering option
  if PrePostFilter == 1 then
  if PostHPF > 20 then             // if HPF is at its minimum value (20) bypass filtering to conserve CPU
  WG_L = buthp(WG_L, PostHPF)      // highpass filter left channel
  WG_R = buthp(WG_R, PostHPF)      // highpass fiter right channel
  endif
  if PostLPF < 20000 then          // if HPF is at its minimum value (20) bypass filtering to conserve CPU
  WG_L = butlp(WG_L, PostLPF)
  WG_R = butlp(WG_R, PostLPF)
  endif
  MixL:a = ntrpol:a(aL, WG_L, Mix)
  MixR:a = ntrpol:a(aR, WG_R, Mix)
  // pre-mixer filtering option
  elseif PrePostFilter == 2 then
  MixL = ntrpol:a(aL, WG_L, Mix)
  MixR = ntrpol:a(aR, WG_R, Mix)
  if PostHPF > 20 then
  MixL = buthp(MixL, PostHPF)
  MixR = buthp(MixR, PostHPF)
  endif
  if PostLPF < 20000 then
  MixL = butlp(MixL, PostLPF)
  MixR = butlp(MixR, PostLPF)
  endif
  endif

  outs (MixL * Level) * 0.38, (MixR * Level) * 0.38
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
