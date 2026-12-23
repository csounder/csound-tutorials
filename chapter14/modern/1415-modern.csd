<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1415-modern.csd: FOG with a Changing Speed
// Michael Clarke. From The Csound Book, chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sample@global:i  = ftgen(1, 0, 131072, 1, "basmrmba.aif", 0, 4, 1)  // a bass marimba phrase
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1415                                   // dynamic speed change of FOG playback
  // steady, then twice as fast, then a quick turn into reverse
  speed:a = linseg(1, p3 * 0.2, 1, p3 * 0.4, 2, p3 * 0.05, -1, p3 * 0.35, -1)
  place:a = phasor(sr / ftlen(Sample) * speed)
  // amplitude, density, pitch, place in the sample
  // octaviation, bandwidth, rise, duration, decay; overlaps, tables, total, phase, mode
  grains:a = fog(0.45, 100, 1, place,
                 0, 0, 0.01, 0.02, 0.01, 2, Sample, Sigmoid, p3, 0, 1)
  outall(grains)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1415  0     20
</CsScore>
</CsoundSynthesizer>
