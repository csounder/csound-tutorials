<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1502-modern.csd: A Tambura Sample in a FOF Grain
// Per Byrne Villez. From The Csound Book, chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Tambura@global:i = ftgen(1, 0, 32768, 1, "tambura.aif", 0, 0, 0)  // a short tambura loop
Sigmoid@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1502                                 // FOF that processes a tambura sample
  // the formant is now the speed of the sample: 1 is its own pitch
  out:a = fof(0.15, p4, 1, 0, 0, 0.003, 0.02, 0.005, 20, Tambura, Sigmoid, p3, 0, 1)
  outall(out)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  freq
i 1502  0     8    155
</CsScore>
</CsoundSynthesizer>
