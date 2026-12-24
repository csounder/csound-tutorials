<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-rotorls3-modern.csd: Organ with Rotating Speaker
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .02, .01)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 0, .2, 0, .1, 0, .05, 0, .02)
Tab3@global:i = ftgen(3, 0, 256, 7, 0, 110, 0, 18, 1, 18, 0, 110, 0)
Tab4@global:i = ftgen(4, 0, 256, 7, 0, 80, .2, 16, 1, 64, 1, 16, .2, 80, 0)
Tab5@global:i = ftgen(5, 0, 8192, 8, -.8, 336, -.78, 800, -.7, 5920, .7, 800, .78, 336, .8)
Tab6@global:i = ftgen(6, 0, 8192, 8, -.8, 336, -.76, 3000, -.7, 1520, .7, 3000, .76, 336, .8)

// tone wheel organ with rotating speaker

instr 1  // rotor organ #2

  gorgan@global:a init 0
  gorgan2@global:a init 0

  phase:i = p2
  // ikey         =         p6
  key:i = 12 * int(p5 - 6) + 100 * (p5 - 6)
  fqc:i = cpspch(p5)

  // the lower tone wheels have increased odd harmonic content.
  wheel1:i = ((key - 12) > 12 ? 1 : 2)
  wheel2:i = ((key + 7) > 12 ? 1 : 2)
  wheel3:i = (key > 12 ? 1 : 2)
  wheel4:i = 1

  env:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  subfund:a = oscil:a(p6, 0.5 * fqc, wheel1, phase / (key - 12))
  sub3rd:a = oscil:a(p7, 1.4983 * fqc, wheel2, phase / (key + 7))
  fund:a = oscil:a(p8, fqc, wheel3, phase / key)
  a2nd:a = oscil:a(p9, 2 * fqc, wheel4, phase / (key + 12))
  a3rd:a = oscil:a(p10, 2.9966 * fqc, wheel4, phase / (key + 19))
  a4th:a = oscil:a(p11, 4 * fqc, wheel4, phase / (key + 24))
  a5th:a = oscil:a(p12, 5.0397 * fqc, wheel4, phase / (key + 28))
  a6th:a = oscil:a(p13, 5.9932 * fqc, wheel4, phase / (key + 31))
  a8th:a = oscil:a(p14, 8 * fqc, wheel4, phase / (key + 36))

  gorgan = gorgan + env * (subfund + sub3rd + fund + a2nd + a3rd + a4th + a5th + a6th + a8th)
  gorgan2 = gorgan

endin

// rotating speaker
instr 3

  // speaker phase offset
  offf:i = p4
  // phase separation between right and left
  sep:i = p5
  // global input from organ
  sig:a = gorgan

  // distortion effect a lazy "s" curve.  use table 6 for more distortion.
  sig = sig / 40000
  aclip:a = tablei:a(sig, 5, 1, 0.5)
  aclip = aclip * 16000

  // delay buffer for rotating speaker
  leslie:a delayr 0.02, 1

  // acceleration
  env:k = linseg:k(0.8, 1, 8, 2, 8, 1, 0.8, 2, 0.8, 1, 8, 1, 8)
  envlow:k = linseg:k(0.7, 2, 7, 1, 7, 2, 0.7, 1, 0.7, 2, 7, 1, 7)

  // upper doppler effect
  oscl:k = oscil:k(1, env, 1, offf)
  oscr:k = oscil:k(1, env, 1, offf + sep)
  dopl:k = 0.01 - oscl * 0.0002
  dopr:k = 0.012 - oscr * 0.0002
  left:a = deltapi(dopl)
  right:a = deltapi(dopr)

  // lower effect
  oscllow:k = oscil:k(1, envlow, 1, offf)
  oscrlow:k = oscil:k(1, envlow, 1, offf + sep)
  dopllow:k = 0.01 - oscllow * 0.0003
  doprlow:k = 0.012 - oscrlow * 0.0003
  leftlow:a = deltapi(dopllow)
  rightlow:a = deltapi(doprlow)
  delayw aclip

  // filter effect
  // divide into three frequency ranges for directional sound.

  // high pass
  lfhi:a = butterbp(left, 7000, 6000)
  rfhi:a = butterbp(right, 7000, 6000)

  // band pass
  lfmid:a = butterbp(left, 3000, 2000)
  rfmid:a = butterbp(right, 3000, 2000)

  // low pass
  lflow:a = butterlp(leftlow, 1000)
  rflow:a = butterlp(rightlow, 1000)

  flohi:k = oscil:k(1, env, 3, offf)
  frohi:k = oscil:k(1, env, 3, offf + sep)
  flomid:k = oscil:k(1, env, 4, offf)
  fromid:k = oscil:k(1, env, 4, offf + sep)

  // amplitude effect on lower speaker
  alosc:k = oscllow * 0.4 + 1
  arosc:k = oscrlow * 0.4 + 1

  // add all frequency ranges and output the result.
  outs (lfhi * flohi + lfmid * flomid + lflow * alosc) / 32768, (rfhi * frohi + rfmid * fromid + rflow * arosc) / 32768

  gorgan = 0

