<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// costello-line-modern.csd: Cloud of Filtered Voices
// Sean Costello. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 65536, -1, "apocalypse.aiff", 0, 4, 0)

instr 3                            // this instrument uses oscili to read a sample that has
  // been stored in a function table using GEN01.

  ifn:i = p6
  length:i = ftlen(ifn)
  sampfreq:i = p4 * (sr / length)  // calculates the frequency (the speed or rate)
  // for the oscili so that
  // p4 is a scalar on the frequency
  // of the sample. when p4 is 1
  // there will be no change from the
  // samples original frequency.
  // p4=.5 will cause it to sound one octave
  // lower, p4=2 will be an octavce higher, etc...

  amp:i = p5 * 32000

  // amplitude envelope for sample playback oscillator
  env:k = linseg:k(0, 0.01, 1, p3 - 0.11, 1, 0.1, 0)
  sig:a = oscili:a(env, sampfreq, ifn)

  // envelope controlling bandwidth of reson filters. at the beginning of the
  // composition, the bandwidth is narrow, and the output of the reson filter
  // strongly emphasizes a few harmonics of the sample, while attenuating all
  // others.  the bandwidth gradually widens throughout the piece, until the
  // 40 second mark, at which point the bandwidth is 100 times wider than at
  // the beginning of the piece. from 40 seconds until the end of the piece,
  // the bandwidth narrows to the original starting width.
  kq1:k = expseg:k(0.01, 40, 1, p3, 0.01)
  kq:k = kq1 * 500

  // envelope controlling center frequency of afilt.
  freq:k = linseg:k(0, 40, 2000 * p4, p3 - 2, 300, p3, 0)

  // asig is filtered by a reson filter, with changing
  // bandwidth and center frequency.
  filt:a = reson(sig, freq, kq, 1)

  // delayed output of afilt
  adelay1:a = delay(filt, 0.6)

  // envelope controlling center frequency of AFILT2. the direction
  // of frequency change is roughly opposite to afilt.
  freq2:k = linseg:k(3000 * p4, 40, 0, p3 - 2, 2500 * p4, p3, 0)

  // again, asig is filtered by a reson filter, with changing
  // bandwidth and center frequency (in this case, the frequency
  // is moving in opposite directions.
  filt2:a = reson(sig, freq2, kq, 1)

  // delayed output of AFILT2.
  delay2:a = delay(filt2, 0.6)

  // each output channel consists of the output of one reson
  // filter, and the delayed output of the other reson filter.
  left:a = (filt + delay2) * 2
  right:a = (filt2 + adelay1) * 2

  outs left, right

endin
</CsInstruments>
<CsScore>
i 3 0      50 1    1   2
i 3 .6     50 1    1   2
i 3 .3     50 1    1   2
i 3 .9     50 1    1   2
i 3 0      50 1.2  1   2
i 3 1.0125 50 1.2  1.2 2
i 3 0      50 .75  1   2
i 3 .4     50 .75  1   2
i 3 .8     50 .75  1   2
i 3 1.2    50 .75  1   2
i 3 0      50 1.33 1   2
i 3 0.45   50 1.33 1   2
i 3 0.223  50 1.33 1   2
i 3 0.773  50 1.33 1   2
i 3 0      50 1.5  1   2
// i3 0 50 .5 .8 2
// i3 .6 50 .5 .8 2
//i3 1.8  50 .5    .8 2
i 3  0    50 1.667 1  2
i 3  0.34 50 1.667 1  2
</CsScore>
</CsoundSynthesizer>
