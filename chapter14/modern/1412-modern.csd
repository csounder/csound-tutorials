<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1412-modern.csd: Shorter and Shorter Grains
// Michael Clarke. From The Csound Book, chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 4096, 10, 1)  // sine
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1412
  decay:k = expon(0.3, p3, 0.003)
  // amplitude, fundamental, formant, octaviation
  // bandwidth, rise, duration, decay; overlaps, tables, total
  out:a = fof(0.45, 2, 300, 0,
             0, 0.003, 0.01 + decay, decay,
             2, Sine, Sigmoid, p3)
  outall(out)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1412  0     10
</CsScore>
</CsoundSynthesizer>
