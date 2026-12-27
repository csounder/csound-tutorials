<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-amber-modern.csd: Amber: Tremolo and Pan with a Filter
// Jonathan Walter. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gFrequency@global:k init 0.4    // Frequency, 0 to 1
gAMDepth@global:k init 0.5      // AM depth, 0 to 1
gLFO1toAM@global:k init 0.5     // LFO: Depth, 0 to 1
gSharpness@global:k init 1      // Sharpness, 0.05 to 1
gDryWet@global:k init 0.5       // Dry wet, 0.4 to 0.95
gRange@global:k init 0.5        // Range, 0 to 1
gSync@global:k init 0           // Sync
gModFrequency@global:k init 0.5 // Modulator: Frequency, 0 to 1
gSubdivision@global:k init 5    // Subdivision, 0 to 12
gPanAmount@global:k init 0.5    // Pan amount, 0 to 1
gPan@global:k init 0.5          // Pan, 0 to 1
gLowerLimit@global:k init 240   // Lower limit, 100 to 800
gUpperLimit@global:k init 3000  // Upper limit, 800 to 10000
gFilterAmount@global:k init 0   // Filter: Amount, 0 to 1
gResonance@global:k init 0.8    // Filter: Resonance, 0.4 to 0.95
gViewToggle@global:k init 0     // Filter: On
gModShape@global:k init 0.5     // Modulator: Modulation shape, 0 to 1
gLFO1Shape@global:k init 1      // LFO: Shape, 1 to 5: Sine | Triangle | Square | Saw Up | Saw Down
// gamod = 0

instr 1
  inL:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_1:a = inL
  inR:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_2:a = inR
  // variables
  amp1:k = 1
  porttime:k = 0.005
  // kcps1 chnget "LFOFreq"
  // kcps2 chnget "ARangeFreq"
  cps:k = gFrequency
  cps = portk(cps, porttime)
  kdw:k = gAMDepth
  kdw = portk(kdw, porttime)
  lfoam:k = gLFO1toAM
  bpm:k = chnget:k("HOST_BPM")  // get BPM from DAW
  bps:k = divz:k(60, bpm, 1)    // safely divide BPM to BPS (per second)
  kplay:k = chnget:k("IS_PLAYING") // get playback info from DAW
  sharp:k = gSharpness
  sharp = portk(sharp, porttime)
  mix:k = gDryWet
  mix = portk(mix, porttime)
  tog:k = gRange
  trg:k = changed(tog)
  tog2:k = gSync
  trg2:k = changed(tog2)
  // krndamt chnget "Random"
  kmod:k = gModFrequency
  subdiv:k = gSubdivision
  kpan:k = gPanAmount
  kpan = portk(kpan, porttime)
  ptog:k = gPan
  low:k = gLowerLimit
  kup:k = gUpperLimit
  flt:k = gFilterAmount
  res:k = gResonance
  bang:k = changed(ptog)
  bang2:k = changed(subdiv)
  view:k = gViewToggle
  bang3:k = changed(view)

  if view == 0 then             // Mod view

  else                          // Filter view

  endif

  freq:k = bps
  // FIGURE OUT MATH OF DOTTED NOTES - currently its the same as the triplets, which means I'm close but no cigar.
  if subdiv == 0 then           // whole note
  freq = freq
  endif
  if subdiv == 1 then           // half note dotted
  freq = (freq * 2) - (1 / 2) * freq
  endif
  if subdiv == 2 then           // half note
  freq = freq * 2
  endif
  if subdiv == 3 then           // quarter note triplet
  freq = (freq * 2) + 0.5 * (freq * 2)
  endif
  if subdiv == 4 then           // quarter note
  freq = freq * 4
  endif
  if subdiv == 5 then           // eighth note triplet
  freq = (freq * 4) + 0.5 * (freq * 4)
  endif
  if subdiv == 6 then           // eighth note
  freq = freq * 8
  endif
  if subdiv == 7 then           // sixteenth note triplet
  freq = (freq * 8) + 0.5 * (freq * 8)
  endif
  if subdiv == 8 then           // sixteenth note
  freq = freq * 16
  endif
  if subdiv == 9 then           // 32 note triplet
  freq = (freq * 16) + 0.5 * (freq * 16)
  endif
  if subdiv == 10 then          // 32nd note
  freq = freq * 32
  endif

  if subdiv == 11 then          // 64 note trip
  freq = (freq * 32) + 0.5 * (freq * 32)
  endif
  if subdiv == 12 then          // 64 note
  freq = freq * 64
  endif

  if gSync == 1 then            // LFO tempo-synced

  cps1:k = freq
  // cabbageSetValue "LFO1Freq", kfreq
  // cabbageSet ktrg2, "ARangeFreq", "visible", 0

  else
  cps1 = cps

  cps1 = 0.1 * exp(11.45 * cps1)
  endif

  // if chnget:k("Range") == 0 then                  ; LFO, sub-audio
  // cabbageSet ktrg, "LFOFreq", "visible", 1
  // cabbageSet ktrg, "ARangeFreq", "visible", 0
  // else                                        ; audio range
  // cabbageSet ktrg, "LFOFreq", "visible", 0
  // cabbageSet ktrg, "ARangeFreq", "visible", 1
  // kcps1 = kcps2
  // endif

  // krnd randh 100, .5, 2
  // kctf = kctf + (krnd*krndamt)

  // Mod LFO
  if gModShape == 1 then        // sin
  mlfo:a = lfo:a(50, kmod, 0)
  elseif gLFO1Shape == 2 then   // tri
  mlfo = lfo:a(50, kmod, 1)
  elseif gLFO1Shape == 3 then   // sqr
  mlfo = lfo:a(50, kmod, 2)
  elseif gLFO1Shape == 3 then   // up saw
  mlfo = lfo:a(50, kmod, 4)
  elseif gLFO1Shape == 3 then   // down saw
  mlfo = lfo:a(50, kmod, 5)
  endif
  // amod2frq ntrpol a(1), amlfo, kmod2frq
  // amod2ctf ntrpol a(1), amlfo, kmod2ctf
  // amod2dpt ntrpol a(1), amlfo, kmod2dpt

  // kcps1 = kcps1 + amod2frq

  change:k = changed(kplay)
  if change == 1 then
  reinit OSC
  endif
  if bang2 == 1 then
  reinit OSC
  endif

  // if chnget:k("PanFreq") == 0 then
  // kcpsp = kcps1
  // else
  cpsp:k = cps1 * 0.5
  // endif

