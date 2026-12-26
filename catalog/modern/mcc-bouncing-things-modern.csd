<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bouncing-things-modern.csd: Something Falls and Bounces
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTabSize@global:i = 4096

gitimes@global:i = ftgen(1, 0, gTabSize, -16, 1, gTabSize, 0, 0)
gtrans@global:i = ftgen(2, 0, gTabSize, -16, 0, gTabSize, 0, 0)
gfilter@global:i = ftgen(3, 0, gTabSize, -16, 14, gTabSize, 0, 4)
gamp@global:i = ftgen(4, 0, gTabSize, -16, 1, gTabSize, 0, 0.5)
gElementAmp@global:i = ftgen(5, 0, gTabSize, -16, 1, gTabSize, 0, 0.5)

gsine@global:i = ftgen(6, 0, 4096, 10, 1)

gchans@global:i = 0
gReady@global:i = 0
gSfilepath@global:S init ""

instr 1
  gGestureTrigger@global:k init 0  // Main: Trigger
  gdur@global:k init 4             // Main: Duration, 0.1 to 20
  ginput@global:k init 2           // Main: Input, 1 to 6: Sample | Sine | Saw | Square | Tri | Noise
  gFiltType@global:k init 1        // Main: Filter type, 1 to 5: Lowpass | Bandpass | Reson | Highpass | Moogladder

  gbandwidth@global:k init 0.1     // Main: Bandwidth, 0.05 to 2

  gkTimeS@global:k init 0.5        // Time: Start, 0.01 to 1
  gTimeC@global:k init -0.4        // Time: Curve, -40 to 40
  gTimeE@global:k init 0.05        // Time: End, 0.01 to 1

  gTransS@global:k init 0          // Transpose: Start, -48 to 48
  gTransC@global:k init 0          // Transpose: Curve, -40 to 40
  gTransE@global:k init 0          // Transpose: End, -48 to 48

  gFilterS@global:k init 14        // Filter: Start, 4 to 14
  gFilterC@global:k init -2        // Filter: Curve, -40 to 40
  gFilterE@global:k init 5         // Filter: End, 4 to 14

  gAmpS@global:k init 1            // Amplitude: Start, 0 to 1
  gAmpC@global:k init 0            // Amplitude: Curve, -40 to 40
  gAmpE@global:k init 0.5          // Amplitude: End, 0 to 1

  gElementAmpS@global:k init 1     // Element amplitude: Start, 0 to 1
  gElementAmpC@global:k init 0     // Element amplitude: Curve, -40 to 40
  gElementAmpE@global:k init 1     // Element amplitude: End, 0 to 1

  gSfilepath = ""                  // filename
  NewFileTrg:k = changed(gSfilepath) // if a new file is loaded generate a trigger
  if NewFileTrg == 1 then          // if a new file has been loaded...
  event "i", 99, 0, 0              // call instrument to update sample storage function table
  endif

  trig:k = changed(gkTimeS, gTimeE, gTimeC)
  if trig == 1 then
  reinit UPDATE
UPDATE:
  gitimes = ftgen(1, 0, gTabSize, -16, i(gkTimeS), gTabSize, i(gTimeC), i(gTimeE))
  rireturn
  chnset "tablenumber(1)", "table1"
  endif

  trig = changed(gTransS, gTransE, gTransC)
  if trig == 1 then
  reinit UPDATE2
UPDATE2:
  gtrans = ftgen(2, 0, gTabSize, -16, i(gTransS), gTabSize, i(gTransC), i(gTransE))
  rireturn
  chnset "tablenumber(2)", "table2"
  endif

  trig = changed(gFilterS, gFilterE, gFilterC)
  if trig == 1 then
  reinit UPDATE3
UPDATE3:
  gfilter = ftgen(3, 0, gTabSize, -16, i(gFilterS), gTabSize, i(gFilterC), i(gFilterE))
  rireturn
  chnset "tablenumber(3)", "table3"
  endif

  trig = changed(gAmpS, gAmpE, gAmpC)
  if trig == 1 then
  reinit UPDATE4
UPDATE4:
  gamp = ftgen(4, 0, gTabSize, -16, i(gAmpS), gTabSize, i(gAmpC), i(gAmpE))
  rireturn
  chnset "tablenumber(4)", "table4"
  endif

  trig = changed(gElementAmpS, gElementAmpE, gElementAmpC)
  if trig == 1 then
  reinit UPDATE5
UPDATE5:
  gElementAmp = ftgen(5, 0, gTabSize, -16, i(gElementAmpS), 4096, i(gElementAmpC), i(gElementAmpE))
  rireturn
  chnset "tablenumber(5)", "table5"
  endif

  if changed(gGestureTrigger) == 1 then
  event "i", 3, 0, gdur, 60
  endif
endin

instr 2
  num:i = p4
  vel:i = 0 + p5 * (1 - (0)) / 127
  event_i "i", 3, 0, i(gdur) * vel, num
