<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3010-modern.csd: blueCube
// Kim Cascone. From The Csound Book, CD-ROM chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine1@global:i      = ftgen(1, 0, 512, 9, 1, 1, 0)  // SINE
Click@global:i      = ftgen(2, 0, 512, 5, 4096, 512, 1)  // EXPONENTIAL DECAY
Inharmonic@global:i = ftgen(3, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)  // INHARMONIC WAVE
Sine4@global:i      = ftgen(4, 0, 512, 9, 1, 1, 0)  // SINE
Decay@global:i      = ftgen(8, 0, 512, 5, 256, 512, 1)  // EXPONENTIAL DECAY
ADSR@global:i       = ftgen(10, 0, 512, 7, 0, 50, 1, 50, .5, 300, .5, 112, 0)  // ADSR
Sine@global:i       = ftgen(11, 0, 2048, 10, 1)  // SINE
Clock@global:i      = ftgen(14, 0, 512, 7, 1, 17, 1, 0, 0, 495)  // PULSE FOR THE S&H CLOCK
Pan@global:i        = ftgen(17, 0, 1024, 7, .5, 256, 1, 256, .5, 256, 0, 256, .5)  // TRIANGLE WITH OFFSET
Reverse@global:i    = ftgen(18, 0, 512, 5, 1, 512, 256)  // REVERSE ENVELOPE
Square@global:i     = ftgen(20, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7)  // ALMOST SQUARE

grvbsig@global:a init 0                // to the reverb
gsig@global:a init 0                   // to the delay

instr 1                                // three branches: noise, ring modulation, low sine
  i1:i = p5 * 0.3
  i2:i = p4 * 0.98
  i3:i = 1 / p3
  i4:i = p5 * 0.6
  i5:i = p4
  freq1:k = p6
  freq2:k = p7
  amp2:k = p8
  // 1 - noise branch
  a1:a = randi:a(i4, p9)
  a1 = oscil:a(a1, i3, 10)
  a1 = oscil:a(a1, 3000, 11)           // A1 is the noise output
  amp1:k = linen:k(amp2, p3 * 0.2, p3, p3 * 0.2)
  sig1:a = oscil:a(amp1, freq1, 11)    // amp is controlled by linen, freq is controlled by p6
  sig2:a = oscil:a(amp2, freq2, 3)     // amp is controlled by p8, freq is controlled by p7
  osc2:a = sig1 * sig2
  a2:a = osc2 * 0.085 / 16384          // the output A2 is scaled
  k3:k = oscil:k(i4, i3, 8)            // F8 = exp env
  a3:a = oscil:a(k3, i5, 4)            // F4 = sine wave (lo res)
  a3 = a3 * 0.5                        // A3 provides the low sine tone
  amp:i = p8 * 0.4
  aout:a = a1 + a2 + a3
  kcf:k = linseg:k(0, p3 / 2, 850, p3 / 2, 0) // this controls the filter frq
  kpan:k = oscil:k(1, 0.1, 17)         // triangle with offset (0-1) controls panning
  alp:a = butterlp(aout, kcf)          // three branches are mixed & fed through butterlp
  env:k = linen:k(amp, p3 * 0.8, p3, p3 * 0.2) // this is the main env on the output
  lpout:a = env * alp
  outch 1, lpout * kpan, 2, lpout * (1 - kpan) // stereo outs
  grvbsig = grvbsig + (lpout * 0.2)    // send .2 of the sig to rvb
endin

instr 2                                // noise band
  freq:k = p5
  ramp:k = linseg:k(0, p3 * 0.8, p4 / 16384, p3 * 0.2, 0) // this controls the amp of randi
  env1:k = linen:k(p4, 0, p3, 10)      // this controls the frq of randi
  anoise:a = randi:a(ramp, env1)
  osc:a = oscil:a(anoise, freq, 11)    // anoise is fed to the a input of aosc
  kpan:k = oscil:k(1, 0.09, 1)
  osc2:a = reson(osc, kpan + 100, 100, 2) // kpan+100 is offset for filter sweep input
  outch 1, osc2 * kpan, 2, osc2 * (1 - kpan)
  grvbsig = grvbsig + (osc2 * 0.2)
endin

instr 3                                // a sine wave
  kpan:k = p6
  i1:i = p5 * 3
  k1:k = oscil:k(i1, 1 / p3, 10)       // ADSR
  a2:a = oscil:a(k1, p4, 11)           // sine
  outch 1, a2 * kpan, 2, a2 * (1 - kpan)
  grvbsig = grvbsig + (a2 * 0.1)
endin

