<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3403-modern.csd: The Program Composes Henon
// John ffitch. From The Csound Book, CD-ROM chapter 34. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 8192, 10, 1)  // SINE
BeatTime@global:i = ftgen(2, 0, 1025, -7, .272727, 400, .25, 400, .234375, 225, .22)  // SECONDS PER BEAT, FOR 220 TO 256 BEATS PER MINUTE
Seconds@global:i  = ftgen(3, 0, 1025, -2, 0)  // EMPTY, FOR THE TIME OF EVERY BEAT
Cosine@global:i   = ftgen(4, 0, 8192, 9, 1, 1, 90)  // COSINE, FOR GBUZZ
Accents@global:i  = ftgen(5, 0, 8, -2, 1000, 200, 700, 200)  // ACCENTS OF THE FOUR BEATS

gcym1@global:i = 0.3
gcym2@global:i = 0.3

instr 1                                          // the composer: the c program of the chapter
  // table 3: from beats to seconds, with the accelerando of table 2
  icount:i = 0
  secs:i = 0
  while icount < 1000 do
  tablew secs, icount, 3
  dur1:i = table:i(icount, 2)
  dur2:i = table:i(icount + 1, 2)
  secs = secs + (dur1 + dur2) / 2
  icount = icount + 1
  od
  // start with a gesture of the cymbals
  event_i "i", 2, 0, 0.1, 0
  ix:i = 0
  iy:i = 0
  beat:i = 1
  next:i = 0                                     // the next beat of the 4/4
  icount = 0
  while icount < 500 do
  ipitch:i = 7.7 + ix * 2.4
  beat = beat + int(abs(10 * iy))
  // the first note on or after a beat is louder
  amp:i = 8000
  if beat >= next then
  acc:i = table:i(int(beat / 8) % 4, 5)
  amp = amp + acc
  next = next + 8
  endif
  ion:i = tablei:i(beat, 3)
  off:i = tablei:i(beat + 20, 3)
  event_i "i", 10 + icount % 6, ion, off - ion, int(ipitch * 100 + 0.5) / 100, p4 * amp / 32768, 0.15
  // a low note calls the cymbals
  if ipitch < 5 then
  event_i "i", 2, ion, 0.1, beat + 1
  endif
  // the henon map
  xold:i = ix
  ix = iy + 1 - (1.4 * (xold * xold))
  iy = 0.3 * xold
  icount = icount + 1
  od
  // reinforce the last note
  off = tablei:i(beat + 40, 3)
  event_i "i", 7, ion, 5, ipitch + 1, p4 * 7000 / 32768, 0.5
  event_i "i", 6, ion, off - ion, ipitch - 1, p4 * 9000 / 32768, 10, 0.5
endin

instr 2                                          // seven cymbals, from the torus map
  iK:i = 1 + p4 / 10000                          // k grows through the piece
  // the torus map, once for the whole gesture
  gcym1 = gcym1 + iK * sin(gcym2)
  gcym1 = gcym1 - 6.283185307179586 * floor(gcym1 / 6.283185307179586)
  gcym2 = gcym2 + gcym1
  gcym2 = gcym2 - 6.283185307179586 * floor(gcym2 / 6.283185307179586)
  ipitch:i = gcym1 + 9                           // basic pitch of the gesture
  speed:i = 0.75 * gcym2 / 3.141592653589793     // its speed
  ipan:i = frac(speed * 100)                     // more digits of the speed
  istart:i = tablei:i(p4 > 0 ? p4 - 1 : 0, 3)
  time:i = p4 + 1
  icount:i = 0
  while icount < 7 do
  // the torus map, once for every note
  gcym1 = gcym1 + iK * sin(gcym2)
  gcym1 = gcym1 - 6.283185307179586 * floor(gcym1 / 6.283185307179586)
  gcym2 = gcym2 + gcym1
  gcym2 = gcym2 - 6.283185307179586 * floor(gcym2 / 6.283185307179586)
  next:i = speed + gcym1 / 3.141592653589793
  ion:i = tablei:i(time, 3)
  off:i = tablei:i(time + 10 + next, 3)
  event_i "i", 7, ion - istart, off - ion, ipitch + 0.1 * gcym2 / 3.141592653589793, 0.32, ipan
  time = time + next
  icount = icount + 1
  od
endin

instr 6                                          // shimmer
  i1:i = cpsoct(p4 - 2)
  k1:k = linseg:k(0, p3 / 2, p5, p3 / 2, 0)      // env
  k2:k = randi:k(2, 25)
  k3:k = oscil:k(0.03, 4 + k2, 1)                // rand trem
  a1:a = gbuzz(0.33 + k3, i1, p6, 1, 50, 4)
  k4:k = randi:k(1.2, 15)
  k5:k = oscil:k(0.03, 4 + k2, 1)                // rand trem
  a2:a = gbuzz(0.33 + k5, i1 + (i1 * 0.02), p6, 1, 50, 4)
  k6:k = randi:k(1.5, 20)
  k7:k = oscil:k(0.03, 4 + k2, 1)                // rand trem
  a3:a = gbuzz(0.33 + k7, i1 - (i1 * 0.021), p6, 1, 50, 4)
  a4:a = (a1 + a2 + a3) * k1
  left:a = a4 * p7
  right:a = a4 * (1 - p7)
  outch 1, left, 2, right
endin

instr 7                                          // finger cymbals
  // finger cymbals when high f, lower pitches interesting too
  i1:i = cpsoct(p4)
  k1:k = expseg:k(0.0001, 0.05, p5, p3 - 0.05, 0.0001) // env
  k2:k = linseg:k(1.69, 0.1, 1.75, p3 - 0.1, 1.69) // power to partials
  a1:a = foscil(k1, i1, 1, 2.01, k2, 1)
  left:a = a1 * p6
  right:a = a1 * (1 - p6)
  outch 1, left, 2, right
endin

instr 10, 11, 12, 13, 14, 15                     // simple marimba
  i1:i = cpsoct(p4)
  i2:i = log(i1) / 10.0 - p6
  k1:k = expseg:k(0.0001, 0.03, p5, p3 - 0.03, 0.001) // env
  k25:k = linseg:k(1, 0.03, 1, p3 - 0.03, 3)
  k1 = k25 * k1
  k10:k = linseg:k(2.25, 0.03, 3, p3 - 0.03, 2)  // power to partials
  a1:a = gbuzz(k1, i1, k10, 0, 35, 4)
  a2:a = reson(a1, 500, 50, 1)                   // filt
  a3:a = reson(a2, 1500, 100, 1)                 // filt
  a4:a = reson(a3, 2500, 150, 1)                 // filt
  a5:a = reson(a4, 3500, 150, 1)                 // filt
  a6:a = balance(a5, a1)
  left:a = a6 * i2
  right:a = a6 * (1 - i2)
  outch 1, left, 2, right
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  gain
i 1    0     .1   1.15
f0 202
</CsScore>
</CsoundSynthesizer>
