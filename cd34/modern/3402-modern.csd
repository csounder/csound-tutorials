<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3402-modern.csd: The Torus Map as Finger Cymbals
// John ffitch. From The Csound Book, CD-ROM chapter 34. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE

gcym1@global:i = 0.3
gcym2@global:i = 0.3

instr 2                                             // seven cymbals, from the torus map
  iK:i = 1 + p4 / 10000                             // k grows through the piece
  // the torus map, once for the whole gesture
  gcym1 = gcym1 + iK * sin(gcym2)
  gcym1 = gcym1 - 6.283185307179586 * floor(gcym1 / 6.283185307179586)
  gcym2 = gcym2 + gcym1
  gcym2 = gcym2 - 6.283185307179586 * floor(gcym2 / 6.283185307179586)
  ipitch:i = gcym1 + 9                              // basic pitch of the gesture
  speed:i = 0.75 * gcym2 / 3.141592653589793        // its speed
  ipan:i = frac(speed * 100)                        // more digits of the speed
  time:i = 0
  icount:i = 0
  while icount < 7 do
  // the torus map, once for every note
  gcym1 = gcym1 + iK * sin(gcym2)
  gcym1 = gcym1 - 6.283185307179586 * floor(gcym1 / 6.283185307179586)
  gcym2 = gcym2 + gcym1
  gcym2 = gcym2 - 6.283185307179586 * floor(gcym2 / 6.283185307179586)
  next:i = speed + gcym1 / 3.141592653589793
  event_i "i", 7, time * 0.27, (10 + next) * 0.27, ipitch + 0.1 * gcym2 / 3.141592653589793, 0.22, ipan
  time = time + next
  icount = icount + 1
  od
endin

instr 7                                             // finger cymbals
  // finger cymbals when high f, lower pitches interesting too
  i1:i = cpsoct(p4)
  k1:k = expseg:k(0.0001, 0.05, p5, p3 - 0.05, 0.0001) // env
  k2:k = linseg:k(1.69, 0.1, 1.75, p3 - 0.1, 1.69)  // power to partials
  a1:a = foscil(k1, i1, 1, 2.01, k2, 1)
  left:a = a1 * p6
  right:a = a1 * (1 - p6)
  outch 1, left, 2, right
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  beat
i 2    0     1    0
i 2    5     1    100
i 2    10    1    200
i 2    15    1    400
i 2    20    1    600
i 2    25    1    766
f0 32
</CsScore>
</CsoundSynthesizer>
