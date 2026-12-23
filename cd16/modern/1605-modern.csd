<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1605-modern.csd: A Reality Check on Neural Nets
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 8192, 10, 1)  // sine wave
Epochs2@global:i  = ftgen(11, 0, 16, 2, 0)  // epochs with 2 hidden cells
Epochs4@global:i  = ftgen(12, 0, 16, 2, 0)  // epochs with 4 hidden cells
Epochs8@global:i  = ftgen(13, 0, 16, 2, 0)  // epochs with 8 hidden cells
Epochs16@global:i = ftgen(14, 0, 16, 2, 0)  // epochs with 16 hidden cells

// The net. All its arrays have one dimension.
//   weights between input n and hidden cell h: W[n * hid + h]
//   weights between hidden cell h and output o: W[inp * hid + h * out + o]
W@global:k[] init 1000       // the weights
Step@global:k[] init 1000    // the present step of each weight
Grad@global:k[] init 1000    // dE/dw, the error gradient of each weight
Last@global:k[] init 1000    // the gradient of the last epoch
Act@global:k[] init 100      // the activations, hidden cells first
Dedo@global:k[] init 100     // dE/do, in the same order
In@global:k[] init 200       // the input patterns
Target@global:k[] init 200   // the target patterns

// new random weights
opcode newWeights(num:i, first:i):void
  c:k = 0
  range:k = 200
  while c < num do
    W[c] = rnd(range) / 100 - 1
    Step[c] = first
    Last[c] = 0
    c = c + 1
  od
endop

// the forward pass: from pattern pat to the outputs
opcode forward(pat:k, inp:i, hid:i, out:i):void
  h:k = 0
  while h < hid do
    net:k = 0
    n:k = 0
    while n < inp do
      net = net + W[n * hid + h] * In[pat * inp + n]
      n = n + 1
    od
    Act[h] = 1 / (1 + exp(-net))
    h = h + 1
  od
  o:k = 0
  while o < out do
    net = 0
    h = 0
    while h < hid do
      net = net + W[inp * hid + h * out + o] * Act[h]
      h = h + 1
    od
    Act[hid + o] = 1 / (1 + exp(-net))
    o = o + 1
  od
endop

// the backward pass: adds the gradient of pattern pat
opcode backward(pat:k, inp:i, hid:i, out:i):void
  base:i = inp * hid
  o:k = 0
  while o < out do
    act:k = Act[hid + o]
    dedo:k = -(Target[pat * out + o] - act)
    Dedo[hid + o] = dedo
    h:k = 0
    while h < hid do
      Grad[base + h * out + o] = Grad[base + h * out + o] + dedo * (act * (1 - act)) * Act[h]
      h = h + 1
    od
    o = o + 1
  od
  h = 0
  while h < hid do
    sum:k = 0
    o = 0
    while o < out do
      act = Act[hid + o]
      sum = sum + Dedo[hid + o] * (act * (1 - act)) * W[base + h * out + o]
      o = o + 1
    od
    act = Act[h]
    n:k = 0
    while n < inp do
      Grad[n * hid + h] = Grad[n * hid + h] + sum * (act * (1 - act)) * In[pat * inp + n]
      n = n + 1
    od
    h = h + 1
  od
endop

// RProp: only the sign of the gradient counts, and every weight has a step of its own
opcode rprop(num:i):void
  c:k = 0
  while c < num do
    grad:k = Grad[c]
    same:k = grad * Last[c]
    if same < 0 then                         // jumped over a minimum
      Step[c] = max:k(Step[c] * 0.5, 0.00001)
      Last[c] = 0
    else
      if same > 0 then                       // still on the way down
        Step[c] = min:k(Step[c] * 1.2, 10)
      endif
      W[c] = W[c] - signum:k(grad) * Step[c]
      Last[c] = grad
    endif
    c = c + 1
  od
endop

// trains the net and returns the number of epochs
opcode train(num:i, inp:i, hid:i, out:i, error:i, maxit:i):k
  all:i = inp * hid + hid * out
  iter:k = 0
  miss:k = 1
  while miss > 0 && iter < maxit do
    c:k = 0
    while c < all do
      Grad[c] = 0
      c = c + 1
    od
    miss = 0
    pat:k = 0
    while pat < num do
      forward(pat, inp, hid, out)
      o:k = 0
      while o < out do
        miss = miss + (abs(Act[hid + o] - Target[pat * out + o]) < error ? 0 : 1)
        o = o + 1
      od
      backward(pat, inp, hid, out)
      pat = pat + 1
    od
    if miss > 0 then
      rprop(all)
      iter = iter + 1
    endif
  od
  xout iter
endop

instr 1                          // trains the same kind of net again and again
  num:i = 5                      // number of patterns
  steps:i = 4                    // number of steps for each value
  hid:i = p4                     // size of the hidden layer
  tries:i = p5                   // number of attempts
  tab:i = p6                     // table for the numbers of epochs
  error:i = 0.99 / steps / 2     // slightly smaller than half the step size
  if timeinstk() == 1 then
    total:k = 0
    try:k = 0
    while try < tries do
      range:k = steps
      pat:k = 0                  // the patterns: random values
      while pat < num do
        In[pat] = int(rnd(range)) / steps
        Target[pat] = In[pat]
        pat = pat + 1
      od
      newWeights(2 * hid, 0.1)
      iter:k = train(num, 1, hid, 1, error, 300)
      tablew iter, try, tab
      total = total + iter
      try = try + 1
    od
    printks "%d hidden cells: %f epochs\n", 0, hid, total / tries
  endif
endin

instr 2                          // one note for each attempt
  n:i = 0
  while n < 16 do
    iter:i = table:i(n, p4)
    schedule 3, n * p5, p5 * 1.5, 2200 / (1 + iter * 0.04), 0.1 + 0.8 * n / 16
    n = n + 1
  od
endin

instr 3                          // the more epochs, the lower the note
  env:k = expseg:k(0.25, p3, 0.001)
  sig:a = oscili:a(env, p4, Sine)
  outch 1, sig * (1 - p5), 2, sig * p5
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  hidden  tries  table
i 1    0     .1   2       16     11
i 1    .1    .1   4       16     12
i 1    .2    .1   8       16     13
i 1    .3    .1   16      16     14
//ins  strt  dur  table  time
i 2    .5    .1   11     .15
i 2    3.5   .1   12     .15
i 2    6.5   .1   13     .15
i 2    9.5   .1   14     .15
e 12.2
</CsScore>
</CsoundSynthesizer>
