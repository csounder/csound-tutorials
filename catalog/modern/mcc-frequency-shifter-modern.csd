<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-frequency-shifter-modern.csd: Frequency Shifter with Feedback
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Iain McCurdy, 2012
// http://iainmccurdy.org/csound.html
// Frequency shifter effect based around the hilbert filter.

gsine@global:i = ftgen(0, 0, 4096, 10, 1)         // a sine wave shape
gcos@global:i = ftgen(0, 0, 4096, 11, 1)          // a cosine wave shape
gshapes@global:i = ftgen(0, 0, 8, -2, 0, 1, 2, 4, 5)

opcode FreqShifter(adry:a, mix:k, fshift:k, fback:k, ifn:i):a
  // read in input arguments
  Wet:k = limit:k(mix * 2, 0, 1)
  kDry:k = limit:k((1 - mix) * 2, 0, 1)
  aFS:a init 0                                    // initilise feedback signal (for first k-pass)
  ain:a = adry + (aFS * fback)                    // ADD FEEDBACK SIGNAL TO INPUT (AMOUNT OF FEEDBACK CONTROLLED BY 'Feedback Gain' SLIDER)
  areal:a, aimag:a hilbert ain                    // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other
  // quadrature oscillators. i.e. 90 out of phase with respect to each other
  // oututs opcode amplitude | freq. | function_table | initial_phase (optional;defaults to zero)
  asin:a = oscili:a(1, fshift, ifn, 0)
  acos:a = oscili:a(1, fshift, ifn, 0.25)
  // ring modulate each signal using the quadrature oscillators as modulators
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // upshifting output
  aFS = (mod1 - mod2)
  aout:a = sum:a(aFS * Wet, adry * kDry)          // create wet/dry mix
  xout aout                                       // send audio back to caller instrument
endop

opcode CabbageRadio2(S1:S, S2:S):k                // change opcode name and number is string variable inputs
  // add string inputs for the required number of inputs
  kon:k = 0
  off:k = 0
  ksum:k = 0
  trigsum:k = 0

  kS1:k = chnget:k(S1)
  ksum = ksum + kS1
  onS1:k = trigger(kS1, 0.5, 0)
  trigsum = trigsum + onS1
  kS2:k = chnget:k(S2)
  ksum = ksum + kS2
  onS2:k = trigger(kS2, 0.5, 0)
  trigsum = trigsum + onS2                        // add macro expansions for the required number of radio buttons

  if trigsum > 0 then

  if onS1 != 1 then
  chnset off, S1
  else
  val:k = 1
  endif
  if onS2 != 1 then
  chnset off, S2
  else
  val = 2
  endif                                           // add macro expansions for the required number of radio buttons

  endif

  val = (ksum=0 ? 0 : val)
  xout val
endop

instr 1
  porttime:k = linseg:k(0, 0.001, 1)
  off:k = 0
  mix:k init 0.5                                  // Mix, 0 to 1
  freq:k init -50                                 // Frequency, -4000 to 4000
  mult:k init 0.1                                 // Mult, -1 to 1
  kport:k init 0.1                                // Portamento, 0 to 30
  fshift:k = portk(freq * mult, porttime * kport)
  fback:k init 0.6                                // Feedback, 0 to 0.75
  level:k init 1                                  // Level, 0 to 1
  polarity:k init 1                               // Polarity, 1 to 3: Positive | Negative | Dual
  StereoMode:k = CabbageRadio2("r1", "r2")        // call UDO
  ZeroFreq:k init 0                               // Zero frequency
  trig:k = changed(ZeroFreq)
  if trig=1 then
  chnset off, "freq"
  endif
  ModOnOff:k init 0                               // LFO modulate frequency
  LFOShape:k init 7                               // Shape, 1 to 7: Sine | Triangle | Square | Saw Up | Saw Down | Rand.S&H | Rand.Spline
  LFORate:k init 1.5                              // Rate, 0 to 30
  LFOMin:k init -600                              // Minimum, -2000 to 2000
  LFOMax:k init 600                               // Maximum, -2000 to 2000
  PanSpread:k init 1                              // Pan modulation, 0 to 1
  SyncLFO:k init 0                                // Sync LFO

  input:k init 1                                  // Input, 1 to 3: Live | Tone | Noise
  if input=1 then
  a1:a = diskin2:a("fox.wav", 1, 0, 1)            // the live input
  a2:a = a1
  elseif input=2 then
  a1 = oscils(0.2, 300, 0)
  a2 = a1
  else
  a1 = pinkish(0.2)
  a2 = pinkish(0.2)
  endif

  if ModOnOff=1 then
  trig = changed(LFOShape, SyncLFO)
  if trig == 1 then
  reinit RESTART_LFO
  endif
