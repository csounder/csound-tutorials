<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-explosion-modern.csd: Ray Guns and Explosions
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 2048, 1, "dl_break1.aif", 0, 0, 0)
Tab4@global:i = ftgen(4, 0, 8192, 7, 0, 2, .5, 1, 1, 8189, 0)

goutl@global:a init 0
goutr@global:a init 0
gin1@global:a init 0
gin2@global:a init 0

gfeed@global:i = 0.5
glp1@global:i = 1 / 10
glp2@global:i = 1 / 23
glp3@global:i = 1 / 41
groll@global:i = 3000

instr 1                       // explosion starting with dx-100 patch

  dur:i = p3
  iamp:i = p4
  ifqc:i = p5
  atk:i = p6
  panl:i = p7
  panr:i = 1 - p7
  op4:a init 0

  // operator envelopes
  kamp:k = linseg:k(0, 0.001, iamp, dur - 0.002, iamp, 0.001, 0)
  amp1:k = linseg:k(0, 0.01 * atk, 1, 0.2 * dur, 0.8, 0.8 * dur, 0)
  amp2:k = linseg:k(0, 0.01 * atk, 1, 0.2 * dur, 0.8, 0.8 * dur, 0)
  amp3:k = linseg:k(0, 0.01 * atk, 1, 0.2 * dur, 0.8, 0.8 * dur, 0)
  amp4:k = linseg:k(0, 0.01 * atk, 1, 0.2 * dur, 0.8, 0.8 * dur, 0)

  // random LFO
  kfqc:k = randh:k(ifqc, 200)

  // FM algorithm
  op4 = oscil:a(10 * amp4, 3 * (1 + 0.8 * op4) * kfqc, 1)
  op3:a = oscil:a(20 * amp3, 0.5 * (1 + op4) * kfqc, 1)
  op2:a = oscil:a(16 * amp2, 5.19 * kfqc, 1)
  op1:a = oscil:a(2 * amp1, 0.5 * (1 + op2 + op3) * kfqc, 1)

  // filter out a bit of the the noise.
  aout:a = tone(op1, ifqc * 10)

  // send to reverb

  gin1 = gin1 + aout * kamp * panl
  gin2 = gin2 + aout * kamp * panr

endin

instr 2                       // explosion based on filtered noise used to bulk up explosion 1

  dur:i = p3
  iamp:i = p4
  fqc:i = p5
  panl:i = p6
  panr:i = 1 - p6

  // envelopes
  ampenv:k = linseg:k(0, 0.001, 1, dur - 0.002, 1, 0.001, 0)
  kamp:k = expseg:k(0.0001, 0.1 * dur, 1, 0.2 * dur, 0.1, 0.7 * dur, 0.0001)
  rezenv:k = linseg:k(fqc / 10, 0.05 * dur, fqc, 0.1 * dur, fqc / 20, 0.01, fqc / 20)

  // filtered noise
  rand1:a = rand:a(iamp)
  rez1:a = reson(rand1, rezenv, rezenv / 6)
  rez1 = tone(rand1, rezenv)  // , krezenv/6
  bal1:a = balance(rez1, rand1)

  outs bal1 * ampenv * panl, bal1 * ampenv * panr

endin

instr 3                       // ray gun i came up with this while trying to make an explosion.

  dur:i = p3
  amp:i = p4
  fqc:i = p5
  panl:i = p6
  panr:i = 1 - p6

  // envelopes
  ampenv:k = linseg:k(0, 0.001, 1, dur - 0.002, 1, 0.001, 0)
  rezenv:k = linseg:k(fqc, 0.02, fqc * 4, 0.5 * dur, fqc / 2, 0.01, fqc / 2)

  // filtered noise
  rand1:a = rand:a(amp)
  rez1:a = reson(rand1, rezenv, rezenv / 5)
  bal1:a = balance(rez1, rand1)

  // send to echo
  goutl = bal1 * ampenv * panl + goutl
  goutr = bal1 * ampenv * panr + goutr

endin

instr 4                       // echo

  del1l:a init 0
  del1r:a init 0
  del2l:a init 0
  del2r:a init 0

  ampenv:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  // add feedback from two delay lines together
  dell:a = del1l + del2l
  delr:a = del1r + del2r

  // in put from global .6 will increase over time
  // values less than .5 should fade.
  sigl:a = goutl + 0.6 * dell
  sigr:a = goutr + 0.6 * delr

  // i thought i would filter it a bit.
  filtl:a = tone(sigl, 2000)
  filtr:a = tone(sigr, 2000)

  // stereo delay with dual taps.
  dell delayr 0.5
  del1l = deltap(0.1)
  del2l = deltap(0.3)
  delayw filtl
  delr delayr 0.5
  del1r = deltap(0.1)
  del2r = deltap(0.3)
  delayw filtr

  outs sigl * ampenv * 2, sigr * ampenv * 2

  // reset globals to zero
  goutl = 0
  goutr = 0

endin

// eric lyon's reverb

