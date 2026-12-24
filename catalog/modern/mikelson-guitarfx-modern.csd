<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-guitarfx-modern.csd: Guitar and Pedal Board
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 4096, 1, 4096, -1)
Tab4@global:i = ftgen(4, 0, 8192, 7, 0, 4096, 1, 4096, 0)
Tab7@global:i = ftgen(7, 0, 1024, -7, 100, 512, 10000, 512, 100)
Tab8@global:i = ftgen(8, 0, 16384, 9, .5, 1, 0)
Tab10@global:i = ftgen(10, 0, 1024, -7, 722, 256, 722, 256, 266, 256, 266, 256, 722)
Tab11@global:i = ftgen(11, 0, 1024, -7, 1216, 256, 1216, 256, 1292, 256, 1292, 256, 1216)
Tab12@global:i = ftgen(12, 0, 1024, -7, 2433, 256, 2433, 256, 2281, 256, 2281, 256, 2433)
Tab13@global:i = ftgen(13, 0, 1024, -7, 3193, 256, 3193, 256, 3421, 256, 3421, 256, 3193)

// a multi-effects system
// this orchestra is designed as a multi effects unit and mixer.
// it can be used as a guitar simulator using the pluck algorithm or to
// to process existing digital audio files.

// 1. simple sine wave
// 2. pluck
// 3. mono sampler
// 4. noise
// 10. compressor
// 11. tube amp distortion
// 15. wah-wah:well this one basically sucks.
// 16. talk-box
// 20. vibrato
// 21. tremelo
// 22. pitch shifter
// 23. panner
// 30. stereo flanger
// 31. cross feedback flanger
// 35. chorus
// 40. delay
// 45. reverb

// not yet implemented.
// noise gate, *echo chamber, *exciter, *enhancer, *equalizer

// the ones with a star are not yet implemented. those with a . are close.
// apperently it's also about time i learned robin whittle's ZAK opcodes
// since this application is a natural for them.

// initialize effects sends and returns

zakinit 30, 30

// these are for the reverb

gfeed@global:i = 0.5
glp1@global:i = 1 / 10
glp2@global:i = 1 / 23
glp3@global:i = 1 / 41
groll@global:i = 3000

// sound sources

// simple sin wave generator

instr 1

  iamp:i = p4
  fqc:i = p5
  zout:i = p6
  kamp:k = linseg:k(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)

  sin1:a = oscil:a(kamp, fqc, 1)
  zawm sin1, zout

endin

// pluck physical model

instr 2

  iamp:i = p4 * 4
  fqc:i = cpspch(p5)
  zout:i = p8
  kamp:k = linseg:k(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)

  plk:a = pluck(kamp, fqc, fqc, p6, p7)
  zawm plk, zout

endin

// sampler mono

instr 3

  zout:i = p9
  samp:a loscil p4, p5, p6, 440, 1, p7, p8
  zawm samp, zout

endin

// noise

instr 4

  iamp:i = p4
  zout:i = p5
  kamp:k = linseg:k(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)

  rnd1:a = rand:a(kamp)
  filt:a = tone(rnd1, 1000)
  zawm filt, zout

endin

// effects section

// compressor
instr 10

  fqc:i = p4
  itab:i = p5
  pregain:i = p6
  postgain:i = p7
  iinch:i = p8
  ioutch:i = p9

  // find the RMS energy and use a table to rescale the input.

  sig:a = zar(iinch)
  amp:k = rms(sig * pregain, fqc)
  ampn:k = amp / 40000
  kcomp:k = tablei:k(ampn, itab, 1, 0.5)
  acomp:a = kcomp * sig * postgain
  zaw acomp, ioutch

endin

// tube amp

