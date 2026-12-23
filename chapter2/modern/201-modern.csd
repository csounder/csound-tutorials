<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 201-modern.csd: Reading a Soundfile from a Table
// Jon Christopher Nelson. From The Csound Book, chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Speech@global:i = ftgen(1, 0, 262144, 1, "speech1.aiff", 0, 4, 0)  // a speaking voice

instr 201
  amp:i = p4
  skip:i = p5                          // seconds
  speed:i = p6                         // 1 is normal, 0.5 an octave down

  first:i = int(skip * sr)
  last:i = first + int(sr * p3 * speed)
  env:k = linseg(0, 0.05, amp, p3 - 0.05, amp, 0.02, 0)
  index:a = line(first, p3, last)
  // index:a = line(last, p3, first)         // backwards!
  sig:a = tablei(index, Speech)
  outall(sig * env)
endin
</CsInstruments>
<CsScore>
// twenty copies pile up, each one faster than the last
//ins  strt  dur   amp   skip  speed
i 201  0     11    0.3   0     .25
i 201  .5    10.5  <     <     <
i 201  1     10    .     .     .
i 201  1.5   9.5   .     .     .
i 201  2     9     .     .     .
i 201  2.5   8.5   .     .     .
i 201  3     8     .     .     .
i 201  3.5   7.5   .     .     .
i 201  4     7     .     .     .
i 201  4.5   6.5   .     .     .
i 201  5     6     .     .     .
i 201  5.5   5.5   .     .     .
i 201  6     5     .     .     .
i 201  6.5   4.5   .     .     .
i 201  7     4     .     .     .
i 201  7.5   3.5   .     .     .
i 201  8     3     .     .     .
i 201  8.5   2.5   .     .     .
i 201  9     2     .     .     .
i 201  9.5   1.5   0.15  2     3.5
</CsScore>
</CsoundSynthesizer>
