<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-audiocut-modern.csd: Audio Cutter
// Andrew Ikenberry. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Audio Cutter
// Andrew Ikenberry

seed 0

instr 1

  cut:k init 1       // Cut, 0 to 1
  bps:i = 0          // bps
  subDivide:i = 0    // sub Divide
  phraseBars:i = 0   // phrase Bars
  numRepeats:i = 0   // num Repeats
  kdistort:k init 0  // Distort, 0 to 1

  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL

  if (cut == 1) then
  inScale:a = a(0)
  cutScale:a = a(1)
  if (kdistort == 1) then
  distL:a = distort1(inL, 1, 0.5, 0.1, 0)
  distR:a = distort1(inR, 1, 0.5, 0.1, 0)

  sigL:a, sigR:a bbcuts distL, distR, 16, 64, 4, 3, 3, 1.3, 0.1, 0
  endif

  if (kdistort == 0) then
  sigL, sigR bbcuts inL, inR, 16, 64, 4, 3, 3, 1.3, 0.1, 0
  endif

  endif

  if (cut == 0) then
  inScale = 1
  cutScale = 0
  endif
  outs ((inL * inScale) + (sigL * cutScale)) * 0.85, ((inR * inScale) + (sigR * cutScale)) * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
