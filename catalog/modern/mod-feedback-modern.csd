<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-feedback-modern.csd: An Instrument Made of Feedback
// Øyvind Brandtsegg. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 65537, 10, 1)

// pvs ftables
gfftsize@global:i = 256
gFftTabSize@global:i = (gfftsize / 2) + 1
gfna@global:i = ftgen(0, 0, gFftTabSize, 7, 0, gFftTabSize, 0) // make ftable for pvs analysis
gfnf@global:i = ftgen(0, 0, gFftTabSize, 7, 0, gFftTabSize, 0) // make ftable for pvs analysis
gi1@global:i = ftgen(0, 0, gFftTabSize, 7, 1, gFftTabSize, 1) // all 1's
gfnaMod@global:i = ftgen(0, 0, gFftTabSize, 7, 0, gFftTabSize, 0) // make ftable for modified pvs data
gfnaMod1@global:i = ftgen(0, 0, gFftTabSize, 7, 0, gFftTabSize, 0) // make ftable for modified pvs data
gfnaMod2@global:i = ftgen(0, 0, gFftTabSize, 7, 0, gFftTabSize, 0) // make ftable for modified pvs data
gfnaMorf@global:i = ftgen(0, 0, 4, -2, gfnaMod2, gfnaMod1, gfnaMod2, gfnaMod1)

// auto level adjust

instr 91

  ain:a = diskin2:a("fox.wav", 1, 0, 1)                   // the live input

  Wet:k init 0.25                                         // Auto level: Dry wet, 0 to 1
  RefLevel:k = -9                                         // Auto level: Ref level, -96 to 0
  RefLevel = ampdbfs(RefLevel) * 0.66
  LevelRate:k = 2                                         // how fast can the level adjustments happen
  MaxLevelFact:k init 12                                  // Auto level: Maximum fact, 1 to 20
  LowThreshold:k = -50                                    // Auto level: Low threshold, -96 to 0
  LowThreshold = ampdbfs(LowThreshold)

  rmsOut:k init 1
  kLevel:k init 1
  aLevel:a init 1
  rmsIn:k = rms(ain)
  rmsIn = rmsIn * 2.5                                     // empirical calibration
  kLevel = divz:k(RefLevel, rmsIn, 1)                     // calculate new output level
  kLevel = (rmsIn < LowThreshold ? 1 : kLevel)            // do not amplify more if input signal is below noise threshold
  kLevel = limit:k(kLevel, 0, MaxLevelFact)               // limit output level range
  kLevel = tonek(kLevel, LevelRate)
  aLevel = interp(kLevel)
  aLevel = tone(aLevel, LevelRate)
  aout:a = ain * aLevel
  aout = (aout * Wet) + ain * (1 - Wet)
  chnset aout, "audio1"

endin

// adaptive EQ
instr 93

  ain:a = chnget:a("audio1")
  denorm ain

  wtype:i = 1
  fsin:f = pvsanal(ain, gfftsize, gfftsize / 4, gfftsize, wtype)
  flag:k = pvsftw(fsin, gfna, gfnf)                       // export amps and freqs to table,

  // input parameters
  pvsNumBands:k init 3                                    // Adaptive EQ: Number of bands, 1 to 20
  pvsAmpMod:k init 0.61                                   // Adaptive EQ: Attenuation, 0 to 1
  pvsResponseTime:k init 1.6                              // Adaptive EQ: Response time, 0.8 to 4
  pvsSmoothTime:k init 0.45                               // Adaptive EQ: Smooth time, 0.01 to 0.5
  pvsResponseCps:k = divz:k(1, pvsResponseTime, 1)
  kmetro:k = metro(pvsResponseCps)
  doflag:k init 0
  doflag = doflag + kmetro
  kswitch:k init 1
  kswitch = (kswitch == 1 ? kswitch + kmetro : kswitch - kmetro)

  // copy pvs data from table to array
  // modify amplitude of single bin
  // repeat the above N number of times
  // transfer array to pvs data

  if (doflag > 0) && (flag > 0) then
  // copy pvs data from table to array
  kArr2:k[] init gFftTabSize - 2
  kArrM:k[] init gFftTabSize - 2
  copyf2array kArr2, gfna
  copyf2array kArrM, gi1

  kcount:k = 0
process:
  kMax:k, MaxIndx:k maxarray kArr2
  kArr2[MaxIndx] = 0
  kArrM[MaxIndx] = 0
  kcount = kcount + 1
  if kcount < pvsNumBands then
  kgoto process
  endif

  if kswitch == 1 then
  copya2ftab kArrM, gfnaMod2
  reinit morftable
  else
  copya2ftab kArrM, gfnaMod1

  reinit morftable
  endif

  doflag = 0
  endif

