<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-delay-grains-modern.csd: Every Grain with Its Own Delay
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2013)

// window functions
gwfn1@global:i = ftgen(0, 0, 131072, 9, 0.5, 1, 0)  // half sine
gwfn2@global:i = ftgen(0, 0, 131072, 7, 0, 3072, 1, 128000, 0) // percussive - straight segments
gwfn3@global:i = ftgen(0, 0, 131072, 16, 0, 3072, 0, 1, 128000, -2, 0) // percussive - exponential segments
gwfn4@global:i = ftgen(0, 0, 131072, 7, 0, 3536, 1, 124000, 1, 3536, 0) // gate - with anti-click ramp up and ramp down segments
gwfn5@global:i = ftgen(0, 0, 131072, 7, 0, 128000, 1, 3072, 0) // reverse percussive - straight segments
gwfn6@global:i = ftgen(0, 0, 131072, 5, 0.001, 128000, 1, 3072, 0.001) // reverse percussive - exponential segments
gwfn7@global:i = ftgen(0, 0, 131072, 20, 2, 1)      // hanning window
gwindows@global:i = ftgen(0, 0, 8, -2, gwfn7, gwfn1, gwfn2, gwfn3, gwfn4)

gBufL@global:i = ftgen(0, 0, 1048576, -2, 0)        // function table used for storing audio
gBufR@global:i = ftgen(0, 0, 1048576, -2, 0)        // function table used for storing audio

ggaussian@global:i = ftgen(0, 0, 4096, 20, 6, 1, 1) // a gaussian distribution

gGMixL@global:a, gGMixR@global:a init 0             // initialise stereo grain signal

instr 1                                             // grain triggering instrument
  GSize1:k init 0.01                                // Set 1: G size, 0.005 to 2
  GSize2:k init 0.01                                // Set 2: G size, 0.005 to 2
  Dens:k init 50                                    // Density, 0.2 to 2000
  Dly1:k init 0.01                                  // Set 1: Delay, 0 to 5
  Dly2:k init 0.01                                  // Set 2: Delay, 0 to 5
  Trns1:k init 0                                    // Set 1: Transpose, -12 to 12
  Trns2:k init 0                                    // Set 2: Transpose, -12 to 12
  PanSpread:k init 0.5                              // Pan spread, 0 to 1
  AmpSpread:k init 0.5                              // Amplitude: Spread, 0 to 1
  FiltSpread:k init 0.5                             // Filter spread, 0 to 1
  reverse:k init 0                                  // Reversal probability, 0 to 1
  ampdecay:k init 0.5                               // Amplitude: Decay, 0 to 1
  kwindow:k init 1                                  // Window, 1 to 5: Hanning | Half Sine | Decay 1 | Decay 2 | Gate
  DlyDst:k init 1                                   // Delay distribution, 1 to 3: Exp. | Lin. | Log
  mix:k init 1                                      // Mix, 0 to 1
  level:k init 1                                    // Level, 0 to 2

  aL:a = diskin2:a("fox.wav", 1, 0, 1)              // the live input
  aR:a = aL
  outs aL * level * (1 - mix), aR * level * (1 - mix)

  // write to buffer tables
  len:i = ftlen(gBufL)                              // table length (in samples)
  aptr:a = phasor:a(sr / len)                       // phase pointer used to write to table
  aptr = aptr * len                                 // rescale pointer according to table size
  tablew aL, aptr, gBufL                            // write audio to table
  tablew aR, aptr, gBufR                            // write audio to table
  kptr:k = downsamp(aptr)                           // downsamp pointer to k-rate

  trig:k = metro(Dens)                              // grain trigger

  // grain size
  GSize:k = random:k(0, 1)                          // random value 0 - 1
  // kGSize expcurve kGSize,50 ; exponentially redistribute range 0 - 1
  MinGSize:k = min:k(GSize1, GSize2)                // find minimum grain size limit
  MaxGSize:k = max:k(GSize1, GSize2)                // find maximum grain size limit
  GSize = scale(GSize, MaxGSize, MinGSize)          // rescale random value according to minimum and maximum limits

  // delay time
  Dly:k = random:k(0, 1)                            // uniform random value 0 - 1
  if DlyDst=1 then                                  // if delay time distribution is exponential
  Dly = expcurve(Dly, 100)                          // exponential distrubution range 0 - 1
  elseif DlyDst=3 then                              // .. or if logarithmic
  Dly = logcurve(Dly, 100)                          // exponential distrubution range 0 - 1
  endif                                             // (other linear so do not alter)
  if Dly1=Dly2 then
  MinDly:k = Dly1                                   // delays can't be the same value!!
  MaxDly:k = Dly2 + 0.001
  else
  MinDly = min:k(Dly1, Dly2)                        // find minimum delay time limit
  MaxDly = max:k(Dly1, Dly2)                        // find maximum delay time limit
  endif

  offset:i = 1 / sr                                 // delay offset (can't read at same location as write pointer!)
  Dly = scale(Dly, MaxDly, MinDly)                  // distribution rescaled to match the user defined limits

  // call grain
  // p1 p2         p3     p4   p5         p6       p7   p8              p9             p10       p11         p12     p13        p14         p15    p16
  schedkwhen trig, 0, 0, 2, Dly + 0.0001, GSize, kptr, PanSpread, reverse, Dly, MinDly + offset, MaxDly + 0.0001, ampdecay, level * mix, kwindow, AmpSpread, FiltSpread, Trns1, Trns2 // call grain instrument
