<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1602-modern.csd: A Bidirectional Associative Memory
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// The three training sounds and the two responses
One@global:i = ftgen(11, 0, 0, -1, "one.wav", 0, 0, 0)
Two@global:i = ftgen(12, 0, 0, -1, "two.wav", 0, 0, 0)
Three@global:i = ftgen(13, 0, 0, -1, "three.wav", 0, 0, 0)
Resp1@global:i = ftgen(21, 0, 8192, 2, 0)
Resp2@global:i = ftgen(22, 0, 8192, 2, 0)

// a number from -32768 to 32767 as an array of 16 bits, and back
opcode bits(num:k):k[]
  Bit:k[] init 16
  num = num + 32768
  n:k = 0
  while n < 16 do
    Bit[n] = num % 2
    num = int(num / 2)
    n = n + 1
  od
  xout Bit
endop

opcode number(Bit:k[]):k
  sum:k = 0
  n:k = 0
  while n < 16 do
    sum = sum + Bit[n] * 2 ^ n
    n = n + 1
  od
  xout sum - 32768
endop

instr 1                          // the net learns and answers in every control period
  step:i = p4                    // it takes one sample out of step
  noise:i = p5                   // noise in the stimulus
  resp:i = p6                    // table for the response
  W:k[][] init 16, 16
  X:k[] init 16
  Y:k[] init 16
  Snd:k[] init 3
  cnt:k init 0
  W = 0
  Snd[0] = int(table:k(cnt * step, One) * 32768)
  Snd[1] = int(table:k(cnt * step, Two) * 32768)
  Snd[2] = int(table:k(cnt * step, Three) * 32768)

  // Hebbian learning: add 1 where input and output are alike, subtract 1 where they differ
  pat:k = 0
  while pat < 3 do
    X = bits(Snd[pat])
    i1:k = 0
    while i1 < 16 do
      j1:k = 0
      while j1 < 16 do
        W[i1][j1] = W[i1][j1] + (X[i1] * 2 - 1) * (X[j1] * 2 - 1)
        j1 = j1 + 1
      od
      i1 = i1 + 1
    od
    pat = pat + 1
  od

  // the stimulus goes back and forth through the net until nothing changes
  X = bits(int(Snd[0] * (1 - noise) + rand:k(noise * 32768)))
  Y = 0
  change:k = 1
  while change > 0 do
    change = 0
    j1 = 0
    while j1 < 16 do
      act:k = 0
      i1 = 0
      while i1 < 16 do
        act = act + W[i1][j1] * X[i1]
        i1 = i1 + 1
      od
      if act != 0 then
        act = (act > 0 ? 1 : 0)
        change = change + abs(act - Y[j1])
        Y[j1] = act
      endif
      j1 = j1 + 1
    od
    i1 = 0
    while i1 < 16 do
      act = 0
      j1 = 0
      while j1 < 16 do
        act = act + W[i1][j1] * Y[j1]
        j1 = j1 + 1
      od
      if act != 0 then
        act = (act > 0 ? 1 : 0)
        change = change + abs(act - X[i1])
        X[i1] = act
      endif
      i1 = i1 + 1
    od
  od
  tablew number(Y) / 32768, cnt, resp
  cnt = cnt + 1
endin

instr 2                          // plays the response
  ndx:a = line:a(0, p3, p5)
  sig:a = tablei:a(ndx, p4)
  outall sig * p6
endin

instr 3                          // plays a sound
  sig:a = oscili:a(p5, sr / ftlen(p4), p4)
  outall sig
endin
</CsInstruments>
<CsScore>
// THE STIMULUS IS THE FIRST SOUND
//ins  strt  dur     step  noise  resp
i 1    0     1.7415  10    0      21

// THE STIMULUS IS THE FIRST SOUND WITH NOISE
//ins  strt  dur     step  noise  resp
i 1    1.8   1.7415  10    .1     22

// MEANWHILE, THE THREE SOUNDS THAT IT LEARNS
//ins  strt  dur  table  amp
i 3    0     .54  11     .7
i 3    1.1   .54  12     .7
i 3    2.2   .54  13     .7
//ins  strt  dur  table  num   amp
i 2    3.8   .54  21     2400  .7
i 2    4.8   .54  22     2400  .7
</CsScore>
</CsoundSynthesizer>
