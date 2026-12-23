<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1501-modern.csd: A Simple FOF Synthesizer
// Per Byrne Villez. From The Csound Book, chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 4096, 10, 1)  // sine
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1501                                 // simple FOF
  out:a = fof(0.45, 440, 800, 0, 80, 0.003, 0.02, 0.007, 50, Sine, Sigmoid, p3, 0, 0)
  outall(out)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1501  0     10
</CsScore>
</CsoundSynthesizer>
