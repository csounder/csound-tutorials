<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1413-modern.csd: Bandwidth and Skirtwidth
// Michael Clarke. From The Csound Book, chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 4096, 10, 1)  // sine
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1413
  band:k = linseg(100, p3 / 4, 0, p3 / 4, 100, p3 / 2, 100)
  rise:k = linseg(0.003, p3 / 2, 0.003, p3 / 4, 0.01, p3 / 4, 0.003)
  // amplitude, fundamental, formant, octaviation
  // bandwidth, rise, duration, decay; overlaps, tables, total
  out:a = fof(0.4, 100, 440, 0,
             band, rise, 0.02, 0.007,
             3, Sine, Sigmoid, p3)
  outall(out)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1413  0     10
</CsScore>
</CsoundSynthesizer>
