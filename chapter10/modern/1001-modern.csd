<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1001-modern.csd: Tone-Wheel Organ with a Rotating Speaker
// Hans Mikelson. From The Csound Book, chapter 10. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Wheel@global:i  = ftgen(1, 0, 8192, 10, 1, .02, .01)  // sine with a little 2nd and 3rd
Low@global:i    = ftgen(2, 0, 1024, 10, 1, 0, .2, 0, .1, 0, .05, 0, .02)  // the twelve lowest wheels
Narrow@global:i = ftgen(3, 0, 256, 7, .2, 110, .4, 18, 1, 18, .4, 110, .2)  // beam of the high frequencies
Wide@global:i   = ftgen(4, 0, 256, 7, .4, 80, .6, 16, 1, 64, 1, 16, .6, 80, .4)  // beam of the middle frequencies
Warm@global:i   = ftgen(5, 0, 8192, 8, -.8, 336, -.78, 800, -.7, 5920, .7, 800, .78, 336, .8)  // moderate distortion
Fuzz@global:i   = ftgen(6, 0, 8192, 8, -.8, 336, -.76, 3000, -.7, 1520, .7, 3000, .76, 336, .8)  // more distortion

organ@global:a = init(0)                     // everything the organ sends to the speaker
speed@global:i = init(1)                     // where the rotor switch is now
hornRate@global:k = init(0.8)
scoopRate@global:k = init(0.7)

instr 1001                                   // where the rotor starts
  speed = p4
endin

instr 1002                                   // the foot switch: 1 is slow, 10 is fast
  before:i = speed
  speed = p4
  now:i = p4
  hornRate = linseg(before * 0.8, 1, now * 0.8, 0.01, now * 0.8)     // the horn takes a second
  scoopRate = linseg(before * 0.7, 2, now * 0.7, 0.01, now * 0.7)    // the heavy scoop takes two
endin

instr 1003                                   // tone-wheel organ
  key:i = 12 * int(p5) + 100 * (p5 % 1) - 59   // the key pressed
  pitch:i = cpspch(p5)
  shaft:i = p2                                 // the wheels have turned since time 0

  // the lowest twelve wheels are squarer
  wheel1:i = (key - 12) > 12 ? Wheel : Low
  wheel2:i = (key + 7) > 12 ? Wheel : Low
  wheel3:i = key > 12 ? Wheel : Low

  env:k = linseg(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  bars:a = oscil(p6, 0.5 * pitch, wheel1, shaft / (key - 12))        // sub-fundamental
  bars += oscil(p7, 1.4983 * pitch, wheel2, shaft / (key + 7))       // sub-third
  bars += oscil(p8, pitch, wheel3, shaft / key)                      // fundamental
  bars += oscil(p9, 2 * pitch, Wheel, shaft / (key + 12))            // second
  bars += oscil(p10, 2.9966 * pitch, Wheel, shaft / (key + 19))      // third
  bars += oscil(p11, 4 * pitch, Wheel, shaft / (key + 24))           // fourth
  bars += oscil(p12, 5.0397 * pitch, Wheel, shaft / (key + 28))      // fifth
  bars += oscil(p13, 5.9932 * pitch, Wheel, shaft / (key + 31))      // sixth
  bars += oscil(p14, 8 * pitch, Wheel, shaft / (key + 36))           // eighth
  organ += env * bars
endin

// one microphone in front of the rotating speaker; angle is from 0 to 1
opcode leslie(in:a, angle:i):(a)
  length:i = 0.02
  horn:k = oscil(1, hornRate, Wheel, angle)
  scoop:k = oscil(1, scoopRate, Wheel, angle)

  // Doppler: the distance to the microphone keeps changing
  line:a delayr length
  high:a = deltapi(length / 2 - horn * 0.00025)
  low:a = deltapi(length / 2 - scoop * 0.00035)
  delayw(in)

  // the higher the sound, the narrower its beam
  top:a = butterbp(high, 8000, 3000) * oscil:k(1, hornRate, Narrow, angle)
  middle:a = butterbp(high, 3000, 2000) * oscil:k(1, hornRate, Wide, angle)
  bottom:a = butterlp(low, 1000) * (scoop * 0.6 + 1)
  xout(top + middle + bottom)
endop

instr 1004                                   // rotating speaker
  offset:i = p4
  separation:i = p5
  // a lazy S curve for the tube amplifier; Fuzz distorts more than Warm
  amplifier:a = tablei:a(organ / 1.2, Warm, 1, 0.5) * 0.48
  outch(1, leslie(amplifier, offset), 2, leslie(amplifier, offset + separation))
  clear(organ)
endin
</CsInstruments>
<CsScore>
t 0 200

// WHERE THE ROTOR STARTS
//ins   strt  dur  speed
i 1001  0     1    1

// THE FOOT SWITCH: SLOW, FAST, SLOW, FAST
//ins   strt  dur  speed
i 1002  0     6    1
i 1002  +     6    10
i 1002  .     12   1
i 1002  .     6    10

// THE ORGAN
//ins   strt  dur  amp    pch    sub  sub3  fund  2nd  3rd  4th  5th  6th  8th
i 1003  0     6    0.006  8.04   8    8     8     8    3    2    1    0    4
i 1003  0     6    .      8.11   .    .     .     .    .    .    .    .    .
i 1003  0     6    .      9.02   .    .     .     .    .    .    .    .    .
i 1003  6     1    .      8.04   .    .     .     .    .    .    .    .    .
i 1003  6     1    .      8.11   .    .     .     .    .    .    .    .    .
i 1003  6     1    .      9.04   .    .     .     .    .    .    .    .    .
i 1003  7     1    .      8.04   .    .     .     .    .    .    .    .    .
i 1003  7     1    .      8.11   .    .     .     .    .    .    .    .    .
i 1003  7     1    .      9.02   .    .     .     .    .    .    .    .    .
i 1003  8     1    .      8.04   .    .     .     .    .    .    .    .    .
i 1003  8     1    .      8.09   .    .     .     .    .    .    .    .    .
i 1003  8     1    .      9.01   .    .     .     .    .    .    .    .    .
i 1003  9     8    .      8.04   .    .     .     .    .    .    .    .    .

// THE ROTATING SPEAKER
//ins   strt  dur  amp    pch    sub  sub3  fund  2nd  3rd  4th  5th  6th  8th
i 1003  9     8    .      8.08   .    .     .     .    .    .    .    .    .
i 1003  9     8    .      8.11   .    .     .     .    .    .    .    .    .
i 1003  17    16   0.006  10.04  8    4     8     3    1    1    0    0    3
i 1003  20    13   0.006  9.09   8    4     8     3    1    1    0    0    3
i 1003  23    10   0.006  8.04   8    4     8     3    1    1    0    0    3
i 1003  26    7    0.006  7.04   8    4     8     3    1    1    0    0    3
//ins   strt  dur   offset  separation
i 1004  0     33.2  .5      .1
</CsScore>
</CsoundSynthesizer>
