<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1406-modern.csd: Formant Glissando, by Step and Smooth
// Michael Clarke. From The Csound Book, chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 4096, 10, 1)  // sine
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1406                                   // each grain keeps its formant
  formant:a = line(400, p3, 800)
  // amplitude, fundamental, formant, octaviation
  // bandwidth, rise, duration, decay; overlaps, tables, total
  out:a = fof(0.3, 2, formant, 0,
             0, 0.003, 0.5, 0.1,
             3, Sine, Sigmoid, p3, 0, 0)
  outall(out)
endin

instr 1407                                   // the formant keeps moving inside each grain
  formant:a = line(400, p3, 800)
  out:a = fof(0.3, 2, formant, 0,
             0, 0.003, 0.5, 0.1,
             3, Sine, Sigmoid, p3, 0, 1)
  outall(out)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1406  0     10
//ins   strt  dur
i 1407  12    10
</CsScore>
</CsoundSynthesizer>
