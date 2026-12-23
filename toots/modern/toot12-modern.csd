<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot12-modern.csd - Tables and Labels
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// C major scale, one octave, as an array of pitches
Scale@global:i[] = [8.00, 8.02, 8.04, 8.05, 8.07, 8.09, 8.11, 9.00]

instr Melody
  amp:i    = ampdbfs(p4)
  direct:i = p5
  method:i = p6                       // 1 direct, 2 lfo, 3 random
  rate:i   = p7
  seed:i   = p8

  index:k = init(direct)
  if method == 2 then
    index = phasor:k(rate) * lenarray(Scale)
  elseif method == 3 then
    index = abs(randh:k(7, rate, seed))
  endif

  env:a  = linseg(0, p3 * 0.1, amp, p3 * 0.9, 0)
  tone:a = poscil(env, cpspch(Scale[int(index)]))
  outall(tone)
endin

</CsInstruments>
<CsScore>
// method 1 - direct index of table values
//  ins   start dur dB   index     method    rate      seed
  i "Melody"     0    0.5  -4   7         1         0         0
  i "Melody"     0.5  0.5  -4   6         1         0         0
  i "Melody"     1    0.5  -4   5         1         0         0
  i "Melody"     1.5  0.5  -4   4         1         0         0
  i "Melody"     2    0.5  -4   3         1         0         0
  i "Melody"     2.5  0.5  -4   2         1         0         0
  i "Melody"     3    0.5  -4   1         1         0         0
  i "Melody"     3.5  0.5  -4   0         1         0         0
  i "Melody"     4    0.5  -4   0         1         0         0
  i "Melody"     4.5  0.5  -4   2         1         0         0
  i "Melody"     5    0.5  -4   4         1         0         0
  i "Melody"     5.5  2.5  -4   7         1         0         0
  f0      10
s
// method 2 - lfo index of table values
//  ins   start dur dB   index     method    rate      seed
  i "Melody"     0    2    -4   0         2         1         0
  i "Melody"     3    2    -4   0         2         2         0
  i "Melody"     6    2    -4   0         2         4         0
  i "Melody"     9    2    -4   0         2         8         0
  i "Melody"     12   2    -4   0         2         16        0
  f0      16
s
// method 3 - random index of table values
//  ins   start dur dB   index     method    rate      seed
  i "Melody"     0    2    -4   0         3         2         0.1
  i "Melody"     3    2    -4   0         3         3         0.2
  i "Melody"     6    2    -4   0         3         4         0.3
  i "Melody"     9    2    -4   0         3         7         0.4
  i "Melody"     12   2    -4   0         3         11        0.5
  i "Melody"     15   2    -4   0         3         18        0.6
  i "Melody"     18   2    -4   0         3         29        0.7
  i "Melody"     21   2    -4   0         3         47        0.8
  i "Melody"     24   2    -4   0         3         76        0.9
  i "Melody"     27   2    -4   0         3         123       0.9
  i "Melody"     30   5    -4   0         3         199       0.1

</CsScore>
</CsoundSynthesizer>