// i1 0 dur FILE SKIP GAIN %ORIG INPUTDUR ATK
instr 11
  nputdur:i = p6
  atk:i = p7
  idk:i = 0.01
  decay:i = 0.01
  // data for output envelope
  outsust:i = p3 - decay
  dur:i = nputdur - (atk + idk)
  sust:i = p3 - (atk + dur + idk)
  orig:i = p5
  rev:i = 1.0 - p5

  igain:i = p6
  clean:k = linseg:k(0, atk, igain, dur, igain, idk, 0, sust, 0)
  kout:k = linseg:k(1, outsust, 1, decay, 0)
  // ain1,ain2 soundin ifile,iskip
  in1:a = gin1
  in2:a = gin2
  in1 = in1 * clean
  in2 = in2 * clean
  junk:a = alpass(in1, 1.7, 0.1)
  left:a = alpass(junk, 1.01, 0.07)
  junk = alpass(in2, 1.5, 0.2)
  right:a = alpass(junk, 1.33, 0.05)

  del1:k = randi:k(0.01, 1, 0.666)
  del1 = del1 + 0.1
  ddl1:a delayr 0.3
  feed1:a = deltapi(del1)
  feed1 = feed1 + gfeed * left
  delayw left

  del2:k = randi:k(0.01, 0.95, 0.777)
  del2 = del2 + 0.1
  ddl2:a delayr 0.3
  feed2:a = deltapi(del2)
  feed2 = feed2 + gfeed * right
  delayw right
  // global reverb

  globin:a = (feed1 + feed2) * 0.05
  tap1:a = comb(globin, 3.3, glp1)
  tap2:a = comb(globin, 3.3, glp2)
  tap3:a = comb(globin, 3.3, glp3)
  globrev:a = alpass(tap1 + tap2 + tap3, 2.6, 0.085)
  globrev = tone(globrev, groll)

  del3:k = randi:k(0.003, 1, 0.888)
  del3 = del3 + 0.05
  ddl3:a delayr 0.2
  gr1:a = deltapi(del3)
  delayw globrev

  del4:k = randi:k(0.003, 1, 0.999)
  del4 = del4 + 0.05
  ddl4:a delayr 0.2
  gr2:a = deltapi(del4)
  delayw globrev

  revl:a = gr1 + feed1
  revr:a = gr2 + feed2
  outl:a = (in1 * orig) + (revl * rev)
  outr:a = (in2 * orig) + (revr * rev)
  outs outl * kout, outr * kout
  gin1 = 0
  gin2 = 0
endin

instr 12
  nputdur:i = p8
  atk:i = p9
  idk:i = 0.01
  decay:i = 0.01
  // data for output envelope
  outsust:i = p3 - decay
  dur:i = nputdur - (atk + idk)
  sust:i = p3 - (atk + dur + idk)
  orig:i = p7
  rev:i = 1.0 - p7

  file:i = p4
  skip:i = p5
  igain:i = p6
  // for mono input
  kout:k = linseg:k(1, outsust, 1, decay, 0)
  sigin:a = soundin("dl_break1.aif", skip)
  sigin = sigin * igain
  junk:a = alpass(sigin, 1.7, 0.1)
  left:a = alpass(junk, 1.01, 0.07)
  junk = alpass(sigin, 1.5, 0.2)
  right:a = alpass(junk, 1.33, 0.05)

  del1:k = randi:k(0.01, 1, 0.666)
  del1 = del1 + 0.1
  ddl1:a delayr 0.3
  feed1:a = deltapi(del1)
  feed1 = feed1 + gfeed * left
  delayw left

  del2:k = randi:k(0.01, 0.95, 0.777)
  del2 = del2 + 0.1
  ddl2:a delayr 0.3
  feed2:a = deltapi(del2)
  feed2 = feed2 + gfeed * right
  delayw right
  // global reverb

  globin:a = (feed1 + feed2) * 0.05
  tap1:a = comb(globin, 3.3, glp1)
  tap2:a = comb(globin, 3.3, glp2)
  tap3:a = comb(globin, 3.3, glp3)
  globrev:a = alpass(tap1 + tap2 + tap3, 2.6, 0.085)
  globrev = tone(globrev, groll)

  del3:k = randi:k(0.003, 1, 0.888)
  del3 = del3 + 0.05
  ddl3:a delayr 0.2
  gr1:a = deltapi(del3)
  delayw globrev

  del4:k = randi:k(0.003, 1, 0.999)
  del4 = del4 + 0.05
  ddl4:a delayr 0.2
  gr2:a = deltapi(del4)
  delayw globrev

  revl:a = gr1 + feed1
  revr:a = gr2 + feed2
  // aoutl =  (ain1*iorig)+(arevl*irev)
  // aoutr =  (ain2*iorig)+(arevr*irev)
  // outs  aoutl*kout,aoutr*kout
endin
</CsInstruments>
<CsScore>
// Score begins here

// f3 0 8192 7 1 8192 -1

t 0 100

// Ray Gun
//  Start Dur Amp   Pitch Pan
i 3 0     1   .0305 600   1
i 3 0     .5  .0244 4000  .2
i 3 .5    1   .0305 800   0
i 3 .5    .5  .0244 2000  .8
i 4 0     2.2
// i3 7 .9 500 700 .7
// i3 7 .4 400 3000 .5
// i4 7 2.2

// Explosion
//  Sta Dur Amp   Freq Atk Pan
i 1 2   4   .0305 50   1   .8
i 1 2.2 1.5 .0244 400  1   .3
i 1 2.6 6   .0366 50   40  .5
i 1 3.2 6   .0366 50   100 .7
i 2 2.3 1   .061  200  .2
i 2 2.3 1.5 .061  160  .7
i 2 2.3 2   .061  100  .6

// i1 9     4 600 150 1 .8
// i1 9.2 1.5 400 200 1 .3
// i1 9.6 6 700 150 40 .5
// i1 9.2 6 700 80 100 .7
// i2 9.3 1 1600 200 .2
// i2 9.3 1.5 1300 160 .7
// i2 9.3 2 1200 100 .6

// Reverb
//i1 0 dur gain %orig inputdur atk
i 11 0 12  1    .5    10       .5
// i11 9 12 1 .5 10 .5
</CsScore>
</CsoundSynthesizer>
