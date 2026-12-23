<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3903-modern.csd: Random Pitch, Random Place, Random Envelope
// Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Env@global:i   = ftgen(1, 0, 1024, 8, 0, 299, .5, 100, 1, 226, 1, 100, .5, 299, 0)  // GRAIN ENVELOPES 1 TO 20
Env2@global:i  = ftgen(2, 0, 1024, 8, 0, 350, 0.5, 162, 1, 164, 0.5, 350, 0)
Env3@global:i  = ftgen(3, 0, 1024, 8, 0, 300, 0.5, 212, 1, 214, 0.5, 300, 0)
Env4@global:i  = ftgen(4, 0, 1024, 8, 0, 250, 0.5, 262, 1, 264, 0.5, 250, 0)
Env5@global:i  = ftgen(5, 0, 1024, 8, 0, 200, 0.5, 312, 1, 314, 0.5, 200, 0)
Env6@global:i  = ftgen(6, 0, 1024, 8, 0, 300, 0.5, 100, 1, 226, 1, 100, 0.5, 300, 0)
Env7@global:i  = ftgen(7, 0, 1024, 8, 0, 250, 0.5, 100, 1, 326, 1, 100, 0.5, 250, 0)
Env8@global:i  = ftgen(8, 0, 1024, 8, 0, 200, 0.5, 100, 1, 426, 1, 100, 0.5, 200, 0)
Env9@global:i  = ftgen(9, 0, 1024, 8, 0, 150, 0.5, 100, 1, 526, 1, 100, 0.5, 150, 0)
Env10@global:i = ftgen(10, 0, 1024, 8, 0, 100, 1, 826, 1, 100, 0)
Env11@global:i = ftgen(11, 0, 1024, 9, 0.5, 1, 0)
Env12@global:i = ftgen(12, 0, 1024, 9, 0.5, 1, 0, 1.5, 0.0333, 0, 2.5, 0.02, 0, 3.5, 0.0143, 0, 4.5, 0.0111, 0, 5.5, 0.00909, 0, 6.5, 0.0077, 0, 7.5, 0.00666, 0, 8.5, 0.00588, 0, 9.5, 0.00526, 0)
Env13@global:i = ftgen(13, 0, 1024, 9, 0.5, 1, 0, 1.5, 0.0666, 0, 2.5, 0.04, 0, 3.5, 0.0286, 0, 4.5, 0.0222, 0, 5.5, 0.01818, 0, 6.5, 0.0154, 0, 7.5, 0.0132, 0, 8.5, 0.01176, 0, 9.5, 0.01052, 0)
Env14@global:i = ftgen(14, 0, 1024, 9, 0.5, 1, 0, 1.5, 0.0999, 0, 2.5, 0.06, 0, 3.5, 0.0429, 0, 4.5, 0.0333, 0, 5.5, 0.02727, 0, 6.5, 0.0231, 0, 7.5, 0.0198, 0, 8.5, 0.01764, 0, 9.5, 0.01578, 0)
Env15@global:i = ftgen(15, 0, 1024, 9, 0.5, 1, 0, 1.5, 0.1332, 0, 2.5, 0.08, 0, 3.5, 0.0572, 0, 4.5, 0.0444, 0, 5.5, 0.03636, 0, 6.5, 0.0308, 0, 7.5, 0.0264, 0, 8.5, 0.02352, 0, 9.5, 0.02104, 0)
Env16@global:i = ftgen(16, 0, 1024, 9, 0.5, 1, 0, 1.5, 0.166, 0, 2.5, 0.1, 0, 3.5, 0.0715, 0, 4.5, 0.0555, 0, 5.5, 0.04545, 0, 6.5, 0.0385, 0, 7.5, 0.0333, 0, 8.5, 0.0294, 0, 9.5, 0.0263, 0)
Env17@global:i = ftgen(17, 0, 1024, 9, 0.5, 1, 0, 1.5, 0.1998, 0, 2.5, 0.12, 0, 3.5, 0.0858, 0, 4.5, 0.0666, 0, 5.5, 0.05454, 0, 6.5, 0.0462, 0, 7.5, 0.0396, 0, 8.5, 0.03528, 0, 9.5, 0.03156, 0)
Env18@global:i = ftgen(18, 0, 1024, 9, 0.5, 1, 0, 1.5, 0.2331, 0, 2.5, 0.14, 0, 3.5, 0.1, 0, 4.5, 0.0777, 0, 5.5, 0.06363, 0, 6.5, 0.0539, 0, 7.5, 0.0462, 0, 8.5, 0.04116, 0, 9.5, 0.03682, 0)
Env19@global:i = ftgen(19, 0, 1024, 9, 0.5, 1, 0, 1.5, 0.2664, 0, 2.5, 0.16, 0, 3.5, 0.1144, 0, 4.5, 0.0888, 0, 5.5, 0.07272, 0, 6.5, 0.0616, 0, 7.5, 0.0528, 0, 8.5, 0.04704, 0, 9.5, 0.04208, 0)
Env20@global:i = ftgen(20, 0, 1024, 9, 0.5, 1, 0, 1.5, 0.2997, 0, 2.5, 0.18, 0, 3.5, 0.1287, 0, 4.5, 0.0999, 0, 5.5, 0.08181, 0, 6.5, 0.0693, 0, 7.5, 0.0594, 0, 8.5, 0.05292, 0, 9.5, 0.04734, 0)

ga1@global:a init 0

instr 3                             // the sound that goes into the filters
  env:k = linseg:k(0, 0.1, 1, p3 - 0.2, 1, 0.1, 0)
  a1:a = diskin2:a(p4, 1, p5, 1)    // 1, 1: original speed, and a loop
  ga1 = a1 * env * p6
endin

instr 2                             // a random stream of comb filter grains
doagain:
  rrate:k = randh:k(p5, p4, -1)     // rate deviation
  rate:k = p4 + rrate
  // one of 20 envelopes for every grain
  envfn:k = randh:k(19, rate, -1)   // -19 TO 19
  envfn = int(abs(envfn))           // 0 TO 19
  time:k = 1 / rate                 // grain duration
  revtime:k = time / 5
  place:k = randh:k(0.5, rate, -1)  // -.5 to .5, for the pan
  chnl1:k = place + 0.5
  rcps:k = randh:k(p6, rate, -1)    // random pitch, in octaves
  rcps = abs(rcps) + p7             // above the base
  oct:i = i(rcps)
  oct = (oct < 4 ? p7 : oct)
  dur:i = (i(time) > 0 ? i(time) : 0.1)
  lpt:i = 1 / cpsoct(oct)           // the loop time makes the pitch
  timout 0, dur, comb
  reinit doagain
comb:
  env:k = oscil1(dur / 4, 1, dur / 2, i(envfn) + 1) // the grain
  env2:k = oscil1(0, 1, dur, 1)     // SMOOTHING i(kenvfn)+1ELOPE
  a1:a = ga1 * env
  acomb:a = comb(a1, revtime, lpt)
  acomb = acomb * env2
  rireturn
  blnc:a = balance(acomb, a1)
  blnc = blnc * p8
  outch 1, blnc * chnl1, 2, blnc * (1 - chnl1)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  file          skip  amp
i 3    0     20   "voice.flac"  0     1
//ins  strt  dur    rate  dev  octs  base  amp
i 2    0     20     3     1.1  3     7     .42
i 2    0.05  19.95  5     2.1  3     7     .42
i 2    0.1   19.9   8     3    3     8     .42
i 2    0.15  19.85  12    6    3     7     .42
</CsScore>
</CsoundSynthesizer>
