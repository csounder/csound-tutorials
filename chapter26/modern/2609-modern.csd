<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2609-modern.csd: Cross Synthesis
// R. Erik Spjut. From The Csound Book, chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Fifth@global:i       = ftgen(1, 0, 0, -1, "5th.aif", 0, 0, 0)  // Beethoven, Fifth Symphony
WilliamTell@global:i = ftgen(2, 0, 0, -1, "wilmTell.aif", 0, 0, 0)  // Rossini, William Tell

instr 2609                                   // music demos
  outall(ftconv:a(soundin:a(p5), p6, 1024) * p4)
endin
</CsInstruments>
<CsScore>
// Beethoven, Fifth Symphony
//ins   strt   dur   scale  signal       response
i 2609  0      3.65  .0041  "hello.aif"  1
i 2609  4.15   5.79  .0056  "fox.aif"    1

// Rossini, William Tell
//ins   strt   dur   scale  signal       response
i 2609  10.44  2.18  .0094  "hello.aif"  2
i 2609  13.12  4.32  .0099  "fox.aif"    2
</CsScore>
</CsoundSynthesizer>
