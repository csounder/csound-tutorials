<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3802-modern.csd: A Piano That Can Glissando
// James Mobberley. From The Csound Book, CD-ROM chapter 38. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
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
// ORIGINAL PITCH
//ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    0     3.17  0       0       12    8    2    .5      .5      4      0

// FROM ONE OCTAVE BELOW TO ONE OCTAVE ABOVE
//ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    3.5   3.17  -12     12      12    8    1    .5      .5      4      0

// FROM A SEMITONE ABOVE TO A SEMITONE BELOW
//ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    8.5   3.17  1       -1      12    8    2    .5      .5      4      0

// 31 STEPS IN THE OCTAVE: FROM 5 TO 9 STEPS ABOVE
//ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    12    3.17  5       9       31    8    2    .5      .5      4      0

// ONE STEP IN THE OCTAVE: FROM 8 OCTAVES BELOW TO 8 ABOVE
//ins  strt  dur   glsbeg  glsend  incr  vol  env  panbeg  panend  table  rev
i 1    15.5  3.17  -8      8       1     8    1    .5      .5      4      0
</CsScore>
</CsoundSynthesizer>
