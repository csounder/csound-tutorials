<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1603-modern.csd: Learning the Exclusive-Or
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

Out@global:i[] init 4            // one table for the output of each pattern
Out[0] = ftgen(11, 0, 1024, 2, 0)
Out[1] = ftgen(12, 0, 1024, 2, 0)
Out[2] = ftgen(13, 0, 1024, 2, 0)
Out[3] = ftgen(14, 0, 1024, 2, 0)
Last@global:i init 0

// the logistic function
opcode logistic(net:i):i
  xout 1 / (1 + exp(-net))
endop

instr 1                          // learns the four patterns of the exclusive-or
  eta:i = p4                     // training coefficient
  range:i = p5                   // how far the output may be from the target
  maxit:i = 20000                // give up after this number of epochs
  every:i = 20                   // keep the output every 20 epochs
  w1:i[] init 4                  // weights of the hidden layer: 11, 12, 21, 22
  w2:i[] init 2                  // weights of the output layer: 11, 21
  n:i = 0
  while n < 4 do
    w1[n] = (rnd:i(99) + 1) / 100
    n = n + 1
  od
  w2[0] = (rnd:i(99) + 1) / 100
  w2[1] = (rnd:i(99) + 1) / 100

  iter:i = 0
  hit:i = 0
  while hit < 4 && iter < maxit do
    hit = 0
    pat:i = 0
    while pat < 4 do
      in1:i = int(pat / 2)
      in2:i = pat % 2
      target:i = (in1 == in2 ? 0 : 1)
      // forward
      a1:i = logistic(in1 * w1[0] + in2 * w1[2])
      a2:i = logistic(in1 * w1[1] + in2 * w1[3])
      out:i = logistic(a1 * w2[0] + a2 * w2[1])
      if iter % every == 0 then
        tablew out, iter / every, Out[pat]
      endif
      hit = hit + (abs(out - target) < range ? 1 : 0)
      if pat < 3 || hit < 4 then
        // backward: find the deltas and correct the weights
        d2:i = (target - out) * (out * (1 - out))
        d11:i = d2 * w2[0] * (a1 * (1 - a1))
        d12:i = d2 * w2[1] * (a2 * (1 - a2))
        w1[0] = w1[0] + eta * d11 * in1
        w1[1] = w1[1] + eta * d12 * in1
        w1[2] = w1[2] + eta * d11 * in2
        w1[3] = w1[3] + eta * d12 * in2
        w2[0] = w2[0] + eta * d2 * a1
        w2[1] = w2[1] + eta * d2 * a2
      endif
      pat = pat + 1
    od
    if hit < 4 then
      iter = iter + 1
    endif
  od
  Last = iter / every
  print iter
  print w1[0], w1[1], w1[2], w1[3], w2[0], w2[1]
endin

instr 2                          // the output for one pattern, as a tone that glides
  ndx:k = limit:k(line:k(0, p3 - 1, int(Last)), 0, int(Last))
  out:k = tablei:k(ndx, Out[p4])
  env:k = linen:k(p5, 0.05, p3, 0.5)
  sig:a = foscili:a(env, 220 * 2 ^ out, 1, 1, 1 + out, Sine)
  outch 1, sig * (1 - p6), 2, sig * p6
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  eta  range
i 1    0     .1   .25  .2

// PATTERNS 0 0, 0 1, 1 0 AND 1 1. THE TARGETS ARE 0, 1, 1 AND 0
//ins  strt  dur  pattern  amp  pan
i 2    .2    9    0        .12  .2
i 2    .2    9    1        .12  .4
i 2    .2    9    2        .12  .6
i 2    .2    9    3        .12  .8
</CsScore>
</CsoundSynthesizer>