endin

instr 3                            // triggers gesture
  InSkip:i = (i(gdur) - p3) / i(gdur)
  Offset:i = p4 - 60
  itrans:i = tablei:i(0, gtrans, 1)
  ifilter:i = tablei:i(0, gfilter, 1)
  iamp:i = tablei:i(0, gamp, 1)
  itime:i = tablei:i(1, gitimes)
  phase:k = line:k(0, p3, 1)
  ktime:k = table:k(phase + InSkip, gitimes, 1)
  ktrans:k = table:k(phase + InSkip, gtrans, 1)
  kfilter:k = table:k(phase, gfilter, 1)
  kamp:k = table:k(phase + InSkip, gamp, 1)

  trig:k = metro(1 / ktime)
  schedkwhen trig, 0, 0, 4, 0, 0.01, ktrans + Offset, kfilter, kamp

endin

instr 4                            // individual impulse sounds
  if gReady == 1 || i(ginput) != 1 then // i.e. if a file has been loaded
  if i(ginput) == 1 then
  ifn:i = 101
  NChans:i = ftchnls(ifn)
  mlt:i = semitone(p4)
  p3 = ftlen(ifn) / (sr * mlt)
  else
  p3 = 0.1
  endif
  icf:i = cpsoct(p5)
  aline:a = line:a(0, p3, 1)
  aenv:a = tablei:a(aline, gElementAmp, 1)
  level:i = p6
  // iFiltType =  i(gkFiltType)
  if NChans == 1 || i(ginput) != 1 then
  if i(ginput) == 1 then
  sig:a loscil3 level, mlt, ifn, 1
  elseif i(ginput) == 2 then
  aenv2:a = linseg:a(0, 0.005, 1, p3 - 0.005, 0)
  sig = poscil:a(aenv2 * level * 0.2, cpsmidinn(p4 + 60), gsine)
  elseif i(ginput) == 3 then
  kenv2:k = linseg:k(0, 0.005, 1, p3 - 0.005, 0)
  sig = vco2(kenv2 * level * 0.2, cpsmidinn(p4 + 60), 0)
  elseif i(ginput) == 4 then
  kenv2 = linseg:k(0, 0.005, 1, p3 - 0.005, 0)
  sig = vco2(kenv2 * level * 0.2, cpsmidinn(p4 + 60), 2, 0.5)
  elseif i(ginput) == 5 then
  kenv2 = linseg:k(0, 0.005, 1, p3 - 0.005, 0)
  sig = vco2(kenv2 * level * 0.2, cpsmidinn(p4 + 60), 4, 0.5)
  elseif i(ginput) == 6 then
  kenv:k = linseg:k(0, 0.005, 1, p3 - 0.005, 0)
  sig = pinkish(kenv2 * level)
  endif
  // asig  poscil3  ilevel,imlt,ifn
  if i(gFiltType) == 1 then
  sig = butlp(sig, icf)
  elseif i(gFiltType) == 2 then
  sig = butbp(sig, icf, icf * i(gbandwidth))
  elseif i(gFiltType) == 3 then
  sig = reson(sig, icf, icf * i(gbandwidth), 1)
  elseif i(gFiltType) == 4 then
  sig = buthp(sig, icf)
  elseif i(gFiltType) == 5 then
  sig = moogladder(sig, icf, i(gbandwidth) * 0.49)
  endif
  sig = sig * aenv
  outs sig * 3.1, sig * 3.1
  elseif NChans == 2 then
  aL:a, aR:a loscil3 level, mlt, ifn, 1
  if i(gFiltType) == 1 then
  aL = butlp(aL, icf)
  aR = butlp(aR, icf)
  elseif i(gFiltType) == 2 then
  aL = butbp(aL, icf, icf * i(gbandwidth))
  aR = butbp(aR, icf, icf * i(gbandwidth))
  elseif i(gFiltType) == 3 then
  aL = reson(aL, icf, icf * i(gbandwidth), 1)
  aR = reson(aR, icf, icf * i(gbandwidth), 1)
  elseif i(gFiltType) == 4 then
  aL = buthp(aL, icf)
  aR = buthp(aR, icf)
  elseif i(gFiltType) == 5 then
  aL = moogladder(aL, icf, i(gbandwidth) * 0.49)
  aR = moogladder(aR, icf, i(gbandwidth) * 0.49)
  endif
  aL = aL * aenv
  aR = aR * aenv
  outs aL * 3.1, aR * 3.1
  endif
  endif
endin

instr 99                           // load sound file
  gtable@global:i = ftgen(101, 0, 0, 1, gSfilepath, 0, 0, 0) // load sound file into a GEN 01 function table
  gchans = filenchnls(gSfilepath)  // derive the number of channels (mono=1,stereo=2) in the sound file
  gReady = 1                       // if no string has yet been loaded giReady will be zero
endin
</CsInstruments>
<CsScore>
i 1 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