instr 11

  sig:a init 0
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  gaini:i = p4
  gainf:i = p5
  duty:i = p6
  slope:i = p7
  zin:i = p8
  zout:i = p9

  sigin:a = zar(zin)
  old:a = sig
  sig = gaini * sigin / 40000  // Distortion effect using waveshaping
  aclip:a = tablei:a(sig, 5, 1, 0.5)
  aclip = gainf * aclip * 10000

  // tube amplifiers show a shifted duty cycle which i try to emulate with
  // a delay line. the slope bit is just something goofy i thought i would add.

  temp:a delayr 0.1
  del1:a = deltapi((2 - duty * sig) / 1500 + slope * (sig - old) / 300)
  delayw aclip

  zaw del1, zout

endin

// feedbacker

instr 12

  fqc:i = p4
  feedbk:i = p5
  iinch:i = p6
  ioutch:i = p7
  aout:a init 0

  sig:a = zar(iinch)

  aout delayr 1 / fqc
  delayw sig + (1 + feedbk / 10000) * aout

  zaw aout, ioutch

endin

// low pass resonant filter

instr 15

  dur:i = p3
  tab1:i = p4                  // cut-off frequency
  tab2:i = p5                  // resonance
  lpmix:i = p6                 // low-pass signal multiplier
  rzmix:i = p7                 // resonance signal multiplier
  zin:i = p8
  zout:i = p9

  fco:k = oscil:k(1, 1 / dur, tab1)
  fcort:k = sqrt(fco)
  rezo:k = oscil:k(1, 1 / dur, tab2)
  rez:k = rezo * fco / 500

  // amplitude envelope

  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)

  // input to the filter

  axn:a = zar(zin)
  axn = axn / 5

  // 2 pole resonant lowpass filter

  ka1:k = 1000 / rez / fco - 1
  ka2:k = 100000 / fco / fco
  kb:k = 1 + ka1 + ka2
  ay1:a = nlfilt(axn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)
  ay:a = nlfilt(ay1 / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)

  // 4 pole resonant lowpass filter (second verse same as the first!)

  a1lp:k = 1000 / fco - 1
  a2lp:k = 100000 / fco / fco
  blp:k = 1 + a1lp + a2lp
  y1lp:a = nlfilt(axn / blp, (a1lp + 2 * a2lp) / blp, -a2lp / blp, 0, 0, 1)
  ylp:a = nlfilt(y1lp / blp, (a1lp + 2 * a2lp) / blp, -a2lp / blp, 0, 0, 1)

  yrez:a = ay - ylp            // extract the resonance part.
  yrz:a = yrez / fco           // adjust it for fco. my other filter would oscillate
  // for the same number of cycles no matter what the
  // frequency was.  with this one i attempt to make it
  // oscillate the same amount of time no matter what
  // frequency.

  ay2:a = ylp * 10 * lpmix + yrz * 500 * rzmix // you can mix the amount of
  // resonance independently.
  zaw ay2, zout
endin

// talk-box

instr 16

  zin:i = p4
  zout:i = p5

  sweep:k = linseg:k(0.5, 1, 6, 0.5, 0.5, 0.2, 0.4)

  form1:k = oscil:k(1, sweep, 10)
  form2:k = oscil:k(1, sweep, 11)
  form3:k = oscil:k(1, sweep, 12)
  form4:k = oscil:k(1, sweep, 13)

  sig:a = zar(zin)

  res1:a = reson(sig, form1, 100)
  res2:a = reson(sig, form2, 150)
  res3:a = reson(sig, form3, 300)
  res4:a = reson(sig, form4, 500)

  resbal1:a = balance(res1, sig)
  resbal2:a = balance(res2, sig)
  resbal3:a = balance(res3, sig)
  resbal4:a = balance(res4, sig)

  zaw (resbal1 * 25.4 + resbal2 * 22.5 + resbal3 * 9.2 + resbal4 * 7.9) / 40, zout

endin

// vibrato

instr 20

  amp:i = p4 / 1000
  fqc:i = p5
  tab1:i = p6
  imax:i = p7 / 1000
  zinl:i = p8
  zinr:i = p9
  zoutl:i = p10
  zoutr:i = p11

  sigl:a = zar(zinl)
  sigr:a = zar(zinr)

  osc:k = oscil:k(amp, fqc, tab1)

  tmpl:a delayr imax
  outl:a = deltapi(osc + imax / 2)
  delayw sigl

  tmpr:a delayr imax
  outr:a = deltapi(osc + imax / 2)
  delayw sigr

  zaw outl, zoutl
  zaw outr, zoutr