OSC:
  // Oscillator
  if gLFO1Shape == 1 then       // sin
  lfo1:a = lfo:a(1, cps1, 0)    // actual mod lfo
  lfo1 = lfo1 + 1
  lfopan:a = lfo:a(1, cpsp, 0)  // pan lfo
  elseif gLFO1Shape == 2 then   // tri
  lfo1 = lfo:a(1, cps1, 1)
  lfo1 = lfo1 + 1
  lfopan = lfo:a(1, cpsp, 1)
  elseif gLFO1Shape == 3 then   // sqr
  lfo1 = lfo:a(1, cps1, 2)
  lfo1 = lfo1 + 1
  lfopan = lfo:a(1, cpsp, 2)
  elseif gLFO1Shape == 4 then   // upsaw
  lfo1 = lfo:a(1, cps1, 4)
  lfo1 = lfo1 * 2
  lfopan = lfo:a(1, cpsp, 4)
  lfopan = lfopan - 0.5
  lfopan = lfopan * 2
  elseif gLFO1Shape == 5 then   // downsaw
  lfo1 = lfo:a(1, cps1, 5)
  lfo1 = lfo1 * 2
  lfopan = lfo:a(1, cpsp, 5)
  lfopan = lfopan - 0.5
  lfopan = lfopan * 2
  endif
  rireturn
  // Filter
  ctf:k = 50 * exp(5.991459 * sharp)
  // amoddsp diode_ladder alfodsp, kctf, 0
  amod:a = diode_ladder(lfo1, ctf, 0)
  modpan:a = diode_ladder(lfopan, ctf, 0)
  // Mix
  modL:a = inL * amod
  modR:a = inR * amod
  modL = modL * 0.5
  modR = modR * 0.5
  mixL:a = ntrpol:a(inL, modL, kdw) // Dry/Wet
  mixR:a = ntrpol:a(inR, modR, kdw) // Dry/Wet
  // Pan

  panamt:k = kpan * 0.25
  modpan = modpan * 2
  modpL:a = ntrpol:a(a(0), modpan, panamt)
  modpR:a = ntrpol:a(a(1), modpan, panamt)
  // amm = amixL + amixR
  outL1:a, outR1:a pan2 mixL, modpL
  outL2:a, outR2:a pan2 mixR, modpR
  outL:a = outL1 + outL2
  outR:a = outR1 + outR2

  modflt:a = (modpan + 2) * 0.5 * (((0.55 * kup) - low) + 360)
  // amodflt = (amodpan+2)^((kup-klow)/10000)*0.5*((kup-klow)+360)
  outL3:a = K35_lpf(outL, low + modflt, res * 10)
  outR3:a = K35_lpf(outR, low + modflt, res * 10)
  outL3 = outL3 * 0.9
  outR3 = outR3 * 0.9
  outL3 = ntrpol:a(outL, outL3, flt)
  outR3 = ntrpol:a(outR, outR3, flt)
  outL3 = ntrpol:a(inL, outL3, mix)
  outR3 = ntrpol:a(inR, outR3, mix)
  outs outL3 * 0.88, outR3 * 0.88
endin

instr 2                         // Waveform Display

  if gLFO1Shape == 1 then       // sin
  lfodsp:a = lfo:a(1, 20, 0)    // display lfo
  lfodsp = lfodsp + 1
  elseif gLFO1Shape == 2 then   // tri
  lfodsp = lfo:a(1, 20, 1)
  lfodsp = lfodsp + 1
  elseif gLFO1Shape == 3 then   // sqr
  lfodsp = lfo:a(1, 20, 2)
  lfodsp = lfodsp + 1
  elseif gLFO1Shape == 4 then   // upsaw
  lfodsp = lfo:a(1, 20, 4)
  lfodsp = lfodsp * 2
  elseif gLFO1Shape == 5 then   // downsaw
  lfodsp = lfo:a(1, 20, 5)
  lfodsp = lfodsp * 2
  endif

  sharp:k = gSharpness
  ctf:k = 50 * exp(5.991459 * sharp)
  moddsp:a = diode_ladder(lfodsp, ctf, 0)
  mod:a = moddsp * 0.5
  // kcps1 = gkcps1
  // ktrg changed kcps1

  // if ktrg == 1 then
  // reinit RESTART
  // endif
  // restart:
  // icps = i(kcps1)
  // idsp = divz(2, icps, 1)
  // idsp = i(kdsp)
  display mod, 0.05, 2
  // rireturn
endin
</CsInstruments>
<CsScore>
i 1 0 14
i 2 0 14
e
</CsScore>
</CsoundSynthesizer>