endin

instr 2                                             // grain instrument
  GStart:i = p4                                     // grain start position (in samples)
  spread:i = p5                                     // random panning spread
  reverse:i = (rnd(1) > p6 ? 1 : -1)                // decide fwd/bwd status
  iwindow:i = table:i(p12 - 1, gwindows)            // amplitude envelope shape for this grain

  // amplitude control
  dly:i = p7                                        // delay time
  MinDly:i = p8                                     // minimum delay
  MaxDly:i = p9                                     // maximum delay
  ampdecay:i = p10                                  // amount of delaytime->amplitude attenuation
  level:i = p11                                     // grain output level
  AmpSpread:i = p13
  FiltSpread:i = p14

  Rto:i = divz:i(dly - MinDly, MaxDly - MinDly, 0)  // create delay:amplitude ration (safely)
  amp:i = (1 - Rto)^2                               // invert range
  amp = ntrpol:i(1, amp, ampdecay)                  // mix flat amplitude to scaled amplitude according to user setting
  RndAmp:i = random:i(1 - AmpSpread, 1)             // random amplitude value for this grain
  amp = amp * RndAmp                                // apply random amplitude

  // transposition
  Trns:i = random:i(p15, p16)
  Rto = semitone(Trns)
  if Rto > 1 then
  StrtOS:i = (Rto - 1) * sr * p3
  else
  StrtOS = 0
  endif

  aline:a = line:a(GStart - StrtOS, p3, GStart - StrtOS + (p3 * Rto * sr * reverse)) // grain pointer
  env:a = oscili:a(amp, 1 / p3, iwindow)            // amplitude envelope
  aL:a = tablei:a(aline, gBufL, 0, 0, 1)            // read audio from table
  aR:a = tablei:a(aline, gBufR, 0, 0, 1)            // read audio from table

  if FiltSpread > 0 then
  RndCfOct:i = random:i(14 - (FiltSpread * 10), 14)
  RndCf:i = cpsoct(RndCfOct)
  aL = butlp(aL, RndCf)
  aR = butlp(aR, RndCf)
  endif

  ipan:i = random:i(0.5 - (spread * 0.5), 0.5 + (spread * 0.5)) // random pan position for this grain
  gGMixL = gGMixL + (aL * env * ipan * level)       // left channel mix added to global variable
  gGMixR = gGMixR + (aR * env * (1 - ipan) * level) // right channel mix added to global variable
endin

instr 3                                             // output instrument (always on)
  outs gGMixL, gGMixR                               // send global audio signals to output
  clear gGMixL, gGMixR                              // clear global audio variables
endin
</CsInstruments>
<CsScore>
i 1 0 36  // read audio, write to buffers, call grains.
i 3 0 36  // output
</CsScore>
</CsoundSynthesizer>