endin

// tremelo

instr 21

  amp:i = p4
  fqc:i = p5
  tab1:i = p6
  zinl:i = p7
  zinr:i = p8
  zoutl:i = p9
  zoutr:i = p10

  sigl:a = zar(zinl)
  sigr:a = zar(zinr)

  osc:k = oscil:k(amp, fqc, tab1)

  outl:a = sigl * (osc + 1)
  outr:a = sigr * (osc + 1)

  zaw outl, zoutl
  zaw outr, zoutr
endin

// pitch shifter

instr 22

  fqc:i = p4
  tab1:i = p5
  fn2:i = p6
  zout:i = p7

  // Amp Timwrp ReSamp Fn1 Beg WinSz RndWin OvrLap Fn2 Mode
  wrp:a, acmp:a sndwarp 1, 1, fqc, tab1, 0, 2000, 400, 10, fn2, 0
  aout:a = balance(wrp, acmp)

  zaw aout, zout
endin

// panner

instr 23

  amp:i = p4
  fqc:i = p5
  tab1:i = p6
  zin:i = p7
  zoutl:i = p8
  zoutr:i = p9

  sig:a = zar(zin)

  osc:k = oscil:k(amp, fqc, tab1)
  panl:k = (osc + 1) / 2
  panr:k = 1 - panl

  outl:a = sig * panl
  outr:a = sig * panr

  zaw outl, zoutl
  zaw outr, zoutr
endin

// stereo flanger

instr 30

  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  rate:i = p4
  depth:i = p5 / 10000
  wave:i = p6
  fdbk:i = p7
  mix:i = p8
  deloff:i = p9 / 10000
  zin:i = p10
  zoutl:i = p11
  zoutr:i = p12
  del1:a init 0
  del2:a init 0

  flngin:a = zar(zin)

  // split the input signal and delay one portion.
  // modulate the delay by about .001 sec. and add the signals together again.
  // feed this back into the signal path again.

  sig1:a = flngin + fdbk * del1
  sig2:a = flngin + fdbk * del2

  osc1:a = oscil:a(depth, rate, wave)
  osc1 = osc1 + depth + deloff / 2

  osc2:a = oscil:a(depth, rate, wave, 0.25)
  osc2 = osc2 + depth + deloff / 2

  temp:a delayr 2 * depth + deloff
  del1 = deltapi(osc1)
  delayw sig1

  temp delayr 2 * depth + deloff
  del2 = deltapi(osc2)
  delayw sig2

  zaw del1, zoutl
  zaw del2, zoutr

endin

// cross feedback flanger

instr 31

  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  rate:i = p4
  depth:i = p5 / 10000
  wave:i = p6
  fdbk:i = p7
  mix:i = p8
  deloff:i = p9 / 10000
  zin:i = p10
  zoutl:i = p11
  zoutr:i = p12
  del1:a init 0
  del2:a init 0

  flngin:a = zar(zin)

  sig1:a = flngin + fdbk * del2
  sig2:a = flngin + fdbk * del1

  osc1:a = oscil:a(depth, rate, wave)
  osc1 = osc1 + depth + deloff / 2

  osc2:a = oscil:a(depth, rate, wave, 0.25)
  osc2 = osc2 + depth + deloff / 2

  temp:a delayr 2 * depth + deloff
  del1 = deltapi(osc1)
  delayw sig1

  temp delayr 2 * depth + deloff
  del2 = deltapi(osc2)
  delayw sig2

  zaw del1, zoutl
  zaw del2, zoutr

endin

// chorus