RESTART_LFO:
  if i(LFOShape)=6 then
  LFOFreq:k = randomh:k(LFOMin, LFOMax, LFORate)
  elseif i(LFOShape)=7 then                       // random spline
  // kLFOFreq randomi kLFOMin,kLFOMax,kLFORate,1
  // kLFOFreq portk kLFOFreq,1/kLFORate
  LFOFreq = rspline:k(LFOMin, LFOMax, LFORate, LFORate * 2)
  else
  shape:i = table:i(i(LFOShape) - 1, gshapes)
  LFOFreq = lfo:k(1, LFORate, shape)
  LFOFreq = scale((LFOFreq * 0.5) + 0.5, LFOMin, LFOMax)
  endif
  rireturn
  endif

  fshift = fshift + LFOFreq

  trig = changed(StereoMode)
  if trig=1 then
  reinit RESTART_FREQUENCY_SHIFTERS
  endif
RESTART_FREQUENCY_SHIFTERS:
  if polarity=1 then                              // polarity is positive...
  a1 = FreqShifter(a1, mix, fshift, fback, gsine)
  if i(StereoMode)=2 then
  a2 = FreqShifter(a2, mix, fshift, fback, gcos)  // cosine version
  else
  a2 = FreqShifter(a2, mix, fshift, fback, gsine)
  endif
  elseif polarity=2 then                          // polarity is negative...
  a1 = FreqShifter(a1, mix, -fshift, fback, gsine)
  if i(StereoMode)=2 then
  a2 = FreqShifter(a2, mix, -fshift, fback, gcos) // cosine version
  else
  a2 = FreqShifter(a2, mix, -fshift, fback, gsine)
  endif
  else                                            // polarity is dual...
  aa:a = FreqShifter(a1, mix, fshift, fback, gsine) // positive
  if i(StereoMode)=2 then
  ab:a = FreqShifter(a2, mix, fshift, fback, gcos) // cosine version
  else
  ab = FreqShifter(a2, mix, fshift, fback, gsine)
  endif
  ac:a = FreqShifter(a1, mix, -fshift, fback, gsine) // negative
  if i(StereoMode)=2 then
  ad:a = FreqShifter(a2, mix, -fshift, fback, gcos) // cosine version
  else
  ad = FreqShifter(a2, mix, -fshift, fback, gsine)
  endif
  rireturn

  a1 = (aa + ac) * 0.5                            // sum positive and negative and attenuate
  a2 = (ab + ad) * 0.5
  endif

  if ModOnOff=1 then
  kpan:k = randomi:k(0.5 - (PanSpread * 0.5), 0.5 + (PanSpread * 0.5), LFORate, 1)
  kpan = portk(kpan, 1 / LFORate)
  a1 = a1 * sin(kpan * 1.5707963)
  a2 = a2 * cos(kpan * 1.5707963)
  // a1 = a1*kpan
  // a2 = a2*(1-kpan)
  endif

  a1 = a1 * level                                 // scale using level control
  a2 = a2 * level
  outs a1 * 0.38, a2 * 0.38
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
