<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 607-modern.csd: CS12CHRD: Fibonacci Chords
// Archer Endrich. From The Csound Book, CD-ROM chapter 6. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Wave@global:i = ftgen(1, 0, 8192, 10, 1, .7, 0, .9, 0, .8, 0, .6)  // the odd partials, and the second

instr 1
  env:k = linen:k(p4, p6, p3, p7)
  outall oscili:a(env, p5, 1)
endin

instr 100                                 // CS12CHRD: a chord made with a Fibonacci series
  first:i, second:i, root:i, interval:i, num:i = p4, p5, p6, p7, p8
  fib:i[] init num
  fib[0] = first
  fib[1] = second
  i:i = 2
  while i < num do
    fib[i] = fib[i - 1] + fib[i - 2]      // every term is the sum of the two before it
    i += 1
  od
  scale:i = root*(interval - 1)/fib[num - 1]  // the last term reaches the interval
  i = 0
  while i < num do
    freq:i = i == 0 ? root : root + fib[i]*scale
    schedule(1, 0, 3, 0.9/num, freq, 0.5, 0.5)
    i += 1
  od
endin
</CsInstruments>
<CsScore>
// the "command line" of the program
//ins  strt  dur  first  second  root  interval  terms
i 100  0     0    1      2       220   1.498     4
i 100  3.5   0    1      2       220   1.498     8
i 100  7     0    1      1.2     220   1.498     16
i 100  10.5  0    1      1.2     110   4         12
i 100  14    0    1      1.05    110   8         24

e 17.5  // time for the last notes
</CsScore>
</CsoundSynthesizer>
