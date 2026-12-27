<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-jagwani-distortion-modern.csd: mta-jagwani-distortion
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gGain@global:k init 0.7       // Gain, 0 to 1
gPshapecps@global:k init 0    // PS modulation frequency, 0 to 30
gPshapedepth@global:k init 0  // PS modulation depth, 0 to 1
gPshapeamt@global:k init 1    // PS amount, 0 to 2
gDistcps@global:k init 0      // Distortion: Frequency, 0 to 30
gDistdepth@global:k init 0    // Distortion: Modulation depth, 0 to 1
gDistamt@global:k init 0      // Distortion: Depth, 0 to 1
gCutoff@global:k init 4000    // Filter: Cutoff, 200 to 20000
gResonance@global:k init 0    // Filter: Resonance, 0 to 1
gFiltcps@global:k init 0      // Filter: Modulation frequency, 0 to 30
gFilterdepth@global:k init 0  // Filter: Modulation depth, 0 to 1
gMix@global:k init 1          // Mix, 0 to 1
// Initialize the global variables.

instr 1

  gifn@global:i = ftgen(0, 0, 257, 9, 0.5, 1, 270, 1.5, 0.33, 90, 2.5, 0.2, 270, 3.5, 0.143, 90, 4.5, 0.111, 270)

  kGain:k = gGain
  pshapecps:k = gPshapecps
  pshapedepth:k = gPshapedepth
  pshapeamt:k = gPshapeamt//0 - 10
  distcps:k = gDistcps
  distdepth:k = gDistdepth
  distamt:k = gDistamt
  cutoff:k = gCutoff
  res:k = gResonance
  filtcps:k = gFiltcps
  filtdepth:k = gFilterdepth
  mix:k = gMix

  a1:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_1:a = a1
  a2:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  OwnR_2:a = a2

  pshapelfo:k = lfo:k(1, pshapecps)
  distlfo:k = lfo:k(1, distcps)
  filterlfo:k = lfo:k(1, filtcps)

  pshapel:a = powershape(a1, pshapeamt + (pshapeamt * pshapelfo * pshapedepth))
  distl:a = distort(pshapel, distamt + (distamt * distlfo * distdepth), gifn)
  lpl:a = moogladder(distl, cutoff + (cutoff * filterlfo * filtdepth), res)
  clipl:a = clip(lpl, 0, 0.8)
  dcl:a = dcblock(clipl)
  mixl:a = ntrpol:a(a1, dcl, mix)

  pshaper:a = powershape(a2, pshapeamt + (pshapeamt * pshapelfo * pshapedepth))
  distr:a = distort(pshaper, distamt + (distamt * distlfo * distdepth), gifn)
  lpr:a = moogladder(distr, cutoff + (cutoff * filterlfo * filtdepth), res)
  clipr:a = clip(lpr, 0, 0.8)
  dcr:a = dcblock(clipr)
  mixr:a = ntrpol:a(a2, dcr, mix)

  outs mixl * kGain, mixr * kGain
endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
