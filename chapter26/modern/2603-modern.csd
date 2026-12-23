<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2603-modern.csd: Echoes and Reverbs
// R. Erik Spjut. From The Csound Book, chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
OneEcho@global:i       = ftgen(1, 0, 0, -1, "oneEcho.aif", 0, 0, 0)  // the sound and one echo
TwoEchos@global:i      = ftgen(2, 0, 0, -1, "twoEchos.aif", 0, 0, 0)  // the sound and two echoes
FiveEchos@global:i     = ftgen(3, 0, 0, -1, "fiveEchos.aif", 0, 0, 0)  // the sound and five echoes
GaussReverb@global:i   = ftgen(4, 0, 0, -1, "gaussReverb.aif", 0, 0, 0)  // a reverb of Gaussian noise
UniformReverb@global:i = ftgen(5, 0, 0, -1, "uniformReverb.aif", 0, 0, 0)  // a reverb of uniform noise
WhiteNoise@global:i    = ftgen(6, 0, 0, -1, "whiteNoise.aif", 0, 0, 0)  // noise that does not decay

instr 2603                                   // echo and reverb demos
  outall(ftconv:a(soundin:a(p5), p6, 1024) * p4)
endin
</CsInstruments>
<CsScore>
// The sound and one echo
//ins   strt   dur   scale  signal       response
i 2603  0      2.2   .75    "hello.aif"  1

// The sound and two echoes
//ins   strt   dur   scale  signal       response
i 2603  2.7    2.2   .75    "hello.aif"  2

// The sound and five echoes
//ins   strt   dur   scale  signal       response
i 2603  5.4    2.2   .75    "hello.aif"  3

// A reverb of Gaussian noise
//ins   strt   dur   scale  signal       response
i 2603  8.1    3.69  .03    "hello.aif"  4
i 2603  12.29  5.83  .056   "fox.aif"    4

// A reverb of uniform noise
//ins   strt   dur   scale  signal       response
i 2603  18.62  3.69  .024   "hello.aif"  5
i 2603  22.81  5.83  .042   "fox.aif"    5

// Noise that does not decay
//ins   strt   dur   scale  signal       response
i 2603  29.14  3.69  .012   "hello.aif"  6
i 2603  33.33  5.83  .013   "fox.aif"    6
</CsScore>
</CsoundSynthesizer>
