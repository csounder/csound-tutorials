<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1706-modern.csd: An Algorithmic Music Generator
// Russell Pinkston. From The Csound Book, chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Pitches1@global:i = ftgen(1, 0, 8, -2, 6.00, 6.07, 7.00, 7.07, 8.00, 8.03, 8.07, 8.10)  // C minor 7, with octave doublings
Loudness@global:i = ftgen(2, 0, 129, 9, .25, 1, 0)  // a quarter of a sine wave
Rhythm1@global:i  = ftgen(3, 0, 2, -2, .25, .125)  // just quarters and 8ths
Rhythm2@global:i  = ftgen(4, 0, 8, -2, .25, .25, .125, .125, .125, .125, .0625, .0625)  // mostly 8ths, some quarters and 16ths
Pitches2@global:i = ftgen(5, 0, 32, -2, 9.05, 9.05, 9.05, 9.05, 9.05, 10.05, 10.05, 10.05, 8.05, 8.05, 9.055, 9.055, 10.055, 9.045, 9.045, 8.055, 8.055, 10.055, 10.055, 9.0525, 9.0525, 9.0525, 9.0475, 9.0475, 9.0475)  // lots of Fs, some a quarter or an 8th of a tone away, and rests
Pitches3@global:i = ftgen(6, 0, 8, -2, 7.03, 7.03, 7.03, 7.03, 7.05, 7.05, 6.10)  // low E flats and Fs, an occasional B flat or rest
Rhythm3@global:i  = ftgen(7, 0, 4, -2, .0625, .0625, .125)  // two thirds 16ths, one third 8ths

instr 1706                                   // algorithmic music generator
  longest:i = 0.2501
  phrase:k = expseg(0.001, p8, 1, p3 - p8 - p9, 1, p9, 0.001)

  // three streams of random numbers that never stop
  random1:k = rand(0.5, p12)
  random2:k = rand(0.5, p13)
  random3:k = rand(0.5, p14)
note:
  // the choices are random, but only from what is in the tables
  dur:i = table(0.5 + i(random1), p5, 1)
  amp:i = 0.25 + 0.75 * table(dur / longest, p7, 1)
  pch:i = table(0.5 + i(random2), p6, 1)
  pan:i = 0.5 + i(random3)
  if pch == 0 goto rest                      // a 0 in the table is a rest
  pitch:i = cpspch(pch)
  rise:i = p10 * dur
  decay:i = p11 * dur
  env:k = expseg(0.001, rise, 1, dur - rise - decay, 1, decay, 0.001)
  string:a = pluck(env * amp * p4, pitch, pitch, 0, 1, 0, 0) * phrase
  outch(1, string * sqrt(pan), 2, string * sqrt(1 - pan))
rest:
  timout 0, dur, wait
  reinit note
wait:
endin
</CsInstruments>
<CsScore>
// TWO PRIMARY VOICES FOR THE BASIC RHYTHM TRACK
//ins   strt    dur  amp   durfn  pchfn  ampfn  rise  decay  nrise  ndec  seed1    seed2    seed3
i 1706  0       40   0.48  3      1      2      .001  3      .001   .1    .030251  .071983  .022186
i 1706  2       38   0.48  3      1      2      .001  3      .001   .1    .070703  .012719  .081447

// A SOLO VOICE WITH SOME QUARTER TONES AND SHORTER DURATIONS
//ins   strt    dur  amp   durfn  pchfn  ampfn  rise  decay  nrise  ndec  seed1    seed2    seed3
i 1706  12      12   0.6   4      5      2      2     3      .001   .1    .010149  .100153  .012345

// A SECOND, FASTER SOLO WITH LOWER PITCHES
//ins   strt    dur  amp   durfn  pchfn  ampfn  rise  decay  nrise  ndec  seed1    seed2    seed3
i 1706  25.125  10   0.48  7      6      2      2     3      .001   .1    .030251  .071983  .022186
</CsScore>
</CsoundSynthesizer>