instr 35

  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  rate:i = p4
  depth:i = p5 / 1000
  wave:i = p6
  mix:i = p7
  deloff:i = p8 / 1000
  zin:i = p9
  zoutl:i = p10
  zoutr:i = p11
  del1:a init 0
  del2:a init 0

  sig1:a = zar(zin)
  sig2:a = zar(zin)

  osc1:a = oscil:a(depth, rate, wave)
  osc1 = osc1 + depth + deloff / 2

  osc2:a = oscil:a(depth, rate, wave, 0.25)
  osc2 = osc2 + depth + deloff / 2

  temp:a delayr 2 * depth + deloff
  del1 = deltapi(osc1)
  delayw sig1

  temp delayr 2 * depth + deloff
  del2 = deltapi(osc2)
  delayw sig2

  zaw del1, zoutl
  zaw del2, zoutr

endin

// delay
instr 40

  time:i = p4
  feedbk:i = p5
  zinl:i = p6
  zinr:i = p7
  zoutl:i = p8
  zoutr:i = p9

  sigl:a = zar(zinl)
  sigr:a = zar(zinr)

  outl:a delayr time
  delayw sigl + feedbk * outl
  outr:a delayr time
  delayw sigr + feedbk * outr

  zaw outl, zoutl
  zaw outr, zoutr
endin

// one of eric lyon's reverb's
// i1 0 dur file skip gain %orig inputdur atk

instr 45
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
  zin1:i = p8
  zin2:i = p9
  zoutl:i = p10
  zoutr:i = p11

  igain:i = p6
  clean:k = linseg:k(0, atk, igain, dur, igain, idk, 0, sust, 0)
  kout:k = linseg:k(1, outsust, 1, decay, 0)
  // ain1,ain2 soundin ifile,iskip
  in1:a = zar(zin1)
  in2:a = zar(zin2)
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

  zaw outl * kout, zoutl
  zaw outr * kout, zoutr

endin

// mixer section
// Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan

// mixer

instr 100

  sig1:a = zar(p4)
  gl1:i = p5 * p6
  gr1:i = p5 * (1 - p6)
  sig2:a = zar(p7)
  gl2:i = p8 * p9
  gr2:i = p8 * (1 - p9)
  sig3:a = zar(p10)
  gl3:i = p11 * p12
  gr3:i = p11 * (1 - p12)
  sig4:a = zar(p13)
  gl4:i = p14 * p15
  gr4:i = p14 * (1 - p15)

  sigl:a = sig1 * gl1 + sig2 * gl2 + sig3 * gl3 + sig4 * gl4
  sigr:a = sig1 * gr1 + sig2 * gr2 + sig3 * gr3 + sig4 * gr4

  outs sigl / 32768, sigr / 32768
  zacl 0, 30

endin
</CsInstruments>
<CsScore>
// A MULTI-EFFECTS SYSTEM
// 1. SIMPLE SINE WAVE
// 2. PLUCK
// 3. MONO SAMPLER
// 4. NOISE
// 10. COMPRESSOR
// 11. TUBE AMP DISTORTION
// 15. wah-wah: this one sucks but the talk-box makes a pretty good wah-wah.
// 16. TALK-BOX
// 20. VIBRATO
// 21. TREMELO
// 22. PITCH SHIFTER
// 23. PANNER
// 30. STEREO FLANGER
// 31. CROSS FEEDBACK FLANGER
// 35. CHORUS
// 40. DELAY
// 45. REVERB

// WAVEFORMS
// SINE WAVE
// TRIANGLE WAVE
// SAMPLE
// f3 0 0 1 "harp.wav" 0 4 0
// TRIANGLE WAVE

// DISTORTION TABLES
// HEAVY DISTORTION
// F5 0 8192 8 -.8 336 -.76 3000 -.7 1520 .7 3000 .76 336 .8
// SLIGHT DISTORTION
// F5 0 8192 8 -.8 336 -.78 800 -.7 5920 .7 800 .78 336 .8
// TUBE DISTORTION
// F5 0 8192 7 -.8 834 -.79 834 -.77 834 -.64 834 -.48 1520 .47 2000 .48 1336 .48
f 5 0 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48

// WAH-WAH

// PITCH SHIFT WINDOW SHAPE (1/2 SINE)

