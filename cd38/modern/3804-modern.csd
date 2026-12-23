<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3804-modern.csd: Hairpins without End
// James Mobberley. From The Csound Book, CD-ROM chapter 38. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Pluck@global:i = ftgen(2, 0, 131072, 1, "pluck.flac", 0, 0, 0)  // PLUCKED C6 (2.49 SECONDS)
Grand@global:i = ftgen(4, 0, 262144, 1, "grand.flac", 0, 0, 0)  // PIANO, A3 (3.17 SECONDS)

instr 1                                                   // sampenv: samples in a table, with pitch, volume, envelope and pan
  i1:i = p3                                               // keep the duration of the original sound file
  i2:i = 1 / p3
  i3:i = exp(log(2) * p4 / p6)                            // starting pitch, as a multiplier
  i4:i = exp(log(2) * p5 / p6)                            // ending pitch, as a multiplier
  // without a glissando, the log below would be a division by zero
  if p4 == p5 goto nondiv
  goto rest
nondiv:
  i5:i = (p4 + p5) / 2
  i6:i = 1 / (exp(log(2) * i5 / p6))
  goto dur
rest:
  i6 = log(i4 / i3) / (i4 - i3)
dur:
  // the duration of the result
  p3 = i1 * i6
  amp:i = p7 * 0.12                                       // .12 is the basic volume (it was 3000)
  env1:k = linseg:k(0, 0.01, amp, p3 - 0.02, amp, 0.01, 0) // no click
  env2:k = linseg:k(0, 0.01, amp, (p3 * 0.75) - 0.01, amp, p3 * 0.25, 0) // taper
  env3:k = linseg:k(0, p3 * 0.5, amp, p3 * 0.5, 0)        // hairpin
  env4:k = linseg:k(0, p3 - 0.01, amp, 0.01, 0)           // cresc
  env5:k = linseg:k(0, 0.01, amp, p3 - 0.01, 0)           // dim
  env6:k = linseg:k(0, p3 * 0.95, amp, p3 * 0.05, 0)      // cresc taper
  env7:k = linseg:k(0, p3 * 0.05, amp, p3 * 0.95, 0)      // ramp dim
  // a line from 0 to 1, bent by the glissando
  a1:a = expseg:a(i2 * i3, p3, i2 * i4)
  a1 = phasor:a(a1)
  if p12 == -1 goto revrse
  goto read
revrse:
  a1 = 1 - a1                                             // from the last sample to the first
read:
  a2:a = tablei:a(a1 * (sr * i1), p11)
  if p8 == 1 goto noclick
  if p8 == 2 goto taper
  if p8 == 3 goto hairpin
  if p8 == 4 goto cresc
  if p8 == 5 goto dim
  if p8 == 6 goto cresctaper
  if p8 == 7 goto rampdim
noclick:
  a2 = a2 * env1
  goto place
taper:
  a2 = a2 * env2
  goto place
hairpin:
  a2 = a2 * env3
  goto place
cresc:
  a2 = a2 * env4
  goto place
dim:
  a2 = a2 * env5
  goto place
cresctaper:
  a2 = a2 * env6
  goto place
rampdim:
  a2 = a2 * env7
place:
  kpan:k = linseg:k(p9, p3, p10)
  outch 1, a2 * (1 - kpan), 2, a2 * kpan
endin
</CsInstruments>
<CsScore>
// FIVE VOICES. EVERY NOTE STARTS IN THE MIDDLE OF THE ONE BEFORE
//ins  strt   dur   glsbeg  glsend  incr  vol   env  panbeg  panend  table  rev
i 1    0      2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    0      2.49  -5      -5      12    13    3    0.2     0.2     2      -1
i 1    0      2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    0      3.17  -21     -21     12    19    3    0.35    0.35    4      -1
i 1    0      3.17  -24     -24     12    19    3    0.65    0.65    4      -1
i 1    1.277  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    1.705  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    2.112  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    2.527  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    3.383  2.49  -5      -5      12    13    3    0.2     0.2     2      -1
i 1    3.8    2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    4.271  2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    5.058  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    5.069  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    5.553  3.17  -21     -21     12    19    3    0.35    0.35    4      0
i 1    6.323  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    6.439  2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    6.493  3.17  -24     -24     12    19    3    0.65    0.65    4      0
i 1    6.756  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    7.622  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    8.42   2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    8.566  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    8.939  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    10.12  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    10.2   2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    10.75  2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    10.98  3.17  -21     -21     12    19    3    0.35    0.35    4      0
i 1    11.48  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    11.87  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    12.77  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    12.84  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    13.06  3.17  -24     -24     12    19    3    0.65    0.65    4      -1
i 1    13.53  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    14.04  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    15.02  2.49  -9      -9      12    13    3    0.8     0.8     2      0
i 1    15.25  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    15.34  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    16.55  3.17  -21     -21     12    19    3    0.35    0.35    4      -1
i 1    16.63  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    16.96  2.49  -5      -5      12    13    3    0.2     0.2     2      -1
i 1    17.14  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    17.91  2.49  0       0       12    13    3    0.5     0.5     2      -1
i 1    18.72  2.49  -5      -5      12    13    3    0.2     0.2     2      0
i 1    19.21  2.49  0       0       12    13    3    0.5     0.5     2      0
i 1    19.29  2.49  -9      -9      12    13    3    0.8     0.8     2      -1
i 1    19.5   3.17  -24     -24     12    19    3    0.65    0.65    4      -1
i 1    20.4   2.49  -5      -5      12    11.7  3    0.2     0.2     2      -1
i 1    20.46  2.49  0       0       12    11.6  3    0.5     0.5     2      0
i 1    21.42  2.49  -9      -9      12    9.48  3    0.8     0.8     2      -1
i 1    21.73  2.49  0       0       12    8.82  3    0.5     0.5     2      -1
i 1    22.02  3.17  -21     -21     12    12    3    0.35    0.35    4      0
i 1    22.11  2.49  -5      -5      12    8     3    0.2     0.2     2      0
i 1    23.01  2.49  0       0       12    6.05  3    0.5     0.5     2      -1
i 1    23.52  2.49  -9      -9      12    4.94  3    0.8     0.8     2      0
i 1    23.78  2.49  -5      -5      12    4.37  3    0.2     0.2     2      0
</CsScore>
</CsoundSynthesizer>