instr 4                                // sample and hold
  krt:k = p6                           // this is the frq of the randh output & clk osc
  isd:i = p4                           // p4 holds the value of the seed of randh ug
  krn:k = randh:k(1000, krt, isd)      // noise input to s&h
  clk:k = oscil:k(100, krt, 14)        // kclk clocks the s&h -- F14 is a duty cycle wave
  ksh:k = samphold:k(krn, clk)
  a2:a = oscil:a(600 / 16384, ksh, 11) // sine osc controlled by s&h
  a3:a = oscil:a(a2, 1 / p3, 10)       // F10=ADSR -- A3 is the output
  kpan:k = oscil:k(1, 0.04, 17)
  sig1:a = a3 * kpan
  sig2:a = a3 * (1 - kpan)
  outch 1, sig1, 2, sig2
  grvbsig = grvbsig + (a3 * 0.2)
endin

instr 5                                // FM with a reverse envelope
  cps:k = p4
  car:k = p5
  mod:k = p6
  ndx:k = p8
  amp:k = p9
  rvb:k = p10
  afm:a = foscili(amp, cps, car, mod, ndx, 11) // F11 = hires sine wave
  fm1:a = oscil:a(afm, 1 / p3, 18)
  fm2:a = fm1 * 400 / 16384            // this increases the gain of the foscili OUTX400
  theta:i = (p7 - 0.5) * 1.5708        // from -45 to 45 degrees
  rtl:k = sqrt(2) / 2 * (cos(theta) + sin(theta)) // constant power panning
  rtr:k = sqrt(2) / 2 * (cos(theta) - sin(theta)) // from c. roads, cm tutorial, p. 460
  al:a = fm2 * rtl
  ar:a = fm2 * rtr
  outch 1, al, 2, ar
  grvbsig = grvbsig + (fm2 * rvb)      // send amount was .2
endin

instr 6                                // clicky filter sweep
  clk:a = p3 * 4.3                     // this is the frq for the filter and ADSR
  pls:a = oscil:a(7000 / 16384, clk, 2) // this generates a small spike shaped like a exp env F2
  abp:a = butterbp(pls, 2500, 200)     // this filters the spike so its more clicky sounding
  abp = abp * 3                        // this boosts the level of the filter out
  anoise:a = oscil:a(abp, clk, 8)      // this gives the filtered signal the same env as the waveform
  swp:k = line:k(1800, p3, 180)        // this controls the reson filter::strt frq=1800, end frq=180
  filt:a = reson(anoise, swp, 20)      // reson creates a filter sweep
  filt2:a = oscil:a(filt, 1 / p3, 10)  // this envelopes the filter output
  kpan:k = line:k(0, p3 * 0.8, 1)      // this is used for the panning of the output
  filt2 = filt2 * 0.05                 // this scales the output of the filter
  outch 1, filt2 * kpan, 2, filt2 * (1 - kpan)
  grvbsig = grvbsig + (filt2 * 0.02)
  gsig = gsig + (filt2 * 0.6)
endin

instr 8                                // cascade of harmonics
  i1:i = p6                            // init values correspond to freq.
  i2:i = 2 * p6                        // offsets for oscillators based on original p6
  i3:i = 3 * p6
  i4:i = 4 * p6
  mpenv:a = linen:a(p5, 30, p3, 30)    // envelope
  a1:a = oscili:a(mpenv, p4, 20)
  a2:a = oscili:a(mpenv, p4 + i1, 20)  // nine oscillators with the same ampenv
  a3:a = oscili:a(mpenv, p4 + i2, 20)  // and waveform, but slightly different
  a4:a = oscili:a(mpenv, p4 + i3, 20)  // frequencies to create the beating effect
  a5:a = oscili:a(mpenv, p4 + i4, 20)
  a6:a = oscili:a(mpenv, p4 - i1, 20)  // p4 = freq of fundamental (HZ)
  a7:a = oscili:a(mpenv, p4 - i2, 20)  // p5 = amp
  a8:a = oscili:a(mpenv, p4 - i3, 20)  // p6 = initial offset of freq - .03 HZ
  a9:a = oscili:a(mpenv, p4 - i4, 20)
  snd:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9) / 9
  outch 1, a1 + a3 + a5 + a7 + a9, 2, a2 + a4 + a6 + a8
  grvbsig = grvbsig + (snd * 0.85)
endin

