<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1414a-modern.csd: FOG at Different Speeds and Pitches
// Michael Clarke. From The Csound Book, chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sample@global:i  = ftgen(1, 0, 131072, 1, "basmrmba.aif", 0, 4, 1)  // a bass marimba phrase
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

instr 1414                                   // basic FOG
  pitch:i = p4
  speed:i = p5
  env:a = linseg(0, p3 * 0.01, 1, p3 * 0.9, 1, p3 * 0.09, 0)

  // moves through the sample once in the time it takes to play it
  place:a = phasor(sr / ftlen(Sample) * speed)
  // amplitude, density, pitch, place in the sample
  // octaviation, bandwidth, rise, duration, decay; overlaps, tables, total, phase, mode
  grains:a = fog(0.45, 100, pitch, place,
                 0, 0, 0.01, 0.02, 0.01, 2, Sample, Sigmoid, p3, 0, 1)
  outall(grains * env)
endin
</CsInstruments>
<CsScore>
// THE ORIGINAL
//ins   strt  dur  pitch  speed
i 1414  0     3    1      1

// BACKWARD
//ins   strt  dur  pitch  speed
i 1414  3     3    1      -1

// TWICE AS FAST
//ins   strt  dur  pitch  speed
i 1414  6     3    1      2

// BACKWARD, TWICE AS FAST
//ins   strt  dur  pitch  speed
i 1414  9     3    1      -2

// HALF SPEED
//ins   strt  dur  pitch  speed
i 1414  12    6    1      .5

// AN OCTAVE HIGHER, AT THE ORIGINAL SPEED
//ins   strt  dur  pitch  speed
i 1414  18    3    2      1

// AN OCTAVE LOWER, AT THE ORIGINAL SPEED
//ins   strt  dur  pitch  speed
i 1414  21    3    .5     1
</CsScore>
</CsoundSynthesizer>