// FORMANTS
// AHH/OOOH

// SAMPLE
//      Sta Dur   Amp   Fqc Table Begin End(n-1) OutCh
// I3   0   21.6  10000 440 3     0     4     74670 1

// SINE WAVE
// i1 0 1 10000 1000
// i1 1 1 10000 500

// PITCH SHIFTER THIS HAS NOT BEEN TESTED.
// Sta Dur Fqc Wave WinFun OutCh
// i19 0  1.6 2   3    8      1

// NOISE
// Sta Dur Amp
// i4 0   4   5000

// WAH-WAH
// Sta Dur Frqc Table InChL InChR OutChL OutChR
// I15 0 1.6  2       7   2       2   3       3

// VIBRATO
// Sta Dur Amp Fqc Table MaxDelay InChL InChR OutChL OutChR
// I20 0 2.5  1   5   1       3       1       1   2       2

// TREMELO
// Sta Dur Amp Fqc Table InChL InChR OutChL OutChR
// I21 0  2.5 .5   5   1    1     1     2      2

// PLAIN PLUCK
//  Sta Dur Amp  Fqc  Func Meth OutCh
i 2 0.0 1.6 4000 7.00 0    1    1
i 2 0.2 1.4 3000 7.05 .    .    .
i 2 0.4 1.2 2600 8.00 .    .    .
i 2 0.6 1.0 3000 8.05 .    .    .
i 2 0.8 0.8 4000 7.00 .    .    .
i 2 1.0 0.6 3000 7.05 .    .    .
i 2 1.2 0.4 2600 8.00 .    .    .
i 2 1.4 0.2 3000 8.05 .    .    .

// MIXER
//    Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 100 0   2   1   4    1   1   4    0   3   2    1   4   2    0

// PLUCK WITH HEAVY DISTORTION
i 2 2.0 1.6 4000 7.00 0 1 1
i 2 2.2 1.4 3000 7.05 . . .
i 2 2.4 1.2 2600 8.00 . . .
i 2 2.6 1.0 3000 8.05 . . .
i 2 2.8 0.8 4000 7.00 . . .
i 2 3.0 0.6 3000 7.05 . . .
i 2 3.2 0.4 2600 8.00 . . .
i 2 3.4 0.2 3000 8.05 . . .

// TUBE AMP
//   Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 11 2   1.6 2       1        1          1          1    2

// MIXER
//    Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 100 2   2   2   1    1   2   1    0   3   2    1   4   2    0

// PLUCK WITH DISTORTION & FLANGING
i 2 4.0 1.6 4000 7.00 0 1 1
i 2 4.2 1.4 3000 7.05 . . .
i 2 4.4 1.2 2600 8.00 . . .
i 2 4.6 1.0 3000 8.05 . . .
i 2 4.8 0.8 4000 7.00 . . .
i 2 5.0 0.6 3000 7.05 . . .
i 2 5.2 0.4 2600 8.00 . . .
i 2 5.4 0.2 3000 8.05 . . .

// TUBE AMP
//   Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 11 4   1.6 2       1        1          1          1    2

// FLANGER
// Sta Dur Rate Depth Wave Feedbk Mix DelayOff InCh OutChL OutChR
// (1-40)
i 30 4 1.61 .5 20 1 .8 1 10 2 3 4

// MIXER
//    Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 100 4   2   3   .5   1   4   .5   0   3   0    1   4   0    0

// DISTORTION & CHORUS
i 2 6.0 1.6 4000 7.00 0 1 1
i 2 6.2 1.4 3000 7.05 . . .
i 2 6.4 1.2 2600 8.00 . . .
i 2 6.6 1.0 3000 8.05 . . .
i 2 6.8 0.8 4000 7.00 . . .
i 2 7.0 0.6 3000 7.05 . . .
i 2 7.2 0.4 2600 8.00 . . .
i 2 7.4 0.2 3000 8.05 . . .

// TUBE AMP
//   Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 11 6   1.6 2       1        1          1          1    2

