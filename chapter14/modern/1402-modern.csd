<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1402-modern.csd: Amplitude Envelope
// Michael Clarke. From The Csound Book, chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 4096, 10, 1)  // sine
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1402
  env:a = linseg(0, p3 * 0.3, 0.6, p3 * 0.4, 0.45, p3 * 0.3, 0)
  // amplitude, fundamental, formant, octaviation
  // bandwidth, rise, duration, decay; overlaps, tables, total
  out:a = fof(env, 200, 650, 0,
             40, 0.003, 0.02, 0.007,
             5, Sine, Sigmoid, p3)
  outall(out)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1402  0     3
</CsScore>
</CsoundSynthesizer>
