<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1904-modern.csd: Two Waveguide Drums
// Hans Mikelson. From The Csound Book, chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

stick1@global:a = init(0)
stick2@global:a = init(0)

// a square drum: anything that strikes it goes in, and the vibration comes out
opcode drum(strike:a, freq:i, tubeLength:i, loss:i, tubeLoss:i, dull:i):(a)
  node:a = init(0)
  tube:a = init(0)
  dc:a = init(0)
  before:a = init(0)

  // two sides and a diagonal meet at each corner, and all four corners move together
  wave:a = node + strike + tube
  side:a = delay(wave, 1 / freq - 22 / sr)
  diagonal:a = delay(wave, sqrt(2) / freq - 22 / sr)
  sum:a = -(2 * side + diagonal) / loss

  dc = sum - before + 0.99 * dc              // remove any offset
  before = sum
  node = dc
  tube = tone(delay(node, tubeLength / freq), dull) / tubeLoss
  xout(node)
endop

// one push and pull of the stick, softened
opcode stick(freq:i, soft:i):(a)
  push:a = linseg(0, 1 / freq / 8, -0.5, 1 / freq / 4, 0.5, 1 / freq / 8, 0, p3 - 1 / freq, 0)
  xout(tone(push, soft))
endop

instr 1904                                   // drumstick 1
  stick1 = stick(cpspch(p5), p6)
endin

instr 1905                                   // drum 1
  env:k = linseg(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  outall(drum(stick1, cpspch(p5), p7, p8, p9, 1000) * env * 1000)
endin

instr 1906                                   // drumstick 2
  stick2 = stick(cpspch(p5), p6)
endin

instr 1907                                   // drum 2
  env:k = linseg(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  outall(drum(stick2, cpspch(p5), p7, p8, p9, 1500) * env * 1000)
endin
</CsInstruments>
<CsScore>
t 0 600
// DRUM 1
//ins   strt  dur  amp     pch   soft  tube  loss  tubeloss
i 1905  0     128  0.0048  5.11  100   4     4.4   4.3

// ITS DRUMSTICK
//ins   strt  dur  unused  pch   soft
i 1904  0     4    200     7.05  100
i 1904  +     2    500     7.00  120
i 1904  .     6    1000    7.05  160
i 1904  .     2    1000    7.00  120
i 1904  .     2    500     6.09  100
i 1904  .     4    200     7.05  100
i 1904  .     2    500     7.00  120
i 1904  .     6    1000    7.05  160
i 1904  .     2    1000    7.00  120
i 1904  .     2    500     6.09  100
i 1904  .     4    200     7.05  100
i 1904  .     2    500     7.00  120
i 1904  .     6    1000    7.05  160
i 1904  .     2    1000    7.00  120
i 1904  .     2    500     6.09  100
i 1904  .     4    200     7.05  100
i 1904  .     2    500     7.00  120
i 1904  .     6    1000    7.05  160
i 1904  .     2    1000    7.00  120
i 1904  .     2    500     6.09  100
i 1904  .     4    200     7.05  100
i 1904  .     2    500     7.00  120
i 1904  .     6    1000    7.05  160
i 1904  .     2    1000    7.00  120
i 1904  .     2    500     6.09  100
i 1904  .     4    200     7.05  100
i 1904  .     2    500     7.00  120
i 1904  .     6    1000    7.05  160
i 1904  .     2    1000    7.00  120
i 1904  .     2    500     6.09  100
i 1904  .     4    200     7.05  100
i 1904  .     2    500     7.00  120
i 1904  .     6    1000    7.05  160
i 1904  .     2    1000    7.00  120
i 1904  .     2    500     6.09  100
i 1904  .     4    200     7.05  100
i 1904  .     2    500     7.00  120
i 1904  .     6    1000    7.05  160
i 1904  .     2    1000    7.00  120
i 1904  .     2    500     6.09  100

// DRUM 2
//ins   strt  dur  amp    pch   soft  tube  loss  tubeloss
i 1907  0     128  0.003  5.05  100   4     4.2   5

// ITS DRUMSTICK
//ins   strt  dur  unused  pch   soft
i 1906  2     8    400     5.09  300
i 1906  +     6    500     5.02  200
i 1906  .     8    400     5.09  300
i 1906  .     6    500     5.02  200
i 1906  34    8    400     5.09  300
i 1906  +     6    500     5.02  200
i 1906  .     8    400     5.09  300
i 1906  .     6    500     5.02  200
i 1906  66    8    400     5.09  300
i 1906  +     8    500     5.02  200
i 1906  .     8    400     5.09  300
i 1906  .     8    500     5.02  200
i 1906  96    8    400     5.09  300
i 1906  +     8    500     5.02  200
i 1906  .     8    400     5.09  300
i 1906  .     8    500     5.02  200
</CsScore>
</CsoundSynthesizer>
