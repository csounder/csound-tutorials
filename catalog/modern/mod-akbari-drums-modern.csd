<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-akbari-drums-modern.csd: The Minute Long Note
// David Akbari. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 16384, 10, 1, .5, .333333, .25, .2, .166667, .142857, .125, .111111, .1, .090909, .083333, .076923)  // Saw
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, .333333, 0, .2, 0, .142857, 0, .111111, 0, .090909, 0, .076923)  // Square
Tab4@global:i = ftgen(4, 0, 16384, 11, 1)  // Cosine
Tab5@global:i = ftgen(5, 0, 16384, 21, 6, 1)  // Noise
Tab6@global:i = ftgen(6, 0, 8, -2, 4.02, 5.11, 5.02, 5.04, 5.04, 5.11, 6.04, 5.04)
Tab7@global:i = ftgen(7, 0, 16384, 20, 2, 1)
Tab8@global:i = ftgen(8, 0, 16384, 10, 1, .5, .333333, .25, .2)
Tab9@global:i = ftgen(9, 0, 16384, 10, 1, 0, 0.25, 0.0625, 0, 0.125, 0, 0.03125)  // gnarly bass
Tab10@global:i = ftgen(10, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // pulse

grvb@global:a init 0
gcmb@global:a init 0

instr 1                         // snare drum

  // init

  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = p5
  atk:i = p6
  rvbsnd:i = p7
  cmbsnd:i = p8

  // synth

  ampenv:k = expseg:k(atk, 0.5, 0.001)
  klfo:k = oscil:k(0.5, 0.25, 1)

  snare:a = oscil:a(ampenv, frq, 5)

  grvb = grvb + (snare * rvbsnd)
  gcmb = gcmb + (snare * cmbsnd)
  klfo = klfo + 0.5

  outs (snare * klfo) / 32768, (snare * (1 - klfo)) / 32768

endin

instr 2                         // kick drum

  // init

  dur:i = p3
  ndx:i = p4
  vel:i = p5
  rvbsnd:i = p6
  cmbsnd:i = p7

  // synth

  penv:k = expon:k(60, 1, 40)
  ampenv:k = expseg:k(0.001, 0.01, vel, 1, 0.001)

  kick:a = foscil(ampenv, penv, 1, 4, ndx, 1)
  lpf:a = butterlp(kick, 80)

  grvb = grvb + (kick * rvbsnd)
  gcmb = gcmb + (kick * rvbsnd)

  outs lpf / 32768, lpf / 32768

endin

instr 3                         // hi hat

  // init

  dur:i = p3
  amp:i = p4
  frq:i = p5
  drum:i = p6
  rvbsnd:i = p7
  cmbsnd:i = p8
  ipan:i = 0.5
  lforate:i = p9
  iseed:i = p10
  if (drum == 1) kgoto closed
  if (drum == 2) kgoto open

  // synth

closed:
  ampenv:k = expseg:k(p4 + 5000, 0.2, 0.01)
  kgoto contin

open:
  ampenv = linseg:k(p4 + 5000, 0.2, 0.01)
  kgoto contin

contin:
  amplfo:k = oscil:k(0.5, lforate, 1)
  kpan:k = oscil:k(0.5, dur / 4, 1)
  amplfo = amplfo + 0.5

  hhat:a = oscil:a(((ampenv + ampdb(amplfo)) / 2), frq, 5)

  filt2:a = atone(hhat, 8000)
  filt1:a = atone(filt2, 8000)
  kpan = kpan + 0.5

  outs (filt1 + kpan) / 32768, (filt1 + (1 - kpan)) / 32768

  grvb = grvb + (filt1 * rvbsnd)
  gcmb = gcmb + (filt1 * cmbsnd)

endin

instr 4                         // pluck bass

  // init

  dur:i = p3
  iamp:i = p4
  ifrq:i = cpspch(p5)
  rvbsnd:i = p6
  cmbsnd:i = p7
  lforate:i = p8
  iseed:i = p9
  meth:i = p10
  if (meth == 0) kgoto lfo
  if (meth == 1) kgoto random

  // synth

lfo:
  indx:k = phasor:k(lforate)
  kfrq:k = table:k(indx * 7, 6)
  kgoto contin

random:
  indx = randh:k(int(7), lforate, iseed)
  kfrq = table:k(abs(indx), 6)
  kgoto contin

contin:
  klfo:k = oscil:k(0.5, dur, 1)
  ndx2:k = randh:k(int(7), lforate, iseed)
  kamp:k = table:k(abs(ndx2), 6)
  ampenv:k = linen:k(kamp, 0.1, dur, 0.01)
  knh:k = line:k(1, 2, 12)

  bass:a = foscil(iamp, ifrq, 1, 1, 1, 9)

  lpf:a = butterlp(bass, 800)

  grvb = grvb + (bass * rvbsnd)
  gcmb = gcmb + (bass * cmbsnd)

  klfo = klfo + 0.5
  env:k = expon:k(0.1, 1 / dur, 0.6)

  outs ((lpf * klfo) * env) / 32768, ((lpf * (1 - klfo)) * env) / 32768

endin

instr 5                         // chords

  // init

  dur:i = p3
  amp:i = p4
  frq:i = cpspch(p5)
  ipan:i = 0.5
  lforate:i = p6
  rvbsnd:i = p7
  cmbsnd:i = p8

  // synth

  kpan:k = oscil:k(0.5, lforate, 1)
  vib:k = oscil:k(0.2, lforate, 1)
  env:k = linen:k(amp, dur / 4, dur / 2, 0.75)

  chord:a = oscil:a(env, frq, 8)
  chord2:a = oscil:a(env, frq + cpspch(vib), 8)
  chord3:a = oscil:a(env, frq + cpspch(-1 * vib), 8)

  mix:a = chord + chord2 + chord3

  filt:a = butterlp(mix, 1200)
  filt2:a = butterhp(filt, 250)

  kpan = kpan + 0.5

  grvb = grvb + (filt2 * rvbsnd)
  gcmb = gcmb + (filt2 * cmbsnd)

  outs (filt2 * kpan) / 32768, (filt2 * (1 - kpan)) / 32768

endin

instr 6                         // wind storm

  // init
  // synth

endin

instr 10                        // fm bass

  // init

  dur:i = p3
  amp:i = p4
  note:i = cpspch(p5)
  rvbsnd:i = p6
  att:i = p7
  rel:i = p8
  ipan:i = p9

  // synth

  k1:k = line:k(2500, dur * 0.8, 1500)
  k3:k = line:k(6000, dur * 0.5, 500) // res sweep
  k2:k = linen:k(k3, 0.08, dur * 0.5, 0.5)

  a1:a = oscil:a(amp * 0.2, note * 0.998 - 0.12, 10)
  a2:a = oscil:a(amp * 0.2, note * 1.002 - 0.12, 1)
  a3:a = oscil:a(amp * 0.2, note * 1.002 - 0.12, 10)
  a4:a = oscil:a(amp * 0.5, note - 0.24, 1)
  a5:a = oscil:a(amp, note - cpspch(2), 1)

  mix:a = a1 + a2 + a3 + a4 + a5

  a6:a = butterlp(mix, k2, 20)  // input, freq, Q
  a8:a = butterlp((a6), k2, 20)
  a9:a = butterhp(a8, 65)
  a10:a = butterhp(a9, 65)
  a11:a = butterlp(a10, 800)

  env:a = linen:a(a11, att, dur, rel)

  outs (env * ipan) / 32768, (env * (1 - ipan)) / 32768

  grvb = grvb + (env) * rvbsnd

endin

instr 198                       // reverb bus

  // init

  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  ipan:i = 0.5

  // synth

  rvb:a = nreverb(grvb, rvbtim, hiatn)

  outs (rvb * ipan) / 32768, (rvb * (1 - ipan)) / 32768

  grvb = 0

endin

instr 199                       // comb filter bus

  // init

  dur:i = p3
  time:i = p4
  loop:i = p5
  typ:i = p6
  ims:i = 8
  if (typ == 0) kgoto up
  if (typ == 0.5) kgoto down
  if (typ == 1) kgoto lin
  if (typ == 2) kgoto ham

  // synth

up:
  env:k = expon:k(0.01, dur, 1)
  kgoto contin

down:
  env = expon:k(1, dur, 0.01)
  kgoto contin

lin:
  env = linen:k(1, 0.01, dur, 0.01)
  kgoto contin

ham:
  env = oscil:k(1, dur, 4)
  kgoto contin

contin:
  delfo:a = oscil:a(0.5, 0.75, 1)
  acomb:a = comb(gcmb, time, loop, 0)
  dely:a = vdelay(acomb, delfo + 0.5, ims)

  mix:a = acomb + dely

  outs (mix * env) / 32768, (mix * (-1 * env)) / 32768

  gcmb = 0

endin
</CsInstruments>
<CsScore>
// BASSIN 4
// PROG1 1.5 E7sus
// PROG2 1.5 A7sus
// PROG3 2 C7sus
// PROG4 2 D7sus
// PROG5 2 B7sus
// REALSNARE 8
// BACKBEAT 8
// KICKIT 4
// KICKIN 4
// HAT8S 4
// HAT16S 4

t 0 93

b 0
i 10 0   .5 9500 6.04 .01 .02 .01 .5
i 10 +   1  .    7.02 .   .   .   .
i 10 +   .5 .    7.01 .   .   .   .
i 10 3.5 .5 .    6.09 .   .   .   .
i 10 4.5 .5 .    6.11 .   .   .   .
s

t 0 96
b 0
i 198 0    32  3.75  0
i 10  0    .5  9500  6.04  .01   .02 .01 .5
i 10  +    1   .     7.02  .     .   .   .
i 10  +    .5  .     7.01  .     .   .   .
i 10  3.5  .5  .     6.09  .     .   .   .
i 10  4.5  .5  .     6.11  .     .   .   .
i 2   0    .5  1     15000 0     0
i .   .5   .25 .     .     .     .
i .   .75  .   .     .     .     .
i .   1.5  .5  .     .     .     .
i .   2.5  .   .     .     .     .
i .   3    .25 .     .     .     .
i .   3.25 .5  .     .     .     .
i .   3.75 .25 .     .     .     .
i 4   0    .75 10000 4.11  0     0   2   .1  0
i .   .75  .25 .     5.02  .     .   .   <   .
i .   2.5  .25 7500  .     .     .   .   .   .
i .   2.75 .   10000 5.04  .     .   .   .   .
i .   3    .25 .     4.04  .     .   .   .   .
i .   3.25 .5  .     4.11  .     .   .   .   .
i .   3.75 .25 .     5.04  .     .   .   .9  .
i 3   0    .5  20000 1289  1     0   0   .25 0
i .   +    .   .     .     .     .   .   .   .
i .   .    .   .     .     2     .   .   .   .
i .   .    .   .     .     1     .   .   .   .
i .   .    .   .     .     .     .   .   .   .
i .   .    .   .     .     .     .   .   .   .
i .   .    .   .     .     2     .   .   .   .
i .   .    .   .     .     1     .   .   .   .
i 1   1.5  1   78    1289  15000 0   0
i 1   4    .   .     .     ~     .   .
i 1   6    .   .     .     .     .   .
i 1   8    .   .     .     16000 .   .
b 4
i 2 0    .75 1     15000 0     0
i . .75  .25 .     .     .     .
i . 2.5  .5  .     .     .     .
i . 3    .25 .     .     .     .
i . 3.25 .5  .     .     .     .
i . 3.75 .25 .     .     .     .
i 4 0    .75 10000 4.11  0     0 2 .1  0
i . .75  .25 .     5.02  .     . . <   .
i . 2.5  .25 7500  .     .     . . .   .
i . 2.75 .   10000 5.04  .     . . .   .
i . 3    .25 .     4.04  .     . . .   .
i . 3.25 .5  .     4.11  .     . . .   .
i . 3.75 .25 .     5.04  .     . . .9  .
i 3 0    .5  20000 1289  1     0 0 .25 0
i . +    .   .     .     .     . . .   .
i . .    .   .     .     2     . . .   .
i . .    .   .     .     1     . . .   .
i . .    .   .     .     .     . . .   .
i . .    .   .     .     .     . . .   .
i . .    .   .     .     2     . . .   .
i . .    .   .     .     1     . . .   .
i 1 2    1   78    1289  15000 0 0
i 1 3.5  .   .     .     ~     . .
i 1 6    .   .     .     .     . .
i 1 8    .   .     .     16000 . .
b 8
i 10 0    .5  9500  6.04  .01   .02 .01 .5
i 10 +    1   .     7.02  .     .   .   .
i 10 +    .5  .     7.01  .     .   .   .
i 10 3.5  .5  .     6.09  .     .   .   .
i 10 4.5  .5  .     6.11  .     .   .   .
i 5  0    1.5 1000  8.04  .5    .7  0
i .  .    .   .     8.09  .     .   .
i .  .    .   .     9.01  .     .   .
i .  .    .   .     9.02  .     .   .
i .  .    .   .     9.06  .     .   .
i 4  0    .75 10000 4.11  0     0   2   .1  0
i .  .75  .25 .     5.02  .     .   .   <   .
i .  2.5  .25 7500  .     .     .   .   .   .
i .  2.75 .   10000 5.04  .     .   .   .   .
i .  3    .25 .     4.04  .     .   .   .   .
i .  3.25 .5  .     4.11  .     .   .   .   .
i .  3.75 .25 .     5.04  .     .   .   .9  .
i 2  0    .5  1     15000 0     0
i .  .5   .25 .     .     .     .
i .  .75  .   .     .     .     .
i .  1.5  .5  .     .     .     .
i .  2.5  .   .     .     .     .
i .  3    .25 .     .     .     .
i .  3.25 .5  .     .     .     .
i .  3.75 .25 .     .     .     .
i 3  0    .5  20000 1289  1     0   0   .25 0
i .  +    .   .     .     .     .   .   .   .
i .  .    .   .     .     2     .   .   .   .
i .  .    .   .     .     1     .   .   .   .
i .  .    .   .     .     .     .   .   .   .
i .  .    .   .     .     .     .   .   .   .
i .  .    .   .     .     2     .   .   .   .
i .  .    .   .     .     1     .   .   .   .
i 1  2    1   78    1289  15000 0   0
i 1  3.5  .   .     .     ~     .   .
i 1  6    .   .     .     .     .   .
i 1  8    .   .     .     16000 .   .
b 12
i 3 0 .25 20000 1289 1 0 0 .25 0
i . + .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
b 13
i 3 0 .25 20000 1289 1 0 0 .25 0
i . + .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
b 16
i 10 0    .5  9500  6     .01   .02 .01 .5
i 10 +    1   .     6.10  .     .   .   .
i 10 +    .5  .     6.9   .     .   .   .
i 10 3.5  .5  .     6.05  .     .   .   .
i 10 4.5  .5  .     6.07  .     .   .   .
i 4  0    .75 10000 4.11  0     0   2   .1  0
i .  .75  .25 .     5.02  .     .   .   <   .
i .  2.5  .25 7500  .     .     .   .   .   .
i .  2.75 .   10000 5.04  .     .   .   .   .
i .  3    .25 .     4.04  .     .   .   .   .
i .  3.25 .5  .     4.11  .     .   .   .   .
i .  3.75 .25 .     5.04  .     .   .   .9  .
i 2  0    .75 1     15000 0     0
i .  .75  .25 .     .     .     .
i .  2.5  .5  .     .     .     .
i .  3    .25 .     .     .     .
i .  3.25 .5  .     .     .     .
i .  3.75 .25 .     .     .     .
i 1  1.5  1   78    1289  15000 0   0
i 1  4    .   .     .     ~     .   .
i 1  6    .   .     .     .     .   .
i 1  8    .   .     .     16000 .   .
i 3  0    .5  20000 1289  1     0   0   .25 0
i .  +    .   .     .     .     .   .   .   .
i .  .    .   .     .     2     .   .   .   .
i .  .    .   .     .     1     .   .   .   .
i .  .    .   .     .     .     .   .   .   .
i .  .    .   .     .     .     .   .   .   .
i .  .    .   .     .     2     .   .   .   .
i .  .    .   .     .     1     .   .   .   .
i 5  0    2   1000  8     .25   .7  0
i .  .    .   .     8.05  .     .   .
i .  .    .   .     8.09  .     .   .
i .  .    .   .     8.10  .     .   .
i .  .    .   .     9.02  .     .   .
b 20
i 4 0    .75 10000 4.11  0 0 2 .1  0
i . .75  .25 .     5.02  . . . <   .
i . 2.5  .25 7500  .     . . . .   .
i . 2.75 .   10000 5.04  . . . .   .
i . 3    .25 .     4.04  . . . .   .
i . 3.25 .5  .     4.11  . . . .   .
i . 3.75 .25 .     5.04  . . . .9  .
i 2 0    .5  1     15000 0 0
i . .5   .25 .     .     . .
i . .75  .   .     .     . .
i . 1.5  .5  .     .     . .
i . 2.5  .   .     .     . .
i . 3    .25 .     .     . .
i . 3.25 .5  .     .     . .
i . 3.75 .25 .     .     . .
i 3 0    .25 20000 1289  1 0 0 .25 0
i . +    .   .     .     2 . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     2 . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     2 . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     2 . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     . . . .   .
b 24
i 4 0    .75 10000 4.11  0     0   2 .1  0
i . .75  .25 .     5.02  .     .   . <   .
i . 2.5  .25 7500  .     .     .   . .   .
i . 2.75 .   10000 5.04  .     .   . .   .
i . 3    .25 .     4.04  .     .   . .   .
i . 3.25 .5  .     4.11  .     .   . .   .
i . 3.75 .25 .     5.04  .     .   . .9  .
i 2 0    .75 1     15000 0     0
i . .75  .25 .     .     .     .
i . 2.5  .5  .     .     .     .
i . 3    .25 .     .     .     .
i . 3.25 .5  .     .     .     .
i . 3.75 .25 .     .     .     .
i 3 0    .5  20000 1289  1     0   0 .25 0
i . +    .   .     .     .     .   . .   .
i . .    .   .     .     2     .   . .   .
i . .    .   .     .     1     .   . .   .
i . .    .   .     .     .     .   . .   .
i . .    .   .     .     .     .   . .   .
i . .    .   .     .     2     .   . .   .
i . .    .   .     .     1     .   . .   .
i 1 2    1   78    1289  15000 0   0
i 1 3.5  .   .     .     ~     .   .
i 1 6    .   .     .     .     .   .
i 1 8    .   .     .     16000 .   .
i 5 0    2   1000  8.02  .25   .75 0
i . .    .   .     8.07  .     .   .
i . .    .   .     8.11  .     .   .
i . .    .   .     9     .     .   .
i . .    .   .     9.04  .     .   .
b 26
i 10 0   3.5 0    0    .01 .02 .01 .5
i 10 3.5 .5  9500 6.07 .01 .02 .01 .5
i 10 4   .25 .    7    .   .   .   .
i 10 +   .   .    6    .   .   .   .
i 10 4.5 .5  .    5.10 .   .   .   .
b 28
i 3 0 .25 20000 1289 1   0   0 .25 0
i . + .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i 3 0 .25 20000 1289 1   0   0 .25 0
i . + .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i 5 0 1.5 1000  7.09 .75 .75 0
i . . .   .     8.02 .   .   .
i . . .   .     8.04 .   .   .
i . . .   .     8.06 .   .   .
i . . .   .     8.07 .   .   .
i . . .   .     8.11 .   .   .
b 29.5
i 5 0 2 1000 8    .25 .7 0
i . . . .    8.05 .   .  .
i . . . .    8.09 .   .  .
i . . . .    8.10 .   .  .
i . . . .    9.02 .   .  .
e
</CsScore>
</CsoundSynthesizer>