// CHORUS
// Sta Dur Rate Depth Wave Mix DelayOff InCh OutChL OutChR
// (.1-2)
i 35 6 1.61 1 1 1 1 30 2 3 4

// MIXER
//    Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 100 6   2   3   1    1   4   1    0   3   0    1   4   0    0

// DISTORTION & TALK-BOX
i 2 8.0 1.6 4000 7.07 0 1 1
i 2 8.4 1.2 3000 7.00 . . .
i 2 8.8 .8  2600 9.05 . . .
i 2 9.2 .4  3000 9.00 . . .

// TUBE AMP
//   Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 11 8   1.6 2       1        1          1          1    2

// TALK BOX
//   Sta Dur InCh OutCh
i 16 8   1.6 2    3

// MIXER
//    Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 100 8   2   3   1    1   3   1    0   3   0    1   4   0    0

// DIGITAL DELAY WITH MODERATE DISTORTION
i 2 10.0 1.6 4000 7.07 0 1 1
i 2 10.4 1.2 3000 7.00 . . .
i 2 10.8 .8  2600 9.05 . . .
i 2 11.2 .4  3000 9.00 . . .

// TUBE DISTORTION
f 5 10 8192 7 -.8 834 -.79 834 -.77 834 -.64 834 -.48 1520 .47 2000 .48 1336 .48

// TUBE AMP
//   Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 11 10  1.6 2       1        .2         0          1    2

// DELAY
//   Sta Dur Time Feedbk InChL InChR OutChL OutChR
i 40 10  3   .2   .5     2     2     3      3

// MIXER
//    Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 100 10  3   2   1    1   2   1    0   3   1    1   3   1    0

// COMPRESSION & AUTO PAN
i 2 13.0 1.6 4000 7.07 0 1 1
i 2 13.4 1.2 3000 7.00 . . .
i 2 13.8 .8  2600 9.05 . . .
i 2 14.2 .4  3000 9.00 . . .

// COMPRESSION CURVE
f 6 13 1025 7 1 256 1 256 .1 256 .1 257 .1

// COMPRESSOR
//   Sta Dur RespFrqc Table PreGain PostGain InCh OutCh
i 10 13  1.6 100      6     1       20       1    2

// TUBE DISTORTION
f 5 13 8192 7 -.8 834 -.79 834 -.77 834 -.64 834 -.48 1520 .47 2000 .48 1336 .48

// TUBE AMP
//   Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 11 13  1.6 2       1        .2         0          2    3

// PANNER
//   Sta Dur Amp Fqc Table InCh OutChL OutChR
i 23 13  1.6 1   5   1     3    4      5

// REVERB
//   Sta Dur gain %orig inputdur atk InCh1 InCh2 OutChL OutChR
i 45 13  3   1    .5    1.61     .2  4     5     6      7

// MIXER
//    Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 100 13  3   4   1    1   5   1    0   6   1    1   7   1    0

// REZ FILTER
i 2 16.0 1.6 4000 7.07 0 1 1
i 2 16.4 1.2 3000 7.00 . . .
i 2 16.8 .8  2600 9.05 . . .
i 2 17.2 .4  3000 9.00 . . .

// COMPRESSION CURVE
f 6 16 1025 7 1 256 1 256 .1 256 .1 257 .1

// COMPRESSOR
//   Sta Dur RespFrqc Table PreGain PostGain InCh OutCh
i 10 16  1.6 100      6     1       20       1    2

// TUBE AMP
// TUBE DISTORTION
f 5 16 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
//   Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 11 16  1.6 2       1        .5         .2         2    3

// RESONANT FILTER
// f3=Fco, f4=Rez
f 20 16 8192 -5 10 1024 90 1024 400 2048 300 4096 20
f 21 16 8192 -7 40 1024 60 1024 40 2048 40 4096 30
//   Sta Dur Table1 Table2 LPMix RzMix InCh OutCh
i 15 16  1.6 20     21     1     1     3    4

// MIXER
//    Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 100 16  1.6 4   1    1   4   1    0   6   0    1   7   0    0
</CsScore>
</CsoundSynthesizer>
