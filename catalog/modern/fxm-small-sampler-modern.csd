<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-small-sampler-modern.csd: Simple Samplers
// Hans Mikelson. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab10@global:i = ftgen(10, 0, 1024, -7, 1, 1024, 1)
Tab11@global:i = ftgen(11, 0, 1024, -7, 1, 224, 1, 100, 0, 50, .01, 100, -1, 200, -1, 25, 1, 275, 1.2, 50, .01)
Tab12@global:i = ftgen(12, 0, 1024, -7, .5, 1024, 1.5)

// Simple Sampler Instruments
// Coded by Hans Mikelson February 2000

// Simple Sample Input
instr 1

  dur:i = p3             // Duration
  iamp:i = p4            // Amplitude
  panl:i = sqrt(p5)      // Pan left
  panr:i = sqrt(1 - p5)  // Pan right
  skip:i = p6            // Skip time
  samp:i = p7            // Sample

  // Declick envelope
  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)

  sig:a = soundin(samp, skip) // Sound input

  // Declick, amplify, pan and output
  outs (sig * kamp * panl) * 0.73, (sig * kamp * panr) * 0.73

endin

// Simple Sample Input
instr 2

  dur:i = p3             // Duration
  iamp:i = p4            // Amplitude
  panl:i = sqrt(p5)      // Pan left
  panr:i = sqrt(1 - p5)  // Pan right
  skip:i = p6            // Skip time
  samp:i = p7            // Sample
  irate:i = p8           // Rate
  ratab:i = p9           // Rate table

  // Declick envelope
  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  krate:k = oscil:k(irate, 1 / dur, ratab)

  sig:a = diskin:a(samp, krate, skip, 1) // Sound input

  // Declick, amplify, pan and output
  outs (sig * kamp * panl) * 0.73, (sig * kamp * panr) * 0.73

endin

// Sample Input
instr 3

  dur:i = p3             // Duration
  iamp:i = p4            // Amplitude
  panl:i = sqrt(p5)      // Pan left
  panr:i = sqrt(1 - p5)  // Pan right
  skip:i = p6            // Skip time
  samp:i = p7            // Sample
  irate:i = p8           // Rate
  ifm:i = p9             // FM amount
  fmrt:i = p10           // FM frequency

  // Declick envelope
  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kfm:k = oscil:k(ifm, fmrt, 1)
  krate:k = kfm + irate

  sig:a = diskin:a(samp, krate, skip, 1) // Sound input

  // Declick, amplify, pan and output
  outs (sig * kamp * panl) * 0.73, (sig * kamp * panr) * 0.73

endin
</CsInstruments>
<CsScore>
//    Sta  Dur  Amp  Pan  Skip  Sample

i 1 0 2.0 1 .5 0 "sa_Piano.aif"

s

// Sample effects

//    Sta  Dur  Amp  Pan  Skip  Sample

i 1 0 .2 1 .5 0 "sa_Piano.aif"

i 1 + . . 1 . "sa_Piano.aif"

i 1 . . . 0 . "sa_Piano.aif"

i 1 . . . 1 . "sa_Piano.aif"

i 1 . 2.0 . .5 . "sa_Piano.aif"

i 1 . .1 1 .5 .8 "sa_Piano.aif"

i 1 . . . 1 . "sa_Piano.aif"

i 1 . . . 0 . "sa_Piano.aif"

i 1 . . . 1 . "sa_Piano.aif"

i 1 . 1.2 . .5 . "sa_Piano.aif"

s

// Simulated echo

//    Sta  Dur  Amp  Pan  Skip  Sample

i 1 0 .4 1 .5 .56 "sa_Piano.aif"

i 1 + . .7 1 . "sa_Piano.aif"

i 1 . . .5 0 . "sa_Piano.aif"

i 1 . . .4 1 . "sa_Piano.aif"

i 1 . . .3 0 . "sa_Piano.aif"

i 1 . . .2 1 . "sa_Piano.aif"

i 1 . . .1 0 . "sa_Piano.aif"

s

// Simulated stereo

//    Sta  Dur  Amp  Pan  Skip  Sample

i 1 0 2.5 1 1 .13 "sa_Piano.aif"

i 1 .01 . 1 0 . "sa_Piano.aif"

s

// Samples using Diskin

// Stereo detune

//    Sta  Dur  Amp  Pan  Skip  Sample       Rate  RtTable

i 2 0 2.0 1 1 0 "sa_Piano.aif" 0.99 10

i 2 0 2.0 1 0 0 "sa_Piano.aif" 1.01 10

s

// Pitch change

//    Sta  Dur   Amp  Pan  Skip  Sample       Rate  RtTable

i 2 0 3.09 1 .5 0 "sa_Piano.aif" 1.5 10

i 2 + 3.4 1 .5 .2 "sa_Piano.aif" .75 10

s

// Sample warping

//    Sta  Dur   Amp  Pan  Skip  Sample       Rate  RtTable

i 2 .5 10 1.5 .5 0 "sa_Piano.aif" 1 11

s

// Frequency modulation

//    Sta  Dur   Amp  Pan  Skip  Sample       Rate  FMAmt  FMFqc

i 3 0 2.35 1 1 .13 "sa_Piano.aif" 1 .4 410

i 3 0 2.35 1 0 .13 "sa_Piano.aif" 1 .4 390

s

// Chorus

//    Sta  Dur   Amp  Pan  Skip  Sample       Rate  FMAmt  FMFqc

i 3 0 2.35 .7 1 .13 "sa_Piano.aif" 1 .03 4

i 3 0 2.35 .7 0 .13 "sa_Piano.aif" 1 .03 4

i 3 0 2.35 .7 .5 .13 "sa_Piano.aif" 1 0 1
</CsScore>
</CsoundSynthesizer>
