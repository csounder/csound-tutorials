<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-jenkins-bullet-modern.csd: New Age Bullet
// Nate Jenkins. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, .5, .4, .3, .6, .7, .7, 1, 1, 1)
Tab103@global:i = ftgen(103, 0, 8, 2, 1, 1, -1, 1, 1, -1, 1, -1)

gdly@global:a init 0
grvbsig@global:a init 0

instr 4                // poo
  boop:i = p3 - p6
  amp:i = ampdb(p4)
  freq:i = cpspch(p5)
  istart:i = p6
  end:i = p8

  env:k = expseg:k(0.01, istart, amp, boop, end)
  k1:k = oscil:k(1000, freq, 1)

  k2:k = expseg:k(10000, 0.5, 0.01)
  a1:a = oscil:a(env, k1, 1)

  kpan:k = oscil:k(0.5, 0.5, 1, p7)

  kpan = kpan + 0.5

  outs (a1 * (1 - kpan)) / 39961, (a1 * kpan) / 39961
endin

instr 5                // ding
  boop:i = p3 - p6
  amp:i = ampdb(p4)
  freq:i = cpspch(p5)
  istart:i = p6
  end:i = p7
  ipan:i = p8
  vdec:i = p9

  env:k = expseg:k(0.01, istart, amp, end, 0.01)
  k1:k = oscil:k(1000, freq, 1)

  a1:a = oscil:a(env, k1, 1)

  filt1:a = butterlp(a1 * 0.01, 1000)

  verb:a = reverb(filt1, vdec)

  kpan:k = oscil:k(0.5, 0.8, 1)

  aout:a = a1 + verb
  outs (aout * ipan) / 39961, (aout * (ipan - 1)) / 39961

  gdly = gdly + aout * 0.5
endin

instr 6                // beep4
  boop:i = p3 - p6
  amp:i = ampdb(p4)
  freq:i = cpspch(p5)
  istart:i = p6
  end:i = p7
  ipan:i = p8

  env:k = expseg:k(0.01, istart, amp, end, 0.01)
  k1:k = oscil:k(1000, freq, 1)

  a1:a = oscil:a(env, k1, 1)

  filt1:a = butterlp(a1 * 0.01, 800)

  verb:a = reverb(filt1, 8)

  kpan:k = oscil:k(0.5, 0.8, 1)

  aout:a = a1 + verb
  outs (aout * ipan) / 39961, (aout * (ipan - 1)) / 39961

endin

instr 7                // zkick Jeremy Zuckerman's kick
  boop:i = p3 - (p5 + p7 + 0.1)
  rvbgain:i = p10

  k2:k = expseg:k(p4, p5, p6, p7, p8, boop, p9)

  k1:k = linen:k(1, 0.001, p3, 1)

  a2:a = oscil:a(1, k2, 1)

  a1:a = reson(a2, 80, 10)

  a3:a = linseg:a(1, p3 * 0.9375, 1, p3 * 0.0625, 0)

  outs (a1 * k1) / 39961, (a1 * k1) / 39961

  grvbsig = grvbsig + a1 * p10 * a3

endin

instr 3                // soothie

  amp:i = ampdb(p4)    // ia = start dB of env
  freq:i = cpspch(p5)  // ic = end dB of env
  ia:i = p6
  dur:i = p7
  dur2:i = p8
  ic:i = p9
  atk:i = p10
  dlytim:i = p11

  k1:k = linseg:k(ia, dur, amp, dur2, ic)
  k2:k = line:k(100, 30, 3000)
  env:k = linseg:k(0, atk, 1, 1, 0)
  ksamphold:k = randh:k(800, 4)

  a1:a = oscil:a(k1, freq, 2)
  a2:a = oscil:a(10000, 220, 1)

  filt1:a = butterlp(a1, k2)
  filt2:a = reson(filt1 * 0.002, k2, 50)
  filt3:a = reson(filt2 * 0.0002, ksamphold * 0.5, 15)

  abalance:a = balance(filt3, a2)

  adelay:a = comb(abalance * env, 25, dlytim)
  verb:a = reverb2(adelay * 0.333, 0.5, 0)

  outs ((verb * 0.5) + (adelay)) / 39961, ((verb * 0.5) + (adelay)) / 39961
endin

instr 8                // noise
  amp:i = ampdb(p4)
  blow:i = p5

  cut:k = linseg:k(30, 10, 1000, 10, 15)
  a1:a = randi:a(amp, blow)

  filt:a = butterlp(a1, cut, 10)
  verb:a = reverb(filt * 0.1, 15)
  a3:a = linseg:a(0.01, 0.3, 1, p3 - 1, 1, 0.3, 0)

  outs (filt * a3) / 39961, (filt * a3) / 39961
  grvbsig = grvbsig + filt * 0.05 * a3
endin

instr 9                // poo2

  boop:i = p3 - p6
  amp:i = ampdb(p4)
  freq:i = cpspch(p5)
  istart:i = p6
  phase:i = p7
  panshape:i = p8
  env:k = expseg:k(0.01, istart, amp, boop, 70)
  k1:k = oscil:k(1000, freq, 1)

  k2:k = expseg:k(10000, 0.5, 0.01)
  a1:a = oscil:a(env, k1, 1)

  kpan:k = oscil:k(0.5, 0.8, panshape, phase)

  kpan = kpan + 0.5

  outs (a1 * (1 - kpan)) / 39961, (a1 * kpan) / 39961
endin