morftable:
  iswitch:i = i(kswitch)
  kikinterp:k = pvsSmoothTime * pvsResponseTime
  kinterp:i = i(kikinterp)
  morfindx:k = linseg:k(iswitch, kinterp, iswitch + 1, 1, iswitch + 1)
  ftmorf morfindx, gfnaMorf, gfnaMod
  rireturn

  // resynth unmodified
  clean:a = pvsynth(fsin)
  // modify and resynth
  fsout:f = pvsmaska(fsin, gfnaMod, pvsAmpMod)
  mod:a = pvsynth(fsout)
  chnset mod, "audio1"

endin

// A homing filter, the filter's cutoff frequency slowly homes in on the most prominent frequency/pitch

instr 95
  a1:a = chnget:a("audio1")
  adenorm:a = rnd31:a(1, 1)
  a1 = a1 + (adenorm * 0.00000000000000000001)

  Wet:k init 1                                            // Homing filter: Dry wet, 0 to 1
  FiltFreq:k init 0.4                                     // Homing filter: Rate, 0.05 to 2
  Strength1:k init 0.4                                    // Homing filter: Amount 1, 0 to 1
  FiltQ1:k init 0.55                                      // Homing filter: Q1, 0.01 to 0.8
  Strength2:k init 0.4                                    // Homing filter: Amount 2, 0 to 1
  FiltQ2:k init 0.55                                      // Homing filter: Q2, 0.01 to 0.8
  Strength3:k init 0.4                                    // Homing filter: Amount 3, 0 to 1
  FiltQ3:k init 0.55                                      // Homing filter: Q3, 0.01 to 0.8

  amp:k = rms(a1)
  acps:a, lock:a plltrack a1, 0.3, 20, 0.33, 20, 1500, 0.000000000000000000001
  cps1:k = downsamp(acps)
  kcps:k = limit:k(cps1, 20, 15000)
  kcps = tonek(kcps, FiltFreq)
  amp = tonek(amp * 50, FiltFreq)
  // atest  oscil kamp, kcps, giSine
  damp:k = 1 - (amp * Strength1)
  kgain:k = limit:k(damp, 0.01, 1)
  a2:a = pareq(a1, kcps, kgain, FiltQ1)

  amp = rms(a2)
  hopsize:i = 512
  medianSize:i = hopsize
  cps2a:k, amp2:k ptrack a2, hopsize
  cps2b:k init 100
  cps2b = (cps2a > 1400 ? cps2b : cps2a)                  // avoid high intermittencies
  cps2:k init 100
  cps2 = (amp < 0.04 ? cps2 : cps2b)                      // don't track (keep last value) at low amplitude
  cps2 = mediank(cps2, medianSize, medianSize)

  // acps,alock plltrack a2, 0.3
  // kcps  downsamp acps
  kcps = limit:k(cps2, 20, 15000)
  kcps = tonek(kcps, FiltFreq)
  amp = tonek(amp * 50, FiltFreq)
  damp = 1 - (amp * Strength2)
  kgain = limit:k(damp, 0.01, 1)
  a3:a = pareq(a2, kcps, kgain, FiltQ2)

  acps, lock plltrack a3, 0.3, 20, 0.33, 20, 1500, 0.000000000000000000001
  cps3:k = downsamp(acps)

  // Stest  sprintfk "cps 1,2,3 %i %i %i", kcps1, kcps2, kcps3
  // ktick  metro 1
  // puts Stest, ktick+1

  kcps = limit:k(cps3, 20, 15000)
  kcps = tonek(kcps, FiltFreq)
  amp = tonek(amp * 50, FiltFreq)
  // atest  oscil kamp, kcps, giSine
  damp = 1 - (amp * Strength3)
  kgain = limit:k(damp, 0.01, 1)
  a4:a = pareq(a3, kcps, kgain, FiltQ3)
  aout:a = a4 * Wet + (a1 * (1 - Wet))

  chnset aout, "audio1"
endin

instr 97
  a1:a = chnget:a("audio1")
  kvol:k init -5                                          // Master, -10 to 6
  kvol = tonek(ampdbfs(kvol), 10)
  avol:a = interp(kvol)
  avol = butterlp(avol, 20)
  outs (a1 * avol) * 0.22, (a1 * avol) * 0.22
endin
</CsInstruments>
<CsScore>
i 91 0 60  // autolevel
i 93 0 60  // adaptive eq
i 95 0 60  // homing filter
i 97 0 60  // output
e
</CsScore>
</CsoundSynthesizer>
