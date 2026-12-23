<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1607-modern.csd: The Morpher
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Average@global:i = ftgen(2, 0, 128, 2, 0)  // moving average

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

Drum@global:i = ftgen(11, 0, 0, -1, "drum.wav", 0, 0, 0)
Hat@global:i = ftgen(12, 0, 0, -1, "hat.wav", 0, 0, 0)
Noise@global:i = ftgen(13, 0, 0, -1, "noise.wav", 0, 0, 0)
Resp@global:i = ftgen(21, 0, 8192, 2, 0)

instr 1                          // trains a new net in every control period
  step:i = p4                    // it takes one sample out of step
  error:i = 0.99 / p5 / 2        // p5 = number of steps for each value
  hid:i = p6                     // size of the hidden layer
  size:i = p7                    // size of the moving average
  Avg:k[] init 128
  cnt:k init 0
  s1:k = table:k(cnt * step, Drum)
  s2:k = table:k(cnt * step, Hat)
  stim:k = table:k(cnt * step, Noise)
  top:k = max:k(s1, s2, stim)    // the range of the patterns and the stimulus
  low:k = min:k(s1, s2, stim)
  if top == low then
    low = -1
    top = 1
  endif
  In[0] = (s1 - low) / (top - low)
  In[1] = (s2 - low) / (top - low)
  In[2] = (stim - low) / (top - low)
  Target[0] = In[0]
  Target[1] = In[1]
  newWeights(2 * hid, 0.1)
  iter:k = train(2, 1, hid, 1, error, 100)
  forward(2, 1, hid, 1)          // the response to the stimulus
  Avg[cnt % size] = Act[hid]
  sum:k = 0
  n:k = 0
  while n < size do
    sum = sum + Avg[n]
    n = n + 1
  od
  mean:k = sum / min:k(cnt + 1, size)
  tablew mean * (top - low) + low, cnt, Resp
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
//ins  strt  dur     step  steps  hidden  average
i 1    0     5.0794  10    4      4       128

// MEANWHILE, THE TWO SOUNDS THAT IT LEARNS, AND THE STIMULUS
//ins  strt  dur    table  amp
i 3    0     1.587  11     .6
i 3    1.7   1.587  12     .6
i 3    3.4   1.587  13     .25

// THE RESPONSE
//ins  strt  dur    table  num   amp
i 2    5.3   1.587  21     7000  .9
</CsScore>
</CsoundSynthesizer>
