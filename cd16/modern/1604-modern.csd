<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1604-modern.csd: A Tight Encoder with RProp
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 8192, 10, 1)  // sine wave
Scale@global:i = ftgen(2, 0, -10, -2, 8.00, 8.02, 8.04, 8.05, 8.07, 8.09, 8.11, 9.00, 9.02, 9.04)  // a scale, one pitch for each output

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

Cells@global:i = ftgen(3, 0, 256, 2, 0)   // the activations of all cells for all patterns
Hidden@global:i init 5

instr 1                          // trains the net in its first control period
  num:i = 10                     // number of patterns, inputs and outputs
  hid:i = p4                     // size of the hidden layer
  error:i = p5                   // maximum allowed error
  Hidden = hid
  if timeinstk() == 1 then
    pat:k = 0                    // the patterns: a single 1 among zeros
    while pat < num do
      n:k = 0
      while n < num do
        In[pat * num + n] = (n == pat ? 1 : 0)
        Target[pat * num + n] = (n == pat ? 1 : 0)
        n = n + 1
      od
      pat = pat + 1
    od
    newWeights(2 * num * hid, 0.1)
    iter:k = train(num, num, hid, num, error, 300)
    printks "epochs: %d\n", 0, iter
    pat = 0                      // every pattern goes through the net
    while pat < num do
      forward(pat, num, hid, num)
      n = 0
      while n < hid + num do
        tablew Act[n], pat * (hid + num) + n, Cells
        n = n + 1
      od
      pat = pat + 1
    od
  endif
endin

instr 2                          // plays the cells for one pattern
  first:i = p4 * (Hidden + 10)
  h:i = 0
  while h < Hidden do            // every hidden cell plays a note
    schedule 3, 0, p3 * 0.45, 0.1 * table:i(first + h, Cells), 110 * (h + 2), 0.2
    h = h + 1
  od
  o:i = 0
  while o < 10 do                // and then every output plays a note
    schedule 3, p3 * 0.45, p3 * 0.5, 0.25 * table:i(first + Hidden + o, Cells), cpspch:i(table:i(o, Scale)), 0.8
    o = o + 1
  od
endin

instr 3                          // one note
  sig:a = oscili:a(p4, p5, Sine) * linseg:k(0, 0.005, 1, p3 - 0.055, 0.3, 0.05, 0)
  outch 1, sig * (1 - p6), 2, sig * p6
endin
</CsInstruments>
<CsScore>
// THE ERROR OF THE ORIGINAL: EVERY OUTPUT IS ONLY JUST ON THE RIGHT SIDE
//ins  strt  dur  hidden  error
i 1    0     .1   5       0.49
//ins  strt  dur  pattern
i 2    0.2   .45  0
i 2    0.65  .45  1
i 2    1.1   .45  2
i 2    1.55  .45  3
i 2    2     .45  4
i 2    2.45  .45  5
i 2    2.9   .45  6
i 2    3.35  .45  7
i 2    3.8   .45  8
i 2    4.25  .45  9

// WITH A SMALL ERROR
//ins  strt  dur  hidden  error
i 1    5.5   .1   5       0.05
//ins  strt  dur  pattern
i 2    5.7   .45  0
i 2    6.15  .45  1
i 2    6.6   .45  2
i 2    7.05  .45  3
i 2    7.5   .45  4
i 2    7.95  .45  5
i 2    8.4   .45  6
i 2    8.85  .45  7
i 2    9.3   .45  8
i 2    9.75  .45  9
</CsScore>
</CsoundSynthesizer>
