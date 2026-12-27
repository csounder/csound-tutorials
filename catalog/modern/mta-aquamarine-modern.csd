<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-aquamarine-modern.csd: Aquamarine: A Whole Chain
// Jonathan Walter. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gVerbFilter@global:k init 0          // Reverb: On
gThreshold@global:k init -15         // Threshold, -50 to 0
gRatio@global:k init 4               // Ratio, 1 to 10
gCompDryWet@global:k init 0          // Compressor dry wet, 0 to 1
gMakeupGain@global:k init 1          // Makeup gain, 0.2 to 3
gDrive@global:k init 2               // Distortion: Drive, 1 to 11
gDistDryWet@global:k init 1          // Distortion: Dry wet, 0 to 1
gNoiseFloor@global:k init -100       // Noise floor, -120 to -60
gLowCut@global:k init 100            // Low cut, 20 to 200
gCrush@global:k init 1               // Crush, 1 to 5
gHighCut@global:k init 15000         // High cut, 2000 to 20000
gCompression@global:k init 0.5       // Compression, 0 to 1
gHighPass@global:k init 250          // High pass, 0 to 1000
gLowPass@global:k init 5000          // Low pass, 800 to 20000
gDelayDryWet@global:k init 0.3       // Delay: Dry wet, 0 to 1
gDelayDistAmt@global:k init 0        // Delay: Distortion amount, 0 to 1
gDelayPreGain@global:k init 2.7      // Delay: Pre gain, 1 to 5
gReverb@global:k init 0.5            // Reverb: Reverb, 0 to 1
gFeedback@global:k init 0.5          // Feedback, 0 to 0.995
gLowPassQ@global:k init 2            // Low pass Q, 0 to 6
gHighPassQ@global:k init 2           // High pass Q, 0 to 6
gShape@global:k init 0               // Shape, 0 to 1
gTempoSync@global:k init 0           // Sync
gDelayLink@global:k init 0           // Delay: Link
gModAmount@global:k init 0.1         // Modulator: Modulation amount, 0 to 3
gModFrequency@global:k init 2        // Modulator: Frequency, 0.01 to 10
gPhasorFreq@global:k init 0.5        // Phasor frequency, 0 to 1
gPreDelay@global:k init 0.02         // Pre delay, 0.002 to 0.25
gReverbSize@global:k init 0.9        // Reverb: Size, 0 to 1
gVerbDryWet@global:k init 0.2        // Reverb: Dry wet, 0 to 1
gVerbHPF@global:k init 250           // Reverb: Highpass, 20 to 2000
gVerbLPF@global:k init 6000          // Reverb: Lowpass, 300 to 20000
gGain@global:k init 1                // Gain, 0 to 1
gDryWet@global:k init 1              // Dry wet, 0 to 1
gDistType@global:k init 1            // Distortion: Type, 1 to 4: Saturation | Overdrive | Fuzz | Lofi
gCompBypass@global:k init 0          // Compressor bypass
gDistBypass@global:k init 0          // Distortion: Bypass
gSubDivisionL@global:k init 1        // Sub division L, 1 to 9: 1n | 1 2n | 1 4nd | 1 4n | 1 8nd | 1 8n | 1 16nd | 1 16n | 1 32n
gSubDivisionR@global:k init 1        // Sub division R, 1 to 9: 1n | 1 2n | 1 4nd | 1 4n | 1 8nd | 1 8n | 1 16nd | 1 16n | 1 32n
gDelayTimeL@global:k init 0.125      // Delay: Time L, 0 to 2.5
gDelayTimeR@global:k init 0.125      // Delay: Time R, 0 to 2.5
gDelayBypass@global:k init 0         // Delay: Bypass
gFilterOrder@global:k init 1         // Filter order, 1 to 3: Feed | In | Out
gPitch@global:k init 3               // Pitch, 1 to 3
gShimmerAmt@global:k init 0          // Shimmer amount, 0 to 1
gReverbBypass@global:k init 0        // Reverb: Bypass
gReverbType@global:k init 1          // Reverb: Type, 1 to 2: Plate | Room
gfn4@global:i = ftgen(0, 0, 4, -7, -1, 3, 1) // bit redux