endin

// rotating speaker
instr 4

  // speaker phase offset
  offf:i = p4

  // phase separation between right and left
  sep:i = 0.2

  // global input from organ
  sig:a = gorgan2

  // distortion effect a lazy "s" curve.  use table 6 for more distortion.
  sig = sig / 40000
  aclip:a = tablei:a(sig, 5, 1, 0.5)
  aclip = aclip * 16000

  // delay buffer for rotating speaker
  leslie:a delayr 0.02, 1

  // acceleration
  env:k = linseg:k(0.8, 1, 8, 2, 8, 1, 0.8, 2, 0.8, 1, 8, 1, 8)
  envlow:k = linseg:k(0.7, 2, 7, 1, 7, 2, 0.7, 1, 0.7, 2, 7, 1, 7)

  // upper doppler effect
  oscl:k = oscil:k(1, env, 1, offf)
  oscr:k = oscil:k(1, env, 1, offf + sep)
  dopl:k = 0.01 - oscl * 0.0002
  dopr:k = 0.012 - oscr * 0.0002
  left:a = deltapi(dopl)
  right:a = deltapi(dopr)

  // lower effect
  oscllow:k = oscil:k(1, envlow, 1, offf)
  oscrlow:k = oscil:k(1, envlow, 1, offf + sep)
  dopllow:k = 0.01 - oscllow * 0.0003
  doprlow:k = 0.012 - oscrlow * 0.0003
  leftlow:a = deltapi(dopllow)
  rightlow:a = deltapi(doprlow)
  delayw aclip

  // filter effect
  // divide into three frequency ranges for directional sound.

  // high pass
  lfhi:a = butterbp(left, 7000, 6000)
  rfhi:a = butterbp(right, 7000, 6000)

  // band pass
  lfmid:a = butterbp(left, 3000, 2000)
  rfmid:a = butterbp(right, 3000, 2000)

  // low pass
  lflow:a = butterlp(leftlow, 1000)
  rflow:a = butterlp(rightlow, 1000)

  flohi:k = oscil:k(1, env, 3, offf)
  frohi:k = oscil:k(1, env, 3, offf + sep)
  flomid:k = oscil:k(1, env, 4, offf)
  fromid:k = oscil:k(1, env, 4, offf + sep)

  // amplitude effect on lower speaker
  alosc:k = oscllow * 0.4 + 1
  arosc:k = oscrlow * 0.4 + 1

  outs (lfhi * flohi + lfmid * flomid + lflow * alosc) / 32768, (rfhi * frohi + rfmid * fromid + rflow * arosc) / 32768

  gorgan2 = 0

endin
</CsInstruments>
<CsScore>
// Tone Wheel Organ with Rotating Speaker rev. 2
// by Hans Mikelson 2/18/97

// GEN functions
// Sine

// Rotating Speaker Filter Envelopes

// Distortion Tables

// score

t 0 200

// Tone Wheel Organ

//  Start Dur Amp Pitch SubFund Sub3rd Fund 2nd 3rd 4th 5th 6th 8th
i 1 0     6   200 8.04  8       8      8    8   3   2   1   0   4
i 1 0     6   .   8.11  .       .      .    .   .   .   .   .   .
i 1 0     6   .   9.02  .       .      .    .   .   .   .   .   .
i 1 6     1   .   8.04  .       .      .    .   .   .   .   .   .
i 1 6     1   .   8.09  .       .      .    .   .   .   .   .   .
i 1 6     1   .   9.01  .       .      .    .   .   .   .   .   .
i 1 7     1   .   8.04  .       .      .    .   .   .   .   .   .
i 1 7     1   .   8.11  .       .      .    .   .   .   .   .   .
i 1 7     1   .   9.02  .       .      .    .   .   .   .   .   .
i 1 8     1   .   8.04  .       .      .    .   .   .   .   .   .
i 1 8     1   .   8.09  .       .      .    .   .   .   .   .   .
i 1 8     1   .   9.01  .       .      .    .   .   .   .   .   .
i 1 9     8   .   8.04  .       .      .    .   .   .   .   .   .
i 1 9     8   .   8.08  .       .      .    .   .   .   .   .   .
i 1 9     8   .   8.11  .       .      .    .   .   .   .   .   .
i 1 17    16  200 10.04 8       8      8    5   3   2   1   .   3

// Rotating Speaker
//  Start Dur  Offset Sep
i 3 0     33.2 .5     .2
// i4    0    33.2  .1     .1
</CsScore>
</CsoundSynthesizer>
