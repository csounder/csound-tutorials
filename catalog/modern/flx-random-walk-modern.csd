<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-random-walk-modern.csd: Random Walk
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 1                       // change to zero for always changing results

// settings for pitches
// define the pitch street in octave notation
gLowestPitch@global:i = 7
gHighestPitch@global:i = 9
// set pitch startpoint, deviation range and the first direction
gStartPitch@global:i = 8
gPitchDev@global:k init 0.2  // random range for next pitch
gPitchDir@global:k init 0.1  // positive = upwards

// settings for density
// define the maximum and minimum density (notes per second)
gLowestDens@global:i = 1
gHighestDens@global:i = 8
// set first density
gStartDens@global:i = 3
// set possible deviation in range 0..1
// 0 = no deviation at all
// 1 = possible deviation is between half and twice the current density
gDensDev@global:k init 0.5
// set direction in the same range 0..1
// (positive = more dense, shorter notes)
gDensDir@global:k init 0.1

// instrument for random walk
instr walk
  // set initial values
  kPitch:k init gStartPitch
  Dens:k init gStartDens
  // trigger impulses according to density
  Trig:k = metro(Dens)
  // if the metro ticks
  if Trig == 1 then
  // 1) play current note
  event "i", "play", 0, 1.5 / Dens, kPitch
  // 2) calculate next pitch
  // define boundaries according to direction
  LowPchBound:k = gPitchDir < 0 ? -gPitchDev + gPitchDir : -gPitchDev
  HighPchBound:k = gPitchDir > 0 ? gPitchDev + gPitchDir : gPitchDev
  // get random value in these boundaries
  PchRnd:k = random:k(LowPchBound, HighPchBound)
  // add to current pitch
  kPitch += PchRnd
  // change direction if maxima are crossed, and report
  if kPitch > gHighestPitch && gPitchDir > 0 then
  gPitchDir = -gPitchDir
  elseif kPitch < gLowestPitch && gPitchDir < 0 then
  gPitchDir = -gPitchDir
  endif
  // 3) calculate next density (= metro frequency)
  // define boundaries according to direction
  LowDensBound:k = gDensDir < 0 ? -gDensDev + gDensDir : -gDensDev
  HighDensBound:k = gDensDir > 0 ? gDensDev + gDensDir : gDensDev
  // get random value in these boundaries
  DensRnd:k = random:k(LowDensBound, HighDensBound)
  // get multiplier (so that kDensRnd=1 yields to 2, and kDens=-1 to 1/2)
  DensMult:k = 2^DensRnd
  // multiply with current duration
  Dens *= DensMult
  // avoid too high values and too low values
  Dens = Dens > gHighestDens * 1.5 ? gHighestDens * 1.5 : Dens
  Dens = Dens < gLowestDens / 1.5 ? gLowestDens / 1.5 : Dens
  // change direction if maxima are crossed
  if (Dens > gHighestDens && gDensDir > 0) || (Dens < gLowestDens && gDensDir < 0) then
  gDensDir = -gDensDir
  if Dens > gHighestDens then
  else
  endif
  endif
  endif
endin

// instrument to play one note
instr play
  // get note as octave and calculate frequency and panning
  Oct:i = p4
  Freq:i = cpsoct(Oct)
  iPan:i = ntrpol:i(0, 1, Oct, gLowestPitch, gHighestPitch)
  // calculate mode filter quality according to duration
  iQ:i = ntrpol:i(10, 400, p3, 0.15, 1.5)
  // generate tone and throw out
  Imp:a = mpulse(1, p3)
  aMode:a = mode(Imp, Freq, iQ)
  aOut:a = linen:a(aMode, 0, p3, p3 / 4)
  aL:a, aR:a pan2 aOut, iPan
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i "walk" 0 36
</CsScore>
</CsoundSynthesizer>