instr 1

  vbang:k = changed(gVerbFilter)

  if gVerbFilter == 0 then           // view toggle

  else

  endif
  // variables
  porttime:k = 0.01                  // easy to change port time of knobs
  ctf:k = 20                         // HPF on input

  // compressor
  thresh:k = gThreshold
  thresh = portk(thresh, porttime)
  ratio:k = gRatio
  ratio = portk(ratio, porttime)
  // katk chnget "Attack"
  atk:k = 0.025
  rel:k = 0.2
  // krel chnget "Release"
  compdw:k = gCompDryWet
  compdw = portk(compdw, porttime)
  kmk:k = gMakeupGain
  kmk = portk(kmk, porttime)
  // distortion
  sat:k = gDrive
  sat = portk(sat, porttime)
  shape1:k = 0
  shape2:k = shape1
  dist:k = gDistDryWet
  dist = portk(dist, porttime)
  gate:k = gNoiseFloor
  gate = portk(gate, porttime)
  dctf:k = gLowCut
  dctf = portk(dctf, porttime)
  crush:k = gCrush
  crush = portk(crush, porttime)
  dlpf:k = gHighCut
  dlpf = portk(dlpf, porttime)
  comp:k = gCompression
  comp = portk(comp, porttime)
  bits:k = 12

  // delay
  hpcf:k = gHighPass                 // hpf cutoff freq
  hpcf = portk(hpcf, porttime)
  lpcf:k = gLowPass                  // lpf cutoff freq
  lpcf = portk(lpcf, porttime)
  dly:k = gDelayDryWet               // delay dry/wet
  dly = portk(dly, porttime)
  delmix:k = gDelayDistAmt           // distortion mix in delay line
  delmix = portk(delmix, porttime)
  delmix = delmix * 0.1
  delgain:k = gDelayPreGain
  delgain = portk(delgain, porttime)
  verbmix:k = gReverb
  verbmix = portk(verbmix, porttime)
  fdbk:k = gFeedback
  fdbk = portk(fdbk, porttime)
  bpm:k = chnget:k("HOST_BPM")       // get BPM from DAW
  bps:k = divz:k(60, bpm, 1)         // safely divide BPM to BPS (per second)
  lpq:k = gLowPassQ
  lpq = portk(lpq, porttime)
  hpq:k = gHighPassQ
  hpq = portk(hpq, porttime)
  shape:k = gShape
  shape = portk(shape, porttime)
  shape = abs(shape - 1)
  // triggers
  // kreset changed kfdbk
  snc:k = changed(gTempoSync)
  lnk:k = changed(gDelayLink)
  // if kreset==1 then
  // reinit RESTART
  // endif
  if lnk == 1 then
  reinit RESTART
  endif
  // LFO
  amp:k = gModAmount
  amp = portk(amp, porttime)
  cps:k = gModFrequency
  cps = portk(cps, porttime)
  alfo:a = lfo:a(amp * 0.01, cps)

  // Phasor
  kphs:k = gPhasorFreq
  // reverb
  pre:k = gPreDelay
  pre = portk(pre, porttime * 10)
  size:k = gReverbSize
  size = portk(size, porttime)
  HFDamp:k = 0.9
  verb:k = gVerbDryWet
  verb = portk(verb, porttime)
  hpctf:k = gVerbHPF
  hpctf = portk(hpctf, porttime)
  lpctf:k = gVerbLPF
  lpctf = portk(lpctf, porttime)
  // mix
  kgain:k = gGain
  kgain = portk(kgain, porttime)
  kgain = ((20^kgain) - 1) / (20 - 1)
  kdw:k = gDryWet                    // overall dry/wet
  kdw = portk(kdw, porttime)

  // inputs
  inL:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_1:a = inL
  inR:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_2:a = inR
  sigL:a = K35_hpf(inL, ctf, 1.5)
  sigR:a = K35_hpf(inR, ctf, 1.5)

  type:k = gDistType
  dbang1:k = changed(type)

  if gCompBypass == 0 then
  compL:a = compress2(sigL, sigL, -120, thresh, thresh + 5, ratio, atk, rel, 0.001)
  compR:a = compress2(sigR, sigR, -120, thresh, thresh + 5, ratio, atk, rel, 0.001)
  auto:k = abs(thresh)
  auto = scale(auto, 10, 1)
  auto = log10(auto)
  // kauto = exp(kauto)
  auto = scale(auto, 4, 1)
  compL = compL * auto * kmk
  compR = compR * auto * kmk
  sigL = delay(sigL, 0.001)
  sigR = delay(sigR, 0.001)
  compL = ntrpol:a(sigL, compL, compdw)
  compR = ntrpol:a(sigR, compR, compdw)
  else
  compL = sigL
  compR = sigR
  endif

  if gDistBypass == 0 then           // distortion on
  if gDistType == 1 then             // Korg Saturation
  // cabbageSet kdbang1, "DistSeries", "visible", 1              ; hide/show widgets

  // cabbageSet kdbang1, "Compression", "visible", 0

  // cabbageSet kdbang1, "AQLofi", "visible", 0
  distL:a = K35_lpf(compL, 20000, 0, 1, sat)
  distR:a = K35_lpf(compR, 20000, 0, 1, sat)
  // asigL = asigL * 0.9
  // asigR = asigR * 0.9
  distL = K35_lpf(distL, 10000, 0, 1, crush)
  distR = K35_lpf(distR, 10000, 0, 1, crush)
  distL = butterhp(distL, dctf)
  distR = butterhp(distR, dctf)
  bal:k = (sat + crush) - 1
  distL = ntrpol:a(a(0), distL, 1 - (0.025 * bal) - (0.15 * dist)) // autogain
  distR = ntrpol:a(a(0), distR, 1 - (0.025 * bal) - (0.15 * dist))
  elseif gDistType == 2 then         // Distortion

  // cabbageSet kdbang1, "Compression", "visible", 0

  distL = distort1(compL, sat, 1, shape, shape, 1)
  distR = distort1(compR, sat, 1, shape, shape, 1)
  distL = butterhp(distL, dctf)
  distR = butterhp(distR, dctf)
  distL = ntrpol:a(a(0), distL, 1 - (0.05 * sat) - (0.03 * shape)) // autogain
  distR = ntrpol:a(a(0), distR, 1 - (0.05 * sat) - (0.03 * shape))
  distL = compress2(distL, distL, gate, -5, -5, 1000, 0.00001, 0.001, 0.001) // limiter
  distR = compress2(distR, distR, gate, -5, -5, 1000, 0.00001, 0.001, 0.001)
  distL = distL * 1.1
  distR = distR * 1.1
  compL = delay(compL, 0.001)        // delay dry signal by compressor lookahead to avoid phasing
  compR = delay(compR, 0.001)
  elseif gDistType == 3 then         // Fuzzy bit redux

  // cabbageSet kdbang1, "Compression", "visible", 0

  compL2:a = compress2(compL, sigL, gate, -52, -32, 10, 0.01, 0.02, 0.005) // compress for sustain
  compR2:a = compress2(compR, sigR, gate, -52, -32, 10, 0.01, 0.02, 0.005)
  compL2 = compL2 * 3
  compR2 = compR2 * 3
  compL2 = compress2(compL2, compL2, gate, gate, gate, 0.5, 0.001, 0.001, 0.001) // noise gate
  compR2 = compress2(compR2, compR2, gate, gate, gate, 0.5, 0.001, 0.001, 0.001)
  distL = table:a(compL2, gfn4, 1)
  distR = table:a(compR2, gfn4, 1)
  distL = distL * 0.48
  distR = distR * 0.48
  distL = butterhp(distL, dctf)
  distR = butterhp(distR, dctf)
  distL = butterlp(distL, dlpf)
  distR = butterlp(distR, dlpf)
  sigL = delay(compL, 0.006)         // delay dry signal by compressor lookahead to avoid phasing
  sigR = delay(compR, 0.006)
  elseif gDistType == 4 then         // Lofi bit redux

  // cabbageSet kdbang1, "Compression", "visible", 1

  // kgate = -100
  // asigL  compress2 asigL, asigL, -100, -52, -32, 10, 0.01, 0.02, 0.02    ; compress for sustain
  // asigR  compress2 asigR, asigR, -100, -52, -32, 10, 0.01, 0.02, 0.02

  compL2 = compress2(compL, compL, gate, gate, gate, 0.5, 0.001, 0.001, 0.001) // noise gate
  compR2 = compress2(compR, compR, gate, gate, gate, 0.5, 0.001, 0.001, 0.001)
  kbd:k = powoftwo(bits)
  kbd = kbd * 0.5
  distL = round(compL2 * kbd) / kbd
  distR = round(compR2 * kbd) / kbd
  distL = butterhp(distL, 20)
  distR = butterhp(distR, 20)
  comp = (0.05 * 0.1) + 0.0005
  distL = ntrpol:a(a(0), distL, comp)
  distR = ntrpol:a(a(0), distR, comp)
  // adistL   table     asigL, gifn4, 1
  // adistR   table     asigR, gifn4, 1
  distL = compress2(distL, distL, gate, -5, -5, 1000, 0.00001, 0.001, 0.001) // limiter
  distR = compress2(distR, distR, gate, -5, -5, 1000, 0.00001, 0.001, 0.001)
  comp = (comp * 0.1) - 0.1
  distL = distL * (0.9 + comp)
  distR = distR * (0.9 + comp)
  distL = butterhp(distL, dctf)
  distR = butterhp(distR, dctf)
  distL = butterlp(distL, dlpf)
  distR = butterlp(distR, dlpf)
  sigL = delay(compL, 0.002)         // delay dry signal by compressor lookahead to avoid phasing
  sigR = delay(compR, 0.002)
  endif
  distL = distL * 0.6
  distR = distR * 0.6
  distL2:a = ntrpol:a(compL, distL, dist)
  distR2:a = ntrpol:a(compR, distR, dist)
  else
  distL2 = compL                     // pass signal down
  distR2 = compR
  endif
  if gTempoSync == 1 then            // tempo sync to DAW

  if gDelayLink == 1 then            // L & R linked
  // L
  if gSubDivisionL == 1 then
  ksyncL:k = bps / 0.25              // 1n
  endif
  if gSubDivisionL == 2 then
  ksyncL = bps / 0.5                 // 1/2n
  endif
  if gSubDivisionL == 3 then
  ksyncL = bps + bps / 2             // 1/4nd
  endif
  if gSubDivisionL == 4 then
  ksyncL = bps                       // 1/4n
  endif
  if gSubDivisionL == 5 then
  ksyncL = bps / 2 + bps / 4         // 1/8nd
  endif
  if gSubDivisionL == 6 then
  ksyncL = bps / 2                   // 1/8n
  endif
  if gSubDivisionL == 7 then
  ksyncL = bps / 4 + bps / 8         // 1/16nd
  endif
  if gSubDivisionL == 8 then
  ksyncL = bps / 4                   // 1/16n
  endif
  if gSubDivisionL == 9 then
  ksyncL = bps / 8                   // 1/32n
  endif
  // R
  if gSubDivisionR == 1 then
  ksyncR:k = bps / 0.25              // 1n
  endif
  if gSubDivisionR == 2 then
  ksyncR = bps / 0.5                 // 1/2n
  endif
  if gSubDivisionR == 3 then
  ksyncR = bps + bps / 2             // 1/4nd
  endif
  if gSubDivisionR == 4 then
  ksyncR = bps                       // 1/4n
  endif
  if gSubDivisionR == 5 then
  ksyncR = bps / 2 + bps / 4         // 1/8nd
  endif
  if gSubDivisionR == 6 then
  ksyncR = bps / 2                   // 1/8n
  endif
  if gSubDivisionR == 7 then
  ksyncR = bps / 4 + bps / 8         // 1/16nd
  endif
  if gSubDivisionR == 8 then
  ksyncR = bps / 4                   // 1/16n
  endif
  if gSubDivisionR == 9 then
  ksyncR = bps / 8                   // 1/32n
  endif
  subL:k = gSubDivisionL
  subR:k = gSubDivisionR
  trigL:k = changed(subL)
  trigR:k = changed(subR)
  lnk = gDelayLink
  link:k = changed(lnk)

  asyncL:a = a(ksyncL)
  asyncR:a = a(ksyncR)
  asyncL = asyncR
  asyncR = asyncL
  adltL:a = asyncL
  adltR:a = asyncR

  else                               // L & R Separate

  // Left

  if gSubDivisionL == 1 then
  ksyncL = bps / 0.25                // 1n
  endif
  if gSubDivisionL == 2 then
  ksyncL = bps / 0.5                 // 1/2n
  endif
  if gSubDivisionL == 3 then
  ksyncL = bps + bps / 2             // 1/4nd
  endif
  if gSubDivisionL == 4 then
  ksyncL = bps                       // 1/4n
  endif
  if gSubDivisionL == 5 then
  ksyncL = bps / 2 + bps / 4         // 1/8nd
  endif
  if gSubDivisionL == 6 then
  ksyncL = bps / 2                   // 1/8n
  endif
  if gSubDivisionL == 7 then
  ksyncL = bps / 4 + bps / 8         // 1/16nd
  endif
  if gSubDivisionL == 8 then
  ksyncL = bps / 4                   // 1/16n
  endif
  if gSubDivisionL == 9 then
  ksyncL = bps / 8                   // 1/32n
  endif
  // Right
  if gSubDivisionR == 1 then
  ksyncR = bps / 0.25                // 1n
  endif
  if gSubDivisionR == 2 then
  ksyncR = bps / 0.5                 // 1/2n
  endif
  if gSubDivisionR == 3 then
  ksyncR = bps + bps / 2             // 1/4nd
  endif
  if gSubDivisionR == 4 then
  ksyncR = bps                       // 1/4n
  endif
  if gSubDivisionR == 5 then
  ksyncR = bps / 2 + bps / 4         // 1/8nd
  endif
  if gSubDivisionR == 6 then
  ksyncR = bps / 2                   // 1/8n
  endif
  if gSubDivisionR == 7 then
  ksyncR = bps / 4 + bps / 8         // 1/16nd
  endif
  if gSubDivisionR == 8 then
  ksyncR = bps / 4                   // 1/16n
  endif
  if gSubDivisionR == 9 then
  ksyncR = bps / 8                   // 1/32n
  endif
  adltL = a(ksyncL)
  adltR = a(ksyncR)
  endif                              // endif "TempoSync"
  else                               // "free" ms delay time

  if gDelayLink == 1 then            // L & R linked, free ms time
  kdltL:k = gDelayTimeL
  kdltR:k = gDelayTimeR
  trigL = changed(kdltL)
  trigR = changed(kdltR)
  trigL = metro(120)
  trigR = metro(125)
  lnk = gDelayLink
  link = changed(lnk)

  kdltL = portk(kdltL, porttime * 50)
  kdltR = portk(kdltR, porttime * 50)
  adltL = a(kdltL)
  adltR = a(kdltR)
  else                               // unlinked L & R

  kdltL = gDelayTimeL
  kdltR = gDelayTimeR
  kdltL = portk(kdltL, porttime * 50)
  kdltR = portk(kdltR, porttime * 50)
  adltL = a(kdltL)
  adltR = a(kdltR)
  endif
  endif
  if gDelayBypass == 0 then          // delay on
