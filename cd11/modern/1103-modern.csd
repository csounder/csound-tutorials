<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1103-modern.csd: A Module with Four Graphs
// Jean Piché. From The Csound Book, CD-ROM chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cutoff@global:i   = ftgen(11, 0, 1025, -5, 200, 300, 6000, 300, 500, 200, 9000, 224, 150)  // graph 1, exponential: cutoff frequency
Delay@global:i    = ftgen(12, 0, 1025, -7, .001, 256, .012, 256, .002, 256, .02, 256, .0005)  // graph 2, linear: delay of the flanger
Feedback@global:i = ftgen(13, 0, 1025, -7, 0, 200, .85, 600, .3, 224, .9)  // graph 3, linear: feedback
Pan@global:i      = ftgen(14, 0, 1025, -8, .5, 200, .1, 300, .9, 300, .3, 224, .5)  // graph 4, spline: position

gcutoff@global:k init 1000
gdelay@global:k init 0.005
gfeed@global:k init 0
gpan@global:k init 0.5

instr 199  // reads the graphs, as cecilia did
  gcutoff = oscil1i(0, 1, p3, 11)
  gdelay = oscil1i(0, 1, p3, 12)
  gfeed = oscil1i(0, 1, p3, 13)
  gpan = oscil1i(0, 1, p3, 14)
endin

instr 1    // the module: source, filter and flanger
  env:k = linseg:k(0, 0.5, 0.16, p3 - 1.5, 0.16, 1, 0)
  a1:a = vco2(env, cpspch(p4))
  a2:a = vco2(env, cpspch(p4) * 1.005)
  a3:a = vco2(env, cpspch(p5))
  a4:a = vco2(env, cpspch(p6) * 0.997)
  sig:a = a1 + a2 + a3 + a4
  sig = moogladder(sig, gcutoff, 0.3)
  flang:a = flanger(sig, a(gdelay), gfeed, 0.05)
  aout:a = (sig + flang) * 0.6
  outch 1, aout * sqrt(1 - gpan), 2, aout * sqrt(gpan)
endin
</CsInstruments>
<CsScore>
// THE GRAPHS
//ins  strt  dur
i 199  0     16

// THE MODULE: ONE NOTE, AS WITH THE KEYWORD #min
//ins  strt  dur  pch1  pch2  pch3
i 1    0     16   6.00  6.07  7.03
</CsScore>
</CsoundSynthesizer>
