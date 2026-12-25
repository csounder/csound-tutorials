<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-akbari-138-drum-simple-modern.csd: Drums and an FM Lead
// David Akbari. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 16384, 21, 6, 1)  // Noise
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, .5, .333333, .25, .2, .166667, .142857, .125, .111111, .1, .090909, .083333, .076923)  // Saw

grvb@global:a init 0

instr 101
  level:i = 1
  drum:i = p6
  ipan:i = 0.5
  spc:i = p7
  rvbsend:i = 0
  // idelsend = .2
  if (drum == 1) kgoto kick
  if (drum == 2) kgoto snare
  if (drum == 3) kgoto hihat

kick:
  penv:k = linseg:k(60, 1, 40)
  ampenv:k = expseg:k(0.001, 0.01, p4, 1, 0.001)
  a1:a = foscil(ampenv, penv, 1, 4, p5, 1)
  kgoto contin

snare:
  ampenv = expseg:k(p4, 0.5, 0.001)
  // a1 pluck kampenv, 1, p5, 2, 3, .5
  a1 = oscil:a(ampenv, p5, 2)
  kgoto contin

hihat:
  ampenv = linseg:k(p4 + 5000, 0.2, 0)
  sig:a = oscil:a(ampenv, p5, 2)
  filt2:a = atone(sig, 8000)
  filt1:a = atone(filt2, 8000)
  a1 = filt2
  kgoto contin

contin:
  a1 = a1 * level + ipan
  a2:a = a1 * level - ipan
  outs (a1 * (ipan)) / 32768, (a2 * (1 - ipan)) / 32768
  grvb = grvb + a1 * rvbsend
  // gadelay = gadelay + a1 * idelsend
endin

instr 138  // sweeping fm with vibrato & discrete pan

  dur:i = p3

  amp:i = ampdb(p4)

  frq:i = cpspch(p5)

  ifc:i = p6

  ifm:i = p7

  atk:i = p8

  rel:i = p9

  ndx1:i = p10

  ndx2:i = p11

  ndxtim:i = p12

  lfodep:i = p13

  lfofrq:i = p14

  ipan:i = p15

  rvbsnd:i = p16

  ampenv:k = expseg:k(0.01, atk, amp, dur / 9, amp * 0.6, dur - (atk + rel + dur / 9), amp * 0.7, rel, 0.01)

  klfo:k = oscil:k(lfodep, lfofrq, 1)

  index:k = expon:k(ndx1, ndxtim, ndx2)

  sig:a = foscil(ampenv, frq + klfo, ifc, ifm, index, 1)

  outs (sig * ipan) / 32768, (sig * (1 - ipan)) / 32768

  grvb = grvb + (sig * rvbsnd)

endin

instr 199

  dur:i = p3

  rvbtim:i = p4

  hiatn:i = p5

  rvb:a = nreverb(grvb, rvbtim, hiatn)

  outs rvb / 32768, rvb / 32768

  grvb = 0

endin
</CsInstruments>
<CsScore>
t 0 96

// st dur rvbtim hfroll

i 199 0 30 1.3 .1

//  st dr  amp frq  fc fm atk rel ndx1  ndx2  ndxtim   lfodep lfofrq pan rvbsnd

i 138 0 2 80 5.09 1 2 .01 .2 20 4 .5 7 5 1 .1

// I 138 2 2 80 .  2 1 .  .  10  1  .8  .  6  0 .2

// I 138 5 1 80 .  1 2 .  .1 30  .  .01  9  4  1 .1

// i 138 + 1 79 . 2 1 . . < < < < < < <

// i 138 + 1 78 . 1 3 . . . . . . . . .

// i 138 + 1 77 . 3 1 . . . . . . . . .

b 0

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 + 1 72 5.09 1 6 . . . . . . . . .

b 6

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 + 1 72 5.09 1 6 . . . . . . . . .

b 12

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 +    1   72    5.09 1 6 . . . . . . . . .
i 101 0    .75 15000 0    1 0
i .   .75  .25 15000 .    . .
i .   2.5  .5  15000 .    . .
i .   3.5  .   .     .    . .
i 101 0    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 2    1   20000 1289 2 .
i 101 3.25 .   .     .    . .
b 13

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 +    1   72    5.09 1 6 . . . . . . . . .
i 101 1    .75 15000 0    1 1
i .   1.75 .25 15000 .    . .
i .   3.5  .5  15000 .    . .
i .   4.5  .   .     .    . .
i 101 1    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 3    1   20000 1289 2 .
i 101 4.25 .   .     .    . .

b 18

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 +    1   72    5.09 1 6 . . . . . . . . .
i 101 0    .75 15000 0    1 0
i .   .75  .25 15000 .    . .
i .   2.5  .5  15000 .    . .
i .   3.5  .   .     .    . .
i 101 0    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 2    1   20000 1289 2 .
i 101 3.25 .   .     .    . .

b 19
i 101 1    .75 15000 0    1 1
i .   1.75 .25 15000 .    . .
i .   3.5  .5  15000 .    . .
i .   4.5  .   .     .    . .
i 101 1    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 3    1   20000 1289 2 .
i 101 4.25 .   .     .    . .

b 23
i 101 0    .75 15000 0    1 0
i .   .75  .25 15000 .    . .
i .   2.5  .5  15000 .    . .
i .   3.5  .   .     .    . .
i 101 0    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 2    1   20000 1289 2 .
i 101 3.25 .   .     .    . .
b 24
i 101 1    .75 15000 0    1 1
i .   1.75 .25 15000 .    . .
i .   3.5  .5  15000 .    . .
i .   4.5  .   .     .    . .
i 101 1    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 3    1   20000 1289 2 .
i 101 4.25 .   .     .    . .

b 28
i 101 0    .75 15000 0    1 0
i .   .75  .25 15000 .    . .
i .   2.5  .5  15000 .    . .
i .   3.5  .   .     .    . .
i 101 0    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 2    1   20000 1289 2 .
i 101 3.25 .   .     .    . .
b 29
i 101 1    .75 15000 0    1 1
i .   1.75 .25 15000 .    . .
i .   3.5  .5  15000 .    . .
i .   4.5  .   .     .    . .
i 101 1    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 3    1   20000 1289 2 .
i 101 4.25 .   .     .    . .
</CsScore>
</CsoundSynthesizer>