instr 10               // what is it doing to m?
  rvbgain:i = p4
  ibalance:i = p7

  env:k = linseg:k(0, 0.5, 1)

  a1:a = soundin("what.aif")
  a1 = a1 * 32768

  // fedbk dtm        ;p5=delay fedback
  acomb:a = comb(a1, p5, p6) // p6=delay time

  verb:a = reverb2(acomb, p8, p9) // p8 ktime

  // p9 khdif(high freq diffusion 0-1)

  outs (verb * env * ibalance) / 39961, (verb * env * (ibalance - 1)) / 39961

endin

instr 103              // ding delay

  ipan:i = p4
  decay:i = p5
  drate:i = p6
  a1:a = comb(gdly, decay, drate)

  outs (a1 * ipan) / 39961, (a1 * (ipan - 1)) / 39961

  gdly = 0

endin

instr 105              // zkick verb

  butt:a = reverb2(grvbsig, 30, 0)

  outs butt / 39961, butt / 39961
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
// 1 2 3 4 5  6 7 8  (POO)

i 4 0 30 80 9.00 3 0 70

i 4 0 30 80 9.01 3 0 .

i 4 10 30 80 9.05 2 .5 .

i 4 20 30 80 9.08 2 .5 .

i 4 30 30 70 9.00 1 0 .

i 4 40 30 80 9.05 2 .5 .

i 4 50 30 80 9.08 2 .5 .

i 4 60 30 80 9.00 1 0 .

i 4 70 30 80 9.02 1 .5 .

i 4 80 30 75 9.00 1 .5 .

i 4 80.5 30 75 8.00 1 0 .

i 4 90.0 30 80 9.02 1 .5 .01

i 4 90.5 30 80 10.02 1 0 .01

// 1 2 3 4 5 6 7 8 9 (ZKICK)

i 7 41 1 587 .05 55 .5 44 37 .05

i 7 61 1 587 .05 55 .5 44 37 .05

i 7 85 1 587 .05 55 .5 44 37 .05

i 7 105 1 587 .05 55 .5 44 37 .05

i 105 41 450  // (ZKICK VERB)

// 1  2  3  4   5    6   7  8  9  (DING)   ;istart = p6
// iend = p7
i 5 85 4 90 11.00 .3 .5 1 3  // ipan = p8

i 5 85 4 90 9.02 .1 .2 0 3

i 5 100 4 80 11.01 .3 .5 1 3

i 5 105 4 80 11.00 .3 .5 0 3

//1   2   3  4 5  6
i 103 85  100 0 20 .5  // (DING DELAY)
i 103 85  100 0 30 1  // p4=ipan
i 103 100 100 0 3  .6  // idecay = p5
i 103 105 100 1 2  .6  // idrate = p6

//  1 2 3 4 5  6 7 8   (beep4)

i 6 90 10 90 11.00 .001 .5 1

i 6 91 10 90 11.02 . .8 0

i 6 92 10 90 11.01 . .9 .5

// 1 2 3 4   5

i 8 110 25 78 1000  // noise

i 8 125 25 78 1000  // noise

i 8 135 25 78 1000

i 8 145 25 78 1000

i 8 155 25 78 1000

i 8 165 25 78 1000

i 8 175 25 78 1000

i 8 185 25 78 1000

i 8 195 25 78 1000

i 8 205 25 78 1000

i 8 215 25 78 1000

i 8 225 25 78 1000

i 8 235 25 78 1000

i 8 245 25 78 1000

i 8 255 25 78 1000

i 8 265 25 78 1000

i 8 275 25 78 1000

i 8 285 25 78 1000

i 8 285 25 78 1000

i 8 295 25 78 1000

i 8 305 25 78 1000

i 8 315 25 73 1000

i 8 325 25 73 1000

i 8 335 25 73 1000

i 8 350 25 73 1000

i 3 315 30 85 6.00 80 10 10 0 1 1

i 3 325 30 85 6.00 80 10 10 0 1 1

i 3 335 30 80 6.00 80 10 10 0 1 1

i 3 345 30 80 6.02 80 10 10 0 1 1

i 3 355 30 80 6.00 80 10 10 0 1 1

i 3 365 30 80 6.00 80 10 10 0 1 1

i 3 375 30 80 6.02 80 10 10 0 1 1

i 3 385 30 80 6.00 80 10 10 0 1 1

i 3 395 30 80 6.05 80 10 10 0 1 1

i 3 405 30 80 6.02 80 10 10 0 1 1

i 3 415 30 80 6.00 80 10 10 0 1 1

// poo2

// 1 2 3 4 5  6

i 9 135 30 80 9.00 6 0 103

i 9 135 30 80 9.01 6 0 103

i 9 155 30 80 9.05 2 .5 103

i 9 165 60 80 9.08 2 0 103

i 9 175 30 80 9.00 1 .5 103

i 9 185 30 80 9.02 1 .5 103

i 9 195 60 80 9.05 3 0 103

i 9 205 30 80 9.08 1 .5 103

i 9 215 30 80 9.00 2 0 103

// p4=rvb gain
// p1  p2  p3 p4 p5 p6 p7 p8 p9    ;p5=delay fedback
i 10 235 40 .01 30 3 .5 .2 0  // p6=delay time
// p7panning: 1=left,.5=center,0=right
i 10 255 20 .01 20 2 0 1 0  // p8=ktime

i 10 261 20 .01 20 2 1 2 1  // p9 khdif(high freq diffusion 0-1)

i 10 271.5 112 .01 110 3 .5 .2 0

i 10 275 92 .01 90 2 0 1 0

i 10 278 92 .01 90 2 1 2 1
</CsScore>
</CsoundSynthesizer>
