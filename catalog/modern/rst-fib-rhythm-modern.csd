<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-rhythm-modern.csd: Fibonacci Rhythm Generator
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Fibonacci Rhythm Generator
// made for this library by Dr.B & Dr.C, December 2026
// The Fibonacci word: begin with a long note. In each generation, every long becomes long and short, and every short
// becomes long. L, LS, LSL, LSLLS, LSLLSLSL ... It never repeats, and yet it swings.
// Four drums play four generations of the same word: 1 and 2 steps, 2 and 3, 3 and 5, 5 and 8, and the slow gong 8 and 13.

seed 0
gLong@global:i = ftgen(0, 0, 8, -2, 2, 3, 5, 8, 13)
gShort@global:i = ftgen(0, 0, 8, -2, 1, 2, 3, 5, 8)

opcode Word(kn:k):k  // the letters of the Fibonacci word: 0 is long, 1 is short
  // 0 1 0 0 1 0 1 0 0 1 0 0 1 ...
  kw:k = 2 + int(kn * 1.6180339887) - int((kn + 1) * 1.6180339887)
  xout kw
endop

opcode Player(tick:k, step:k, lev:k, cps:k, gen:i, amp:i):void // one drum: it waits for its step, and then reads how long to wait again
  next:k init 0
  kn:k init 1
  if tick == 1 && step >= next then
  short:k = Word(kn)
  if lev > 0 then
  vel:k = (short == 1 ? 0.65 : 1)
  event "i", 11 + gen, 0, 0.5, lev * vel * amp, cps
  endif
  next = next + (short == 1 ? table(gen, gShort) : table(gen, gLong))
  kn = kn + 1
  endif
endop

instr 1
  cps:i = p4         // Pitch
  amp:i = p5         // Loudness
  ktempo:k init 7.5  // Steps in a second, 2 to 20
  hat:k init 0.6     // Hat, long 2 and short 1, 0 to 1
  wood:k init 0.7    // Wood, long 3 and short 2, 0 to 1
  drum:k init 0.9    // Drum, long 5 and short 3, 0 to 1
  snap:k init 0.6    // Snap, long 8 and short 5, 0 to 1
  gong:k init 0.5    // Gong, long 13 and short 8, 0 to 1
  step:k init -1
  tick:k = metro(ktempo)
  step = step + tick
  Player tick, step, hat, k(cps), 0, amp
  Player tick, step, wood, k(cps), 1, amp
  Player tick, step, drum, k(cps), 2, amp
  Player tick, step, snap, k(cps), 3, amp
  Player tick, step, gong, k(cps), 4, amp
endin

instr 11             // hat
  noi:a = rand:a(p4, 2)
  noi = buthp(noi, 7500)
  noi = noi * expon(1, 0.06, 0.001)
  outs noi * 0.25, noi * 0.4
endin

instr 12             // wood
  noi:a = rand:a(linseg(1, 0.002, 0, 1, 0), 2)
  a1:a = mode(noi, limit(p5 * 5, 60, 9000), 60)
  a2:a = mode(noi, limit(p5 * 8, 60, 12000), 50)
  outs (a1 + a2 * 0.6) * p4 * 0.02, (a1 * 0.6 + a2) * p4 * 0.02
endin

instr 13             // drum
  kfr:k = expseg:k(p5 * 1.618, 0.05, p5 * 0.5, 1, p5 * 0.45)
  sig:a = poscil:a(expseg(1, 0.45, 0.001, 1, 0.001), kfr)
  sig = tanh:a(sig * 2.5)
  outs sig * p4 * 0.5, sig * p4 * 0.5
endin

instr 14             // snap
  noi:a = rand:a(1, 2)
  snp:a = reson(noi, 1700, 900, 1)
  env:a = expseg:a(1, 0.012, 0.1, 0.008, 0.8, 0.16, 0.001, 1, 0.001)
  outs snp * env * p4 * 0.3, snp * env * p4 * 0.22
endin

instr 15             // gong: the partials are Fibonacci numbers too
  p3 = 5
  env:a = expon:a(1, p3, 0.001)
  a1:a = poscil:a(env, p5)
  a2:a = poscil:a(env * env, p5 * 1.625)
  a3:a = poscil:a(env * env, p5 * 2.6)
  a4:a = poscil:a(env * env * env, p5 * 4.25)
  outs (a1 + a3) * p4 * 0.2, (a2 + a4) * p4 * 0.2
endin
</CsInstruments>
<CsScore>
i 1 0 16 110 .9
e
</CsScore>
</CsoundSynthesizer>