instr 9                                // water
  krt:k = p6                           // this is the frq of the randh output & clk osc
  isd:i = p4                           // p4 holds the value of the seed of randh ug
  krn:k = randh:k(10000, krt, isd)     // noise input to s&h
  clk:k = oscil:k(100, krt, 14)        // kclk clocks the s&h -- F14 is a duty cycle wave
  ksh:k = samphold:k(krn, clk)
  a2:a = oscil:a(2 / 16384, 100, 11)   // sine osc (11) controlled by s&h
  ksh = ksh * 0.50
  a4:a = reson(a2, ksh, 50)            // filter with s&h controlling the fc
  a3:a = oscil:a(a4, 1 / p3, 10)       // F10=ADSR -- A3 is the output
  a3 = a3 * 0.15
  kpan:k = oscil:k(1, 0.14, 17)
  sig1:a = a3 * kpan
  sig2:a = a3 * (1 - kpan)
  outch 1, sig1, 2, sig2
  grvbsig = grvbsig + (a3 * 0.4)       // 2
endin

instr 98                               // global delay
  a1:a = delay(gsig, p4)               // delay=1.25
  a2:a = delay(gsig, p4 * 2)           // delay=2.50
  outch 1, a1, 2, a2
  gsig = 0
endin

instr 99                               // global reverb
  a1:a = reverb2(grvbsig, p4, p5)
  outch 1, a1, 2, a1
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  freq  amp     ring1  ring2  rmamp  noise
i 1    5     40   200   0.3662  60     134    50     70
i 1    10    10   300   0.3662  32     83     50     2000
i 1    23    20   400   0.3052  863    638    50     350
i 1    45    15   100   0.3662  400    210    50     100
i 1    50    10   440   0.2136  60     120    50     440
i 1    60    20   500   0.3052  500    450    50     1000
i 1    75    30   220   0.2441  250    700    50     660
i 1    90    10   300   0.1587  385    187    50     345
i 1    100   23   230   0.1404  320    567    50     777
i 1    120   30   440   0.2686  765    974    50     958
i 1    140   30   300   0.2136  250    120    50     458
i 1    160   20   450   0.2747  385    700    30     600
i 1    175   15   220   0.2441  550    320    10     1200
i 1    180   10   240   0.2106  430    340    3      2000
//ins  strt  dur  amp   freq
i 2    0     60   1500  1000
i 2    10    50   1500  1700
i 2    20    40   1500  2100
i 2    30    60   1500  1997
i 2    50    40   1500  1250
i 2    70    30   1500  2300
i 2    90    50   1000  3000
i 2    120   20   700   2400
i 2    160   30   500   1600
i 2    170   20   200   2600
//ins  strt   dur    freq  amp     pan
i 3    0      0.125  100   0.1221  1
i 3    0.5    0.125  200   0.061   0.5
i 3    0.75   0.125  400   0.061   0
i 3    0.85   0.125  800   0.0549  1
i 3    10     0.125  400   0.0488  0
i 3    10.25  0.125  800   0.0488  0.5
i 3    10.5   0.125  400   0.0427  0
i 3    35     0.1    800   0.061   1
i 3    35.25  0.1    880   0.1831  0.5
i 3    35.5   0.1    900   0.1831  1
i 3    35.75  0.1    940   0.1831  0
i 3    35.9   0.1    1250  0.1831  0.5
i 3    45     1      600   0.1831  0
i 3    46.5   0.9    400   0.1831  0.5
i 3    47.5   0.7    200   0.1831  0
i 3    48.5   0.5    100   0.1831  1
i 3    186    0.2    100   0.0916  0
i 3    186.1  0.2    200   0.0916  0.25
i 3    186.2  0.2    400   0.0916  0.5
i 3    186.3  0.2    800   0.0916  0.75
i 3    186.4  0.2    1600  0.0916  1
//ins  strt  dur  seed   x    clock
i 4    30    3    0.3    2.5  7
i 4    65    5    0.456  9    8.5
i 4    79    6    0.334  7    10
i 4    175   10   0.625  2    7
//ins  strt   dur  freq  car   mod   pan  index  amp   rvb
i 5    61     0.8  4500  3.25  1.1   0    9.7    4     0.09
i 5    61.85  0.8  5040  2.3   2.25  1    8.3    4     0.09
i 5    62     1    6340  3.3   1.35  0    8.2    4     0.09
i 5    62.75  1    2600  3.6   1.26  1    3.2    3.5   0.09
i 5    63.25  1    2750  2.74  1.33  0    2.33   3.25  0.09
i 5    76     1    5000  4     2.23  1    7.5    3     0.5
i 5    77     1.5  6000  5.25  2.76  0    8.9    3     0.5
//ins  strt  dur
i 6    100   3.5
i 6    180   5
//ins  strt  dur  freq  amp      offset
i 8    80    80   93    0.02289  0.03
//ins  strt  dur  seed  x    clock
i 9    120   40   0.3   2.5  60
//ins  strt  dur  time
i 98   0     192  .66
//ins  strt  dur  time  hfdiff
i 99   0     194  6     .2
</CsScore>
</CsoundSynthesizer>
