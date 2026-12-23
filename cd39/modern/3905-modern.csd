<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3905-modern.csd: Grain Maker inside Csound
// Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Env1@global:i  = ftgen(1, 0, 1024, 8, 0, 299, .5, 100, 1, 226, 1, 100, .5, 299, 0)  // GRAIN ENVELOPES 1 TO 10
Env2@global:i  = ftgen(2, 0, 1024, 8, 0, 350, 0.5, 162, 1, 164, 0.5, 350, 0)
Env3@global:i  = ftgen(3, 0, 1024, 8, 0, 300, 0.5, 212, 1, 214, 0.5, 300, 0)
Env4@global:i  = ftgen(4, 0, 1024, 8, 0, 250, 0.5, 262, 1, 264, 0.5, 250, 0)
Env5@global:i  = ftgen(5, 0, 1024, 8, 0, 200, 0.5, 312, 1, 314, 0.5, 200, 0)
Env6@global:i  = ftgen(6, 0, 1024, 8, 0, 300, 0.5, 100, 1, 226, 1, 100, 0.5, 300, 0)
Env7@global:i  = ftgen(7, 0, 1024, 8, 0, 250, 0.5, 100, 1, 326, 1, 100, 0.5, 250, 0)
Env8@global:i  = ftgen(8, 0, 1024, 8, 0, 200, 0.5, 100, 1, 426, 1, 100, 0.5, 200, 0)
Env9@global:i  = ftgen(9, 0, 1024, 8, 0, 150, 0.5, 100, 1, 526, 1, 100, 0.5, 150, 0)
Env10@global:i = ftgen(10, 0, 1024, 8, 0, 100, 1, 826, 1, 100, 0)
Voice@global:i = ftgen(101, 0, 262144, 1, "voice.flac", 0, 0, 0)  // THE SOUND FILE

instr 10                                    // grain maker: every fader of figure 4 is a p-field
  // p4 grains per second, p5 random deviation of the start
  // p6 grain duration, p7 deviation
  // p8 progression through the sound file: 1 = original speed, 0 = static, -1 = backward
  // p9 first skip time, p10 deviation
  // p11 place, p12 deviation
  // p13 amplitude, p14 deviation (added)
  // p15 envelope, p16 deviation (added)
  // p17 transposition in semitones, p18 deviation
  time:k = timeinsts()
  next:k init 0
  while next <= time do
  dur:k = random:k(p6, p6 + p7)
  krnd:k = random:k(-p10, p10)
  skip:k = p9 + p8 * next + krnd
  skip = (skip < 0 ? 0 : skip)
  kpan:k = random:k(p11 - p12, p11 + p12)
  kpan = (kpan < 0 ? 0 : (kpan > 1 ? 1 : kpan))
  amp:k = random:k(p13, p13 + p14)
  env:k = random:k(p15, p15 + p16 + 0.999)
  tran:k = random:k(p17 - p18, p17 + p18)
  dev:k = random:k(0, p5)
  event "i", 1, dev, dur, skip, kpan, amp, int(env), semitone(tran)
  next = next + 1 / p4
  od
endin

instr 1                                     // one grain of a sound file
  left:i = p5
  right:i = 1 - p5
  skip:i = int(p4 * ftsr(101))              // first sample
  amp:i = p6 * 0.9
  last:i = int(p3 * ftsr(101) * p8) + skip  // last sample
  env:k = oscil1i(0, amp, p3, p7)
  read:a = line:a(skip, p3, last)           // index to the table
  snd:a = tablei:a(read, 101)
  final:a = snd * env
  outch 1, final * left, 2, final * right
endin
</CsInstruments>
<CsScore>
// NORMAL SPEED
//ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   0     5.8  200   .01   .03   .02   1     0     0     .5   .5    .1   .1    6    3     0      0

// FOUR TIMES SLOWER, SAME PITCH
//ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   6.5   12   200   .01   .05   .03   .25   0     .02   .5   .5    .08  .1    6    3     0      0

// STATIC
//ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   19    6    300   .01   .05   .03   0     1.26  .01   .5   .5    .06  .08   6    3     0      .1

// BACKWARD
//ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   25.5  5    200   .01   .04   .02   -1    5     0     .5   .5    .1   .1    6    3     0      0

// FEW GRAINS, WITH RANDOM PITCH AND ORDER
//ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   31    8    60    .05   .02   .15   .7    0     .3    .5   .5    .15  .2    1    9     0      12
</CsScore>
</CsoundSynthesizer>
