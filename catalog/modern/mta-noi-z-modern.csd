<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-noi-z-modern.csd: mta-noi-z
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gCutoff1@global:k init 20000     // Set 1: Cutoff, 1 to 20000
gResonance1@global:k init 0.1    // Set 1: Resonance, 0 to 50
gCutoff2@global:k init 20000     // Set 2: Cutoff, 1 to 20000
gResonance2@global:k init 0.1    // Set 2: Resonance, 0 to 50
gDensity@global:k init 1000      // Density, 1 to 20000
gMod1FRQ@global:k init 1         // Modulator 1: Speed, 0.001 to 100
gMod2FRQ@global:k init 1         // Modulator 2: Speed, 0.001 to 100
gPanX@global:k init 0.5          // Pan: X, 0 to 1
gPanY@global:k init 0.5          // Pan: Y, 0 to 1
gGain@global:k init 0.5          // Gain, 0 to 1
gMod1toCTF1@global:k init 0      // Set 1: Modulator 1 to cutoff, 0 to 1
gMod1toCTF2@global:k init 0      // Set 2: Modulator 1 to cutoff, 0 to 1
gMod1toRes1@global:k init 0      // Set 1: Modulator 1 to resonance, 0 to 1
gMod1toRes2@global:k init 0      // Set 2: Modulator 1 to resonance, 0 to 1
gMod1toDense@global:k init 0     // Modulator 1: To density, 0 to 1
gMod1toFRQ1@global:k init 0      // Set 1: Modulator 1 to speed, 0 to 1
gMod1toFRQ2@global:k init 0      // Set 2: Modulator 1 to speed, 0 to 1
gMod1toAZ@global:k init 0        // Modulator 1: To angle, 0 to 1
gMod1toHeight@global:k init 0    // Modulator 1: To height, 0 to 1
gSmoothing1@global:k init 0      // Set 1: Smoothing, 0 to 2
gMod2toCTF1@global:k init 0      // Set 1: Modulator 2 to cutoff, 0 to 1
gMod2toCTF2@global:k init 0      // Set 2: Modulator 2 to cutoff, 0 to 1
gMod2toRes1@global:k init 0      // Set 1: Modulator 2 to resonance, 0 to 1
gMod2toRes2@global:k init 0      // Set 2: Modulator 2 to resonance, 0 to 1
gMod2toDense@global:k init 0     // Modulator 2: To density, 0 to 1
gMod2toFRQ1@global:k init 0      // Set 1: Modulator 2 to speed, 0 to 1
gMod2toFRQ2@global:k init 0      // Set 2: Modulator 2 to speed, 0 to 1
gMod2toAZ@global:k init 0        // Modulator 2: To angle, 0 to 1
gMod2toHeight@global:k init 0    // Modulator 2: To height, 0 to 1
gSmoothing2@global:k init 0      // Set 2: Smoothing, 0 to 2
gFilterRouting@global:k init 1   // Filter: Routing, 1 to 2: NOIZ | NOIZ+Inputs
gFilter1Type@global:k init 1     // Filter: Filter 1Type, 1 to 4: LPF | HPF | BRF | BPF
gFilter2Type@global:k init 1     // Filter: Filter 2Type, 1 to 4: LPF | HPF | BRF | BPF
gPanRouting@global:k init 1      // Pan: Routing, 1 to 2: NOIZ | NOIZ+Inputs
instr 1

  freq1:k = gCutoff1
  res1:k = gResonance1
  freq2:k = gCutoff2
  res2:k = gResonance2
  density:k = gDensity
  mdensity1:k = gMod1FRQ
  mdensity2:k = gMod2FRQ
  kaz:k = gPanX
  height:k = gPanY
  // kaz chnget "Azimuth"
  kgain:k = gGain
  Mod1toCTF1:k = gMod1toCTF1
  Mod1toCTF1 = portk(Mod1toCTF1, 0.001)
  Mod1toCTF2:k = gMod1toCTF2
  Mod1toCTF2 = portk(Mod1toCTF2, 0.001)
  Mod1toRes1:k = gMod1toRes1
  Mod1toRes1 = portk(Mod1toRes1, 0.001)
  Mod1toRes2:k = gMod1toRes2
  Mod1toRes2 = portk(Mod1toRes2, 0.001)
  Mod1toDense:k = gMod1toDense
  Mod1toDense = portk(Mod1toDense, 0.001)
  Mod1toFRQ1:k = gMod1toFRQ1
  Mod1toFRQ1 = portk(Mod1toFRQ1, 0.001)
  Mod1toFRQ2:k = gMod1toFRQ2
  Mod1toFRQ2 = portk(Mod1toFRQ2, 0.001)
  Mod1toAZ:k = gMod1toAZ
  Mod1toAZ = portk(Mod1toAZ, 0.001)
  Mod1toHeight:k = gMod1toHeight
  Mod1toHeight = portk(Mod1toHeight, 0.001)
  porttime1:k = gSmoothing1

  Mod2toCTF1:k = gMod2toCTF1
  Mod2toCTF1 = portk(Mod2toCTF1, 0.001)
  Mod2toCTF2:k = gMod2toCTF2
  Mod2toCTF2 = portk(Mod2toCTF2, 0.001)
  Mod2toRes1:k = gMod2toRes1
  Mod2toRes1 = portk(Mod2toRes1, 0.001)
  Mod2toRes2:k = gMod2toRes2
  Mod2toRes2 = portk(Mod2toRes2, 0.001)
  Mod2toDense:k = gMod2toDense
  Mod2toDense = portk(Mod2toDense, 0.001)
  Mod2toFRQ1:k = gMod2toFRQ1
  Mod2toFRQ1 = portk(Mod2toFRQ1, 0.001)
  Mod2toFRQ2:k = gMod2toFRQ2
  Mod2toFRQ2 = portk(Mod2toFRQ2, 0.001)
  Mod2toAZ:k = gMod2toAZ
  Mod2toAZ = portk(Mod2toAZ, 0.001)
  Mod2toHeight:k = gMod2toHeight
  Mod2toHeight = portk(Mod2toHeight, 0.001)
  porttime2:k = gSmoothing2

  inL:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_1:a = inL
  inR:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_2:a = inR

  // Modulators
  dmod1:k = randh:k(1, mdensity1) // Dummy Mod
  dmod1 = dmod1 + 0.5
  dmod1 = portk(dmod1, porttime1)
  dmod2:k = randh:k(1, mdensity2, 2) // Dummy Mod
  dmod2 = dmod2 + 0.5
  dmod2 = portk(dmod2, porttime2)

  mod1ds:k = scale(dmod1, 0, 1)
  mod2ds:k = scale(dmod2, 0, 1)

  Mod1toFRQ1 = ntrpol:k(k(1), mod1ds, Mod1toFRQ1)
  Mod1toFRQ2 = ntrpol:k(k(1), mod1ds, Mod1toFRQ2)
  Mod2toFRQ1 = ntrpol:k(k(1), mod2ds, Mod2toFRQ1)
  Mod2toFRQ2 = ntrpol:k(k(1), mod2ds, Mod2toFRQ2)

  mdense1:k = mdensity1 * Mod1toFRQ1 * Mod2toFRQ1
  mdense2:k = mdensity2 * Mod1toFRQ2 * Mod2toFRQ2

  mod1:k = randh:k(1, mdense1)
  mod1 = abs(mod1)
  mod1 = portk(mod1, porttime1)

  md2:k = randh:k(1, mdense2, 2)
  mod2:k = abs(md2)
  mod2 = portk(mod2, porttime2)

  modz1:k = scale(mod1, 180, -180)
  modz2:k = scale(mod2, 180, -180)
  modh1:k = scale(mod1, 40, -40)
  modh2:k = scale(mod2, 40, -40)
  mod1s:k = scale(mod1, 1, 0)
  mod2s:k = scale(mod2, 1, 0)

  // 1
  Mod1toCTF1 = ntrpol:k(k(1), mod1, Mod1toCTF1)
  Mod1toCTF2 = ntrpol:k(k(1), mod1, Mod1toCTF2)
  Mod1toAZ = ntrpol:k(k(0), modz1, Mod1toAZ)
  Mod1toHeight = ntrpol:k(k(0), modh1, Mod1toHeight)
  Mod1toDense = ntrpol:k(k(1), mod1s, Mod1toDense)
  Mod1toRes1 = ntrpol:k(k(1), mod1s, Mod1toRes1)
  Mod1toRes2 = ntrpol:k(k(1), mod1s, Mod1toRes2)
  // 2
  Mod2toCTF1 = ntrpol:k(k(1), mod2, Mod2toCTF1)
  Mod2toCTF2 = ntrpol:k(k(1), mod2, Mod2toCTF2)
  Mod2toAZ = ntrpol:k(k(0), modz2, Mod2toAZ)
  Mod2toHeight = ntrpol:k(k(0), modh2, Mod2toHeight)
  Mod2toDense = ntrpol:k(k(1), mod2s, Mod2toDense)
  Mod2toRes1 = ntrpol:k(k(1), mod2s, Mod2toRes1)
  Mod2toRes2 = ntrpol:k(k(1), mod2s, Mod2toRes2)

  dens:k = density * Mod1toDense * Mod2toDense
  freq1 = freq1 * Mod1toCTF1 * Mod2toCTF1
  freq2 = freq2 * Mod1toCTF2 * Mod2toCTF2
  kaz = 0 + Mod2toAZ + Mod1toAZ
  height = 0 + Mod2toHeight + Mod1toHeight
  res1 = res1 * Mod1toRes1 * Mod2toRes1
  res2 = res2 * Mod1toRes2 * Mod2toRes2

  noiz:a = dust2:a(0.5, dens)
  noiz = ntrpol:a(a(0), noiz, kgain)

  // Filters

  if gFilterRouting == 1 then    // just noise

  hp1:a, lp1:a, bp1:a, br1:a svn noiz, freq1, res1, 0.125
  filtL1:a = inL
  filtR1:a = inR

  if gFilter1Type == 1 then      // LPF
  filtn1:a = lp1
  elseif gFilter1Type == 2 then  // HPF
  filtn1 = hp1
  elseif gFilter1Type == 3 then  // BR
  filtn1 = br1
  elseif gFilter1Type == 4 then  // BP
  filtn1 = bp1
  endif

  hp2:a, lp2:a, bp2:a, br2:a svn filtn1, freq2, res2, 0.125
  filtL2:a = filtL1
  filtR2:a = filtR1

  if gFilter2Type == 1 then      // LPF
  filtn2:a = lp2
  elseif gFilter2Type == 2 then  // HPF
  filtn2 = hp2
  elseif gFilter2Type == 3 then  // BR
  filtn2 = br2
  elseif gFilter2Type == 4 then  // BP
  filtn2 = bp2
  endif

  else                           // noise + ins

  hp1, lp1, bp1, br1 svn noiz, freq1, res1, 0.125
  hpL1:a, lpL1:a, bpL1:a, brL1:a svn inL, freq1, res1, 0.125
  hpR1:a, lpR1:a, bpR1:a, brR1:a svn inR, freq1, res1, 0.125

  if gFilter1Type == 1 then      // LPF
  filtn1 = lp1
  filtL1 = lpL1
  filtR1 = lpR1
  elseif gFilter1Type == 2 then  // HPF
  filtn1 = hp1
  filtL1 = hpL1
  filtR1 = hpR1
  elseif gFilter1Type == 3 then  // BR
  filtn1 = br1
  filtL1 = brL1
  filtR1 = brR1
  elseif gFilter1Type == 4 then  // BP
  filtn1 = bp1
  filtL1 = bpL1
  filtR1 = bpR1
  endif

  hp2, lp2, bp2, br2 svn filtn1, freq2, res2, 0.125
  hpL2:a, lpL2:a, bpL2:a, brL2:a svn filtL1, freq2, res2, 0.125
  hpR2:a, lpR2:a, bpR2:a, brR2:a svn filtR1, freq2, res2, 0.125

  if gFilter2Type == 1 then      // LPF
  filtn2 = lp2
  filtL2 = lpL2
  filtR2 = lpR2
  elseif gFilter2Type == 2 then  // HPF
  filtn2 = hp2
  filtL2 = hpL2
  filtR2 = hpR2
  elseif gFilter2Type == 3 then  // BR
  filtn2 = br2
  filtL2 = brL2
  filtR2 = brR2
  elseif gFilter2Type == 4 then  // BP
  filtn2 = bp2
  filtL2 = bpL2
  filtR2 = bpR2
  endif
  endif

  if gPanRouting == 1 then       // Noise
  aout:a = filtn2
  outL:a, outR:a hrtfmove2 aout, kaz, height, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  outL = outL + filtL2
  outR = outR + filtR2
  else
  aout = filtn2 + filtL2 + filtR2
  outL, outR hrtfmove2 aout, kaz, height, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  endif

  outL = compress2(outL, outL, -200, -1, -1, 200, 0.00001, 0.00001, 0.00001)
  outR = compress2(outR, outR, -200, -1, -1, 200, 0.00001, 0.00001, 0.00001)

  outs outL, outR
endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
