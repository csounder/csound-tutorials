<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1416-modern.csd: FOG that Disintegrates
// Michael Clarke. From The Csound Book, chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sample@global:i  = ftgen(1, 0, 131072, 1, "basmrmba.aif", 0, 4, 1)  // a bass marimba phrase
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1416                                   // sample-based FOG that disintegrates
  density:a = linseg(100, p3 * 0.7, 5, p3 * 0.3, 5)      // from 100 grains a second to 5
  env:a = linseg(0, p3 * 0.01, 1, p3 * 0.9, 1, p3 * 0.09, 0)
  place:a = phasor(sr / ftlen(Sample))
  // amplitude, density, pitch, place in the sample
  // octaviation, bandwidth, rise, duration, decay; overlaps, tables, total, phase, mode
  grains:a = fog(0.45, density, 1, place,
                 0, 0, 0.01, 0.02, 0.01, 2, Sample, Sigmoid, p3, 0, 1)
  outall(grains * env)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1416  0     9
</CsScore>
</CsoundSynthesizer>
