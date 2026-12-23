<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 209-modern.csd: A Twelve-Tone Row Player
// Jon Christopher Nelson. From The Csound Book, chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Square@global:i = ftgen(4, 0, 513, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111, 0, .0909, 0, .077, 0, .0666)  // square wave
Hump@global:i   = ftgen(10, 0, 1024, -19, 1, .5, 270, .5)  // envelope
Row@global:i    = ftgen(38, 0, 16, -2, 2, 1, 9, 10, 5, 3, 4, 0, 8, 7, 6, 11)  // the twelve-tone row

instr 209
  amp:i = p4
  repeats:i = p5                       // times each note of the row is struck
  seed:i = p6                          // the same seed gives the same octaves

  rate:i = repeats * 12 / p3
  env:k = oscil:k(amp, rate, Hump)
  step:k = phasor:k(1 / p3) * 12             // counts through the row
  pitchClass:k = table:k(step, Row)
  octave:k = abs(int(randh:k(6, rate, seed))) + 5
  freq:k = cpspch(octave + pitchClass * 0.01)
  outall(oscil:a(env, freq, Square))
endin
</CsInstruments>
<CsScore>
// one strike for each note of the row
//ins  strt  dur  amp   rep  seed
i 209  0     4    0.6   1    .1
s
f0 1
s
// the same seed, so the same octaves
//ins  strt  dur  amp   rep  seed
i 209  0     4    0.6   1    .1
s
f0 1
s
// a new seed
//ins  strt  dur  amp   rep  seed
i 209  0     4    0.6   1    .2
s
f0 1
s
// two strikes for each note
//ins  strt  dur  amp   rep  seed
i 209  0     4    0.3   2    .3
s
f0 1
s
//ins  strt  dur  amp   rep  seed
i 209  0     4    0.3   2    .4
s
f0 1
s
// four strikes for each note
//ins  strt  dur  amp   rep  seed
i 209  0     4    0.75  4    .5
s
f0 1
s
//ins  strt  dur  amp   rep  seed
i 209  0     4    0.75  4    .6
</CsScore>
</CsoundSynthesizer>
