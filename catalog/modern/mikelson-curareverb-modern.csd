<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-curareverb-modern.csd: Additive Synth in a Large Room
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // fof
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // fof
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)  // sine
Tab4@global:i = ftgen(4, 0, 1024, 7, 0, 124, 1, 900, 0)  // saw
Tab6@global:i = ftgen(6, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // pulse
Tab10@global:i = ftgen(10, 0, 1024, 21, 1)  // noise
Tab5@global:i = ftgen(5, 0, 8192, 7, -.8, 934, -.79, 934, -.77, 934, -.64, 1034, -.48, 520, .47, 2300, .48, 1536, .48)
Tab11@global:i = ftgen(11, 0, 2048, 10, 1)
Tab25@global:i = ftgen(25, 0, 1024, 7, 1, 511, 1, 2, 0, 511, 0)
Tab13@global:i = ftgen(13, 0, 4096, 10, 100, 10, 0, 0, 0, 5, 0, 0, 3, 0, 0, 1)  // (Organ sound)
Tab14@global:i = ftgen(14, 0, 4096, 10, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 1)  // (Ghostly sound)
Tab15@global:i = ftgen(15, 0, 4096, 10, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // (Weird Tube)
Tab16@global:i = ftgen(16, 0, 4096, 10, 0, 0, 0, 0, 0, 5, 0, 0, 3, 0, 0, 1)  // (Organ sound)

zakinit 30, 30

// F O F

instr 1                                          // ADDIcTIVE Synth!!!

  fun:i = 14
  // ifrq = p5
  // iamp = p4
  frq:i = cpsmidi()
  amp:i = ampmidi(127)
  env:k = linsegr:k(0, 0.02, amp, 0.02, 0)
  sig:a = oscil:a(env, frq * 1.01, fun)
  sig2:a = oscil:a(env, frq * 0.99, fun)
  sig3:a = oscil:a(env, frq, fun)
  zaw (sig + sig2 + sig3) * 0.4, 2               // Reverb
  zaw (sig + sig2 + sig3) * 0.4, 3
  zaw (sig + sig2 + sig3) * 0.4, 20              // Chorus
  zaw (sig + sig2 + sig3) * 0.4, 21              // Distortion

  outs ((sig + sig2 + sig3) * 0.8) / 409600, ((sig + sig2 + sig3) * 0.8) / 409600

endin

instr 10
  note:i = cpspch(p5)
  rvbgain:i = p8
  k2:k = linseg:k(0, p3 * 0.9, 0, p3 * 0.1, 1)   // octaviation coefficient
  a1:a = oscil:a(7, 0.15, 1)                     // Rubato for vibrato
  a3:a = linen:a(a1, (p3 - p3 * 0.05), p3, 0.2)  // delay for vibrato
  a2:a = oscil:a(a3, 5, 1)                       // vibrato
  a5:a = linen:a(1250, p7, p3, (p3 * 0.1))       // amp envelope

  a21:a = line:a(456, p6, 1030)                  // p6: morph-time,0=instant aah
  a5 = linen:a(10000, p7, p3, (p3 * 0.1))        // amp envelope
  a11:a = fof(a5, note + a2, a21 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 10, 1, 2, note, 0, 1)

  a31:a = line:a(4000, p6, 6845)
  a32:a = line:a(2471, p6, 1370)
  a6:a = linen:a(a31, p7, p3, (p3 * 0.1))        // amp envelope
  a12:a = fof(a6, note + a2, a32 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 20, 1, 2, note, 0, 1)

  a41:a = line:a(2813, p6, 3170)
  a42:a = line:a(1650, p6, 1845)
  a7:a = linen:a(a42, p7, p3, (p3 * 0.1))        // amp envelope
  a13:a = fof(a7, note + a2, a41 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 20, 1, 2, note, 0, 1)

  a71:a = line:a(1347, p6, 1726)                 // amp line
  a72:a = line:a(3839, p6, 3797)                 // form line
  a8:a = linen:a(a71, p7, p3, (p3 * 0.1))        // amp envelope
  a14:a = fof(a8, note + a2, a72 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 30, 1, 2, note, 0, 1)

  a51:a = line:a(1, p6, 1250)
  a9:a = linen:a(a51, p7, p3, (p3 * 0.1))        // amp envelope
  a15:a = fof(a5, note + a2, 4177 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 30, 1, 2, note, 0, 1)

  a61:a = line:a(1, p6, 5833)
  a10:a = linen:a(a51, p7, p3, (p3 * 0.1))       // amp envelope
  a16:a = fof(a10, note + a2, 428 * (p4 / 100), k2, 200, 0.003, 0.017, 0.005, 10, 1, 2, note, 0, 1)
  a7 = (a11 + a12 + a13 + a14 + a15 + a16) * p9 / 10
  outs (a7 * p6) / 409600, (a7 * (1 - p6)) / 409600

  zaw (a7 * p6), 2
  zaw (a7 * (1 - p6)), 3
endin

instr 100
  freq:k = p5
  panfrq:i = p6
  randfrq:i = p7
  randamp:i = p8
  yesno:i = p10
  env1:k = linseg:k(5, 5, 10, 5, 100, 5, 10000, 5, 50000)
  env1 = linseg:k(50000, 5, 1000, 5, 100, 5, 10, 5, 5, 5, 1, 5, 1)
  kpitch:k = randh:k(1000, env1, p11)
  pitch2:k = randh:k(1000, env1, p12)
  pitch3:k = randh:k(1000, env1, p13)
  pitch4:k = randh:k(1000, env1, p14)
  anoise:a = randh:a(10000, 5)

  ao:a = oscil:a(10000, kpitch, 11)
  aoo:a = oscil:a(10000, pitch2, 11)
  ooo:a = oscil:a(10000, pitch3, 11)
  oooo:a = oscil:a(10000, pitch4, 11)

  a1:a = oscil:a(ao, 1 / p3, 25)
  a2:a = oscil:a(aoo, 1 / p3, 25)
  a3:a = oscil:a(ooo, 1 / p3, 25)
  a4:a = oscil:a(ooo, 1 / p3, 25)

  outs (a1 + a3 * 0.7 + a4 * 0.4) / 409600, (a2 + a3 * 0.3 + a4 * 0.7) / 409600
  zaw 2 * (a1 + a3 * 0.7 + a4 * 0.4), 2          // ioutch
  zaw 2 * (a2 + a3 * 0.3 + a4 * 0.7), 3
endin

// distortion
instr 3013
  gaini:i = p4                                   // pre gain
  gainf:i = p5                                   // post gain
  duty:i = p6                                    // duty cycle offset
  slope:i = p7                                   // slope offset
  zin:i = p8                                     // input channel
  zout:i = p9                                    // output channel
  sign:a init 0                                  // delayed signal
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick
  sig:a = zar(zin)                               // read input channel
  old:a = sign                                   // save the last signal
  sign = gaini * sig / 60000                     // normalize the signal
  aclip:a = tablei:a(sign, 5, 1, 0.5)            // read the waveshaping table
  aclip = gainf * aclip * 15000                  // re-amplify the signal
  temp:a delayr 0.1                              // amplitude and slope based delay
  aout:a = deltapi((2 - duty * sign) / 1500 + slope * (sign - old) / 300)
  delayw aclip
  zaw aout, zout                                 // write to output channel
endin

// chorus
instr 3035
  rate:i = p4
  depth:i = p5 / 1000
  wave:i = p6
  mix:i = p7
  deloff:i = p8 / 1000
  phase:i = p9
  zin:i = p10
  zout:i = p11
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  sig:a = zar(zin)
  osc1:a = oscil:a(depth, rate, wave, phase)
  osc2:a = osc1 + deloff
  temp:a delayr depth + deloff
  del1:a = deltapi(osc2)
  delayw sig
  aout:a = (del1 * mix + sig) / 2 * amp
  zaw aout, zout
endin

// mixer section
instr 3099
  sig1:a = zar(p4)                               // p4 = ch1 IN
  gl1:i = p5 * p6                                // p5 = ch1 GAIN
  gr1:i = p5 * (1 - p6)                          // p6 = ch1 PAN
  sig2:a = zar(p7)                               // p7 = ch2 IN
  gl2:i = p8 * p9                                // p8 = ch2 GAIN
  gr2:i = p8 * (1 - p9)                          // p9 = ch2 PAN
  sig3:a = zar(p10)                              // p10 = ch3 IN
  gl3:i = p11 * p12                              // p11 = ch3 GAIN
  gr3:i = p11 * (1 - p12)                        // p12 = ch3 PAN
  sig4:a = zar(p13)                              // p13 = ch4 IN
  gl4:i = p14 * p15                              // p14 = ch4 GAIN
  gr4:i = p14 * (1 - p15)                        // p15 = ch4 PAN
  sigl:a = sig1 * gl1 + sig2 * gl2 + sig3 * gl3 + sig4 * gl4
  sigr:a = sig1 * gr1 + sig2 * gr2 + sig3 * gr3 + sig4 * gr4
  outs sigl / 409600, sigr / 409600
  zacl 0, 30
endin

// large room reverb
instr 27

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  decay:i = p6
  dense:i = p7
  dense2:i = p8
  preflt:i = p9
  hpfqc:i = p10
  lpfqc:i = p11
  ioutch:i = p12

  out91:a init 0
  del01:a init 0
  del11:a init 0
  del51:a init 0
  del52:a init 0
  del91:a init 0
  del92:a init 0
  del93:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  // initialize
  sig0:a = zar(iinch)
  flt01:a = butterlp(sig0, preflt)               // pre-filter
  flt02:a = butterhp(0.5 * out91, hpfqc)         // feed-back filter
  flt03:a = butterlp(flt02, lpfqc)               // feed-back filter
  sum01:a = flt01 + 0.5 * dense2 * flt03         // initial mix

  // all-pass 1
  sub01:a = del01 - 0.3 * dense * sum01          // feedforward
  del01 = delay(sum01 + 0.3 * dense * sub01, 0.008 * decay) // feedback

  // all-pass 2
  sub11:a = del11 - 0.3 * dense * sub01          // feedforward
  del11 = delay(sub01 + 0.3 * dense * sub11, 0.012 * decay) // feedback

  del21:a = delay(sub11, 0.004 * decay)          // delay 1
  del41:a = delay(del21, 0.017 * decay)          // delay 2

  // single nested all-pass
  sum51:a = del52 - 0.25 * del51 * dense         // inner feedforward
  out51:a = sum51 - 0.50 * del41 * dense         // outer feedforward
  del51 = delay(del41 + 0.50 * out51 * dense, 0.025 * decay) // outer feedback
  del52 = delay(del51 + 0.25 * sum51 * dense, 0.062 * decay) // inner feedback

  del61:a = delay(out51, 0.031 * decay)          // delay 3
  del81:a = delay(del61, 0.003 * decay)          // delay 4

  // double nested all-pass
  sum91:a = del92 - 0.25 * del91 * dense         // first inner feedforward
  sum92:a = del93 - 0.25 * sum91 * dense         // second inner feedforward
  out91 = sum92 - 0.50 * del81 * dense           // outer feedforward
  del91 = delay(del81 + 0.50 * out91 * dense, 0.120 * decay) // outer feedback
  del92 = delay(del91 + 0.25 * sum91 * dense, 0.076 * decay) // first inner feedback
  del93 = delay(sum91 + 0.25 * sum92 * dense, 0.030 * decay) // second inner feedback

  aout:a = 0.8 * out91 + 0.8 * del61 + 1.5 * del21 // combine outputs

  zaw aout * dclick, ioutch

endin

// output for reverb
instr 90

  dur:i = p3
  igain:i = p4
  iinch:i = p5

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  ain:a = zar(iinch)
  outs (ain * dclik) / 409600, (-ain * dclik) / 409600 // inverting one side makes the sound
endin                                            // seem to come from all around you.

// this may cause some problems with certain
// surround sound systems

// output for reverb
instr 91

  dur:i = p3
  igain:i = p4
  inch1:i = p5
  inch2:i = p6

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  in1:a = zar(inch1)
  in2:a = zar(inch2)
  outs (in1 * dclik) / 409600, (in2 * dclik) / 409600

endin

instr 99
  zacl 0, 10
endin
</CsInstruments>
<CsScore>
// f05 0   1024 7  0 124 1 900 1 1 1 1 1 1 1 1  ;Buzz

// FOR NOISE.......................

// FOR ORGAN.......................

// TUBE AMP
//     STA DUR PREGAIN POSTGAIN DUTYOFFSET SLOPESHIFT INCH OUTCH
i 3013 7   80  1       .5       .5         1          21   22

// CHORUS
//       sta  dur  rate   depth   wave  mix  delay  phase  inch  outch
// (.1-4)
i 3035 3 80 .8 4 1 1 25 0   20 23
i 3035 3 80 .8 4 1 1 20 .25 20 24

// Dist/Chorus MIXER
//     STA DUR CH1 GAIN PAN /CH2 GAIN PAN /CH3 GAIN PAN /CH4 GAIN PAN
i 3099 0   80  23  1    1   24   1    0   22   1    1   22   1    0

//  ///Serial Path STA DUR  OUT1 to IN2   OUT2 to IN3
//  ///i 333          0   80 22      20    23      2

// LARGE ROOM REVERB
//   STA DUR  AMP INCH DECAY DENSTY1 DENSTY2 PREFILT HIPASS LOPASS OUTCH
i 27 0.0 80.0 .8  2    5.50  .90     1.7     10000   5100   200    4
i 27 0.0 80.0 .8  3    5.52  .92     1.8     10100   5000   210    5

// I27  20.0  80.0  .3   2     1.50   .80      1.4      10000    5100    200    4
// I27  20.0  80.0  .3   3     1.52   .82      1.5      10100    5000    210    5

// REVERB MIXER
//   STA DUR  AMP INCH1 INCH2
i 91 0   80.0 1   4     5

// CLEAR ZAK
//     STA  DUR
i 99 0.0 80.0

t 0 60 4 50 5 40 7 30 12 60

// DOTS
// P1       p2      p3   p4        p5       p6      p7         p8      p9    p10
// instr      strt    dur  envamp    kfreq   ipanfrq  randfrq    randamp   krev  kyesno

// I100        0       40   1800      1000    10       300        20000     0     0   6

// F O F

//    strt  dur  form   pitch               p6: Pan    p7; Amp attack P8;reverb p9: amp

i 10 0 4.0 60 7.05 11 .1 2 1  // 1
i 10 0 6.0 65 8.00 11 .5 2 2  // 2
i 10 0 5.0 70 8.05 11 .9 2 3  // 3

i 10 4 3 60 7.06 7.10 .1 .8 1  // 1

i 10 5 8 70 8.03 13 .9 .9 3  // 3

i 10 6 2.0 65 8.01 11   .5 .5 2  // 2
i 10 7 2   60 7.08 7.10 .1 .8 1  // 1

i 10 8 5.0 65 8.00 11 .5 .5 2  // 2

i 10 9 4 60 7.07 7.10 .1 .8 1  // 1

// Doubling

i 10 0 4.0 63 7.05 11 .2 2 2  // 1
i 10 0 6.0 68 8.00 11 .6 2 2  // 2
i 10 0 5.0 73 8.05 11 .8 2 2  // 3

i 10 4 3 63 7.06 7.10 .2 .85 .  // 1

i 10 5 8 73 8.03 13 .8 .95 .  // 3

i 10 6 2.0 68 8.01 11   .6 .55 2  // 2
i 10 7 2   63 7.08 7.10 .2 .85 .  // 1

i 10 8 5.0 68 8.00 11 .6 .55 2  // 2

i 10 9 4 63 7.07 7.10 .2 .85 .  // 1
</CsScore>
</CsoundSynthesizer>
