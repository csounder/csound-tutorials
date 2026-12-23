<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1202-modern.csd: From a Slow Heart to a Fast Sound
// Mark Ballora, Bruce Pennycook, Leon Glass. From The Csound Book, CD-ROM chapter 12. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Glassy@global:i   = ftgen(1, 0, 8192, 9, 1, 1, 0, 4, .2, 0, 9, .1, 0, 12, .1, 0, 15, .1, 0, 21, .1, 45)  // glassy
Higher@global:i   = ftgen(2, 0, 8192, 10, .3, 0, 0, 0, .1, .1, .1, .1, .1, .1)  // fundamental and higher partials
Partials@global:i = ftgen(3, 0, 8192, 9, 3, 1, 0, 4, 1, 0, 5, 1, 0, 6, 1, 0)  // partials 3, 4, 5 and 6
Square@global:i   = ftgen(4, 0, 8192, 10, 1, 0, .3, 0, .2, 0, .143, 0, .111)  // square
HRV@global:i      = ftgen(10, 0, 4096, -23, "hrv.txt")  // 3552 heart beats: the seconds between one and the next

instr 100                                 // reads the heart beats and plays them
  comp:i = p4                             // how many times faster than the heart
  angle:i = p5                            // where this stream is, in radians
  last:i = p6                             // stop after this many seconds
  beat:i = 0
  start:i = 0
  while start < last && beat < 3552 do
    hrv:i = table:i(beat, HRV)            // seconds until the next beat
    schedule(1, start, hrv/comp, hrv, angle)
    start += hrv/comp                     // the beats are cumulative
    beat += 1
  od
endin
instr 1
  dur:i = p3
  hrv:i = p4
  ipitch:i = 1 / hrv * 440             // a faster heart is a higher pitch
  vol:i = ampdb(hrv) * 0.09
  one:k = hrv * p5                     // the angle follows the heart, too
  two:k = 0
  // four ranges of the data, four waveforms
  wave:i = hrv < 0.8 ? 2 : (hrv < 0.95 ? 3 : (hrv < 1.1 ? 1 : 4))
  env:k = linen:k(vol, dur * 0.01, dur, dur * 0.15)
  a5:a = oscili:a(env, ipitch, wave)
  // ambisonic encoding
  ax:a = a5 * cos(one) * cos(two)
  ay:a = a5 * sin(one) * cos(two)
  az:a = a5 * sin(two)                 // zero: there is no height
  aw:a = a5 * 0.707
  // decoding for four loudspeakers
  a1:a = aw + ax * 0.707 + ay * 0.707  // right front, 45 degrees
  a2:a = aw + ax * 0.707 - ay * 0.707  // right rear, 315 degrees
  a3:a = aw - ax * 0.707 - ay * 0.707  // left rear, 225 degrees
  a4:a = aw - ax * 0.707 + ay * 0.707  // left front, 135 degrees
  // WITH nchnls = 4: outq a4, a1, a3, a2
  outch 1, a4 + a3 * 0.6, 2, a1 + a2 * 0.6 // folded to stereo, the rear softer
endin
</CsInstruments>
<CsScore>
// THE SAME DATA 4, 12.5, 50 AND 200 TIMES FASTER THAN THE HEART
//ins  strt  dur  faster  angle   seconds
i 100  0     0    4       2.3562  12
i 100  12    0    12.5    2.3562  12
i 100  24    0    50      2.3562  12
i 100  36    0    200     2.3562  12

e 49  // time for the last notes
</CsScore>
</CsoundSynthesizer>