RESTART:
  if gFilterOrder == 1 then          // filter in feedback (and input)
  // Left
  hpfinL:a = K35_hpf(distL2, hpcf, hpq)
  hpfinL = K35_lpf(hpfinL, lpcf, lpq) // input filter
  bufL:a delayr 5
  delL:a = deltapi(adltL + alfo)
  delLhp:a = K35_hpf(delL, hpcf, hpq)
  delLlp:a = K35_lpf(delLhp, lpcf, lpq) // double filtered sig L
  deldstL:a = distort1(delLlp, delgain, -5, shape1, shape2)
  delmixL:a = ntrpol:a(delLlp, deldstL, delmix)
  delcompL:a = compress2(delmixL, delmixL, -100, -1, -1, 1000, 0.001, 0.001, 0)
  delayw hpfinL + (delcompL * fdbk)
  // Right
  hpfinR:a = K35_hpf(distR2, hpcf, hpq)
  hpfinR = K35_lpf(hpfinR, lpcf, lpq) // input filter
  bufR:a delayr 5
  delR:a = deltapi(adltR + alfo)
  delRhp:a = K35_hpf(delR, hpcf, hpq)
  delRlp:a = K35_lpf(delRhp, lpcf, lpq) // double filtered sig R
  deldstR:a = distort1(delRlp, delgain, -5, shape1, shape2)
  delmixR:a = ntrpol:a(delRlp, deldstR, delmix)
  delcompR:a = compress2(delmixR, delmixR, -100, -1, -1, 1000, 0.001, 0.001, 0)
  delayw hpfinR + (delcompR * fdbk)
  elseif gFilterOrder == 2 then      // filter on input
  // Left
  hpfinL = K35_hpf(distL2, hpcf, hpq)
  lpfinL:a = K35_lpf(hpfinL, lpcf, lpq) // double filtered sig L
  bufL delayr 5
  delL = deltapi(adltL + alfo)
  deldstL = distort1(delL, delgain, -5, shape1, shape2)
  delmixL = ntrpol:a(delL, deldstL, delmix)
  delcompL = compress2(delmixL, delmixL, -100, -1, -1, 1000, 0.001, 0.001, 0)
  delayw lpfinL + (delcompL * fdbk)
  // Right
  hpfinR = K35_hpf(distR2, hpcf, hpq)
  lpfinR:a = K35_lpf(hpfinR, lpcf, lpq) // double filtered sig L
  bufR delayr 5
  delR = deltapi(adltR + alfo)
  deldstR = distort1(delR, delgain, -5, shape1, shape2)
  delmixR = ntrpol:a(delR, deldstR, delmix)
  delcompR = compress2(delmixR, delmixR, -100, -1, -1, 1000, 0.001, 0.001, 0)
  delayw lpfinR + (delcompR * fdbk)
  elseif gFilterOrder == 3 then      // filter on output
  // Left
  bufL delayr 5
  delL = deltapi(adltL + alfo)
  deldstL = distort1(delL, delgain, -5, shape1, shape2)
  delmixL = ntrpol:a(delL, deldstL, delmix)
  delcompL = compress2(delmixL, delmixL, -100, -1, -1, 1000, 0.001, 0.001, 0)
  delayw distL2 + (delcompL * fdbk)
  delLhp = K35_hpf(delL, hpcf, hpq)
  delL = K35_lpf(delLhp, lpcf, lpq)  // double filtered sig L
  // Right
  bufR delayr 5
  delR = deltapi(adltR + alfo)
  deldstR = distort1(delR, delgain, -5, shape1, shape2)
  delmixR = ntrpol:a(delR, deldstR, delmix)
  delcompR = compress2(delmixR, delmixR, -100, -1, -1, 1000, 0.001, 0.001, 0)
  delayw distR2 + (delcompR * fdbk)
  delRhp = K35_hpf(delR, hpcf, hpq)
  delR = K35_lpf(delRhp, lpcf, lpq)  // double filtered sig L
  endif
  rireturn
  // Out
  delL3:a = ntrpol:a(distL2, delL, dly) // dry/wet
  delR3:a = ntrpol:a(distR2, delR, dly) // dry/wet
  else
  delL3 = distL2                     // pass signal down
  delR3 = distR2
  endif
  // Shimmer
  kphs = gPitch
  kphs = kphs + 2
  shim:k = gShimmerAmt
  shim = portk(shim, porttime)
  aphs:a = phasor:a(kphs)
  // L
  bufL2:a delayr 5
  shimL:a = deltapi(aphs + alfo)
  delayw delL3 + (bufL2 * 0.05)
  shimL2:a = ntrpol:a(delL3, shimL, shim)
  // R
  bufR2:a delayr 5
  shimR:a = deltapi(aphs + alfo)
  delayw delR3 + (bufR2 * 0.05)
  shimR2:a = ntrpol:a(delR3, shimR, shim)
  if gReverbBypass == 0 then         // reverb on
  pbufL:a delayr 1
  pbufR:a delayr 1
  preL:a = deltapi(pre)
  preR:a = deltapi(pre)
  delayw shimL2
  delayw shimR2
  if gReverbType == 1 then           // "Plate" verb
  verbL:a, verbR:a freeverb preL, preR, size, HFDamp
  elseif gReverbType == 2 then       // "Room" verb
  verbL, verbR reverbsc preL, preR, size, 5000
  verbL = verbL * 0.9
  verbR = verbR * 0.9
  endif
  verbLf:a = butterhp(verbL, hpctf)
  verbRf:a = butterhp(verbR, hpctf)
  verbLff:a = butterlp(verbLf, lpctf)
  verbRff:a = butterlp(verbRf, lpctf)
  verbL2:a = ntrpol:a(delL3, verbLff, verb)
  verbR2:a = ntrpol:a(delR3, verbRff, verb)
  else
  verbL2 = delL3                     // pass signal down
  verbR2 = delR3
  endif
  // Mix
  outL:a = 1 + (0.09 * verb) - (0.01 * dly)
  outR:a = 1 + (0.09 * verb) - (0.01 * dly)
  outL = ntrpol:a(inL, verbL2, kdw)  // Dry/Wet
  outR = ntrpol:a(inR, verbR2, kdw)
  outL2:a = ntrpol:a(a(0), outL, kgain) // Gain
  outR2:a = ntrpol:a(a(0), outR, kgain)
  outs outL2 * 3.6, outR2 * 3.6
endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
