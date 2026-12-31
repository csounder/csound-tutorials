<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-mikelson-valentine-modern.csd: Valentine
// Hans Mikelson. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 4096, 1, 4096, -1)  // Triangle Wave 1
Tab3@global:i = ftgen(3, 0, 1024, -7, 0, 1024, 1)  // UpSaw/FadeIn/PanRL
Tab4@global:i = ftgen(4, 0, 1024, -7, 0, 512, 1, 512, 0)  // Tri/Pan RLR/Fade In&Out
Tab5@global:i = ftgen(5, 0, 1024, -7, 1, 1024, 0)  // DnSaw/FadeOut/PanLR
Tab6@global:i = ftgen(6, 0, 1024, -7, 1, 1024, 1)  // Const1/PanL
Tab7@global:i = ftgen(7, 0, 1024, -7, .5, 1024, .5)  // Const.5/PanC
Tab8@global:i = ftgen(8, 0, 1024, -7, 0, 1024, 0)  // Const0/PanR
Tab9@global:i = ftgen(9, 0, 1024, -7, 0, 256, 1, 768, 1)  // Voice Amp
Tab10@global:i = ftgen(10, 0, 1024, -7, .5, 256, .2, 768, .8)  // Voice Pan CRL
Tab11@global:i = ftgen(11, 0, 1024, -7, .5, 256, .8, 768, .2)  // Voice Pan CLR
Tab40@global:i = ftgen(40, 0, 1024, -7, 0, 512, 0, 256, 1, 256, 0)
Tab41@global:i = ftgen(41, 0, 1024, -7, 0, 128, 1, 384, 0, 512, 0)
Tab44@global:i = ftgen(44, 0, 1024, -7, 0, 356, 0, 64, 1, 64, 0, 604, 0)
Tab45@global:i = ftgen(45, 0, 1024, -7, 0, 64, 1, 80, .7, 64, 0, 816, 0)
Tab48@global:i = ftgen(48, 0, 16384, 10, 1, .3, .1, 0, .05, 0, .1)
Tab50@global:i = ftgen(50, 0, 1024, -7, 4000, 341, 2000, 341, 4000, 342, 2000)  // Fco
Tab51@global:i = ftgen(51, 0, 1024, -7, 1000, 341, 3000, 341, 1000, 342, 3000)  // Fco
Tab52@global:i = ftgen(52, 0, 1024, -7, 2, 1024, 2)  // Rez
Tab53@global:i = ftgen(53, 0, 1024, 7, 0, 128, 1, 224, .9, 640, .9, 64, 0)  // Amp

// Song 1

zakinit 30, 30

// Waveguide Pluck
instr 2

  iamp:i = p4
  fqc:i = cpspch(p5)                                // Convert to frequency
  tab1:i = p6                                       // Initial table
  meth:i = p7                                       // Decay method
  ioutch:i = p8                                     // Output channel
  sus:i = p9
  p3 = p3 + sus

  kamp:k = linseg:k(0, 0.02, 1, p3 - 0.07, 1, 0.05, 0) // Amplitude

  plk:a = pluck(iamp, fqc, fqc, tab1, meth)         // Pluck waveguide model
  zawm plk * kamp, ioutch                           // Write to output
endin

// LFO
instr 7
  amp:i = p4
  fqc:i = p5
  tab1:i = p6
  phase:i = p7
  offset:i = p8
  iout:i = p9

  koscil:k = oscil:k(amp, fqc, tab1, phase)         // Table oscillator
  kout:k = koscil + offset

  zkw kout, iout                                    // Send to output channel

endin

// Bass Synth
instr 20

  dur:i = p3
  iamp:i = p4 / 10
  fqc:i = cpspch(p5)
  ifco:i = p6
  irez:i = p7
  band:i = p8
  ioutch:i = p9
  fqcadj:i = 0.149659863 * sr

  kamp:k = linseg:k(0, 0.005, iamp, 0.1, 0.6 * iamp, dur - 0.13, 0.5 * iamp, 0.02, 0)
  kfco:k = linseg:k(0.2 * ifco, 0.005, ifco, 0.1, 0.3 * ifco, dur - 0.13, 0.2 * ifco, 0.02, 0.2 * ifco)
  krez:k = linseg:k(irez / 2, 0.8 * dur, irez, 0.2 * dur, irez / 2)

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)          // Avoid aliasing
  pulse3:a = buzz(1, fqc, sr / 2 / fqc, 1)
  pulse2:a = delay(pulse3, 1 / fqc / 2)
  vpw:a = pulse1 - pulse2                           // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)
  tri:a = integ:a(pwmdc)
  axn:a = butterhp(tri, 10)                         // remove DC offset caused by integ

  // Resonant Lowpass Filter (4 Pole)
  kc:k = fqcadj / kfco
  rez2:k = krez / (1 + exp(kfco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb/1000, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  zaw kamp * ayn*1000, ioutch                  // nlfilt clips at full scale inside, so it runs 1000 times softer
endin

// Female Ahh
instr 30
  dur:i = p3
  ifq:i = cpspch(p4)
  ioutch:i = p6
  bendtab:i = p7

  k1:k = oscil:k(2, 3, 1)                           // vibrato
  bend:k = oscili:k(1, 1 / dur, bendtab)
  k2:k = linseg:k(0.5, 0.02, 0, dur - 0.04, 0, 0.02, 0.5) // octaviation coefficient
  amp:k = linseg:k(0, 0.14, 1, 0.5 * p3 - 0.12, 0.6, 0.5 * p3 - 0.12, 1, 0.1, 0)
  fqc:k = ifq * bend + k1

  // koct                      iolaps  ifnb
  // xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
  // Base amplitude of 20000

  a1:a = fof(371, fqc, 564, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a2:a = fof(186, fqc, 1156, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a3:a = fof(113, fqc, 1748, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a4:a = fof(117, fqc, 3552, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a5:a = fof(103, fqc, 4116, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a6:a = fof(51, fqc, 2340, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a7:a = fof(58, fqc, 2932, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a8:a = fof(53, fqc, 7641, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a9:a = fof(56, fqc, 8205, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)

  bal1:a = p5 * .0114

  a10:a = balance((a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 / 2 + a9 / 2), bal1)

  anoise:a = rand:a(1000 * amp)
  a12:a = reson(anoise, 1156, 150)
  a13:a = reson(anoise, 3778, 175)
  a14:a = reson(anoise, 8177, 390)
  a15:a = reson(anoise, 10000, 250)

  a20:a = balance((a12 + a13 + a14 + a15 / 2), a10 / 8)

  aout:a = (a10 + a20) * amp
  zaw aout, ioutch

endin

// Male Ahh
instr 31
  dur:i = p3
  ifq:i = cpspch(p4)
  ioutch:i = p6
  bendtab:i = p7

  k1:k = oscil:k(2, 3, 1)                           // vibrato
  bend:k = oscili:k(1, 1 / dur, bendtab)
  k2:k = linseg:k(0.5, 0.02, 0, dur - 0.04, 0, 0.02, 0.5) // octaviation coefficient
  amp:k = linseg:k(0, 0.14, 1, 0.5 * p3 - 0.12, 0.6, 0.5 * p3 - 0.12, 1, 0.1, 0)
  fqc:k = ifq * bend + k1

  // koct                      iolaps  ifnb
  // xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
  // Base amplitude of 20000

  a1:a = fof(303, fqc, 630, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a2:a = fof(220, fqc, 1145, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a3:a = fof(129, fqc, 2462, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a4:a = fof(129, fqc, 3121, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a5:a = fof(107, fqc, 3608, k2, 200, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)

  bal1:a = p5 * .0114

  a10:a = balance(a1 + a2 + a3 + a4 + a5, bal1)

  anoise:a = rand:a(1000 * amp)
  a12:a = reson(anoise, 658, 150)
  a13:a = reson(anoise, 3264, 175)
  a14:a = reson(anoise, 5641, 390)

  a20:a = balance(a12 + a13 + a14, bal1 * 0.05)

  aout:a = (a10 + a20) * amp
  zaw aout, ioutch

endin

// Lorenz Attractor
instr 8

  amp:i = p4 / 40
  kx:k init p5
  ky:k init p6
  kz:k init p7
  is:i = p8
  ir:i = p9
  ib:i = p10
  ih:i = p11 / kr * 1.2
  ioutch:i = p12
  offset:i = p13

  xnew:k = kx + ih * is * (ky - kx)
  ynew:k = ky + ih * (-kx * kz + ir * kx - ky)
  znew:k = kz + ih * (kx * ky - ib * kz)

  kx = xnew
  ky = ynew
  kz = znew

  // printk   .5, kx
  // printk   .5, ky
  // printk   .5, kz

  zkw kx * amp + offset, ioutch
endin

// Chorus
instr 35

  mixch:i = p4                                      // Mix of chorused signal
  mix:i = 1 - mixch                                 // Mix of direct signal
  zin:i = p5                                        // Input channel
  zout:i = p6                                       // Output channel
  kin:i = p7                                        // Input K Channel

  sig:a = zar(zin)                                  // Read input channel
  insig:k = zkr(kin)                                // Read K Input

  del1:a = vdelay(sig, insig, 100)                  // Variable delay tap
  aout:a = del1 * mixch + sig * mix                 // Mix direct and chorused signals

  // aout     =       kinsig*500
  zaw aout, zout                                    // Write to output channel

endin

// Breath
instr 41

  dur:i = p3
  amp:i = p4
  irate:i = p5
  wave1:i = p6
  wave2:i = p7
  amptab:i = p8

  adel1:a init 0
  adel2:a init 0

  krate:k = oscili:k(1, 1 / dur, irate)
  amp1:k = oscili:k(1, krate, wave1)
  amp2:k = oscili:k(1, krate, wave2)
  amp3:k = oscili:k(1, 1 / dur, amptab)

  osc1:k = oscil:k(20, 0.5, 1)
  osc2:k = oscil:k(20, 0.5, 1, 0.25)

  kdel1:k = osc1 + 21
  kdel2:k = osc2 + 21

  anoise:a = rand:a(amp / 10)

  a1:a = reson(anoise, 747, 200)
  a2:a = reson(anoise, 1403, 500)
  a3:a = reson(anoise, 3221, 500)
  a4:a = reson(anoise, 5526, 600)

  a5:a = reson(anoise, 300, 50)
  a6:a = reson(anoise, 730, 100)
  a7:a = reson(anoise, 1360, 150)
  a8:a = reson(anoise, 3135, 300)

  out1:a = amp1 * (5 * a1 + 4 * a2 + 2 * a3 + a4) * amp3
  out2:a = amp2 * (a5 + 2 * a6 + 4 * a7 + 4 * a8) * amp3

  adel1 = delay(out1, 0.15)
  adel2 = delay(out2, 0.15)

  outs adel1 - 0.5 * adel2, adel2 - 0.5 * adel1

endin

// Heartbeat
instr 42

  dur:i = p3
  amp:i = p4
  irate:i = p5
  shape:i = p6
  wave1:i = p7
  wave2:i = p8
  amptab:i = p9

  del1:a init 0
  del2:a init 0

  krate:k = oscili:k(1, 1 / dur, irate)
  amp1:k = oscili:k(1, krate, wave1)
  amp2:k = oscili:k(1, krate, wave2)
  amp3:k = oscili:k(1, 1 / dur, amptab)

  sig:a = oscil:a(1, 78, shape)

  filt1:a = butterlp(sig * amp1 * amp3, 200)
  filt2:a = butterlp(sig * amp2 * amp3, 150)
  out1:a = butterhp(filt1, 100)
  out2:a = butterhp(filt2, 75)

  outs out1 *.16, out2 *.205

endin

// String Pad (Band Limited Impulse Train)
instr 50

  p3 = p3 + 0.2
  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5)
  ampenv:i = p6
  fcotab:i = p7
  reztab:i = p8
  ioutch:i = p9
  band:i = 0

  kamp:k = linseg:k(0, 0.5, iamp, dur - 0.7, iamp, 0.2, 0)
  fco:k = oscili:k(1, 1 / (p3), fcotab)
  rez:k = oscili:k(1, 1 / (p3), reztab)
  fqcadj:i = 0.149659863 * sr
  lfo1:k = oscili:k(0.1, 1.5, 1)
  lfo2:k = oscili:k(0.1, 1.5, 1, 0.21)
  lfo3:k = oscili:k(0.1, 1.5, 1, 0.43)

  fco = oscil:k(1, 1 / dur, fcotab)
  rez = oscil:k(1, 1 / dur, reztab)

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)          // Avoid aliasing
  pulse3:a = buzz(1, fqc, sr / 2 / fqc, 1)
  pulse2:a = vdelay(pulse3, 1000 / fqc / (lfo1 + 1) / 2, 1000 / fqc)
  vpw1:a = pulse1 - pulse2                          // two inverted pulses at variable distance
  pwmdc1:a = integ:a(vpw1)

  pulse4:a = buzz(1, fqc * 0.995, sr / 2 / fqc, 1)  // Avoid aliasing
  pulse6:a = buzz(1, fqc * 0.995, sr / 2 / fqc, 1)
  pulse5:a = vdelay(pulse6, 1000 / fqc / (lfo2 + 1) / 2 * 0.995, 1000 / fqc)
  vpw2:a = delay(pulse4 - pulse5, 0.05)             // two inverted pulses at variable distance
  pwmdc2:a = integ:a(vpw2)

  pulse7:a = buzz(1, fqc * 0.997, sr / 2 / fqc, 1)  // Avoid aliasing
  pulse9:a = buzz(1, fqc * 0.997, sr / 2 / fqc, 1)
  pulse8:a = vdelay(pulse6, 1000 / fqc / (lfo2 + 1) / 2 * 0.997, 1000 / fqc)
  vpw3:a = delay(pulse7 - pulse8, 0.02)             // two inverted pulses at variable distance
  pwmdc3:a = integ:a(vpw3)

  axn:a = pwmdc1 + pwmdc2 + pwmdc3

  // Resonant Lowpass Filter (4 Pole)
  kc:k = fqcadj / fco
  rez2:k = rez / (1 + exp(fco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb/1000, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  zawm kamp * yn2*1000, ioutch                 // nlfilt clips at full scale inside, so it runs 1000 times softer
endin

// Flute Instrument based on Perry Cook's Slide Flute
instr 60

  flute1:a init 0
  ifqc:i = cpspch(p5)
  press:i = 0.9                                     // p6
  ibreath:i = 0.01                                  // p7
  feedbk1:i = 0.4                                   // p8
  feedbk2:i = 0.4                                   // p9
  bendtab:i = p6
  ioutch:i = p7
  accnt:i = p8
  kbreath:k = linseg:k(0, 0.005, 0.4 * accnt, 0.2, 0, p3 - 0.205, 0)

  env1:k = linseg:k(0, 0.01, accnt * 1.4 * press, 0.1, press, p3 - 0.17, press, 0.06, 0)
  // Flow setup
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0) // Flow must be about 1 or it will blow up
  envibr:k = linseg:k(0, 0.5, 0, 0.5, 1, p3 - 1, 1) // Vibrato envelope
  vbrate:k = oscil:k(1, 1, 1)
  kvibr:k = oscil:k(0.02 * envibr, 5 + vbrate, 1)   // Low frequency vibrato
  bend:k = oscil:k(1, 1 / p3, bendtab)

  rnd0:a = rand:a(p4)
  rnd1:a = reson(rnd0, 1230, 200)
  rnd2:a = reson(rnd0, 3202, 1000)
  rnd3:a = reson(rnd0, 6402, 2000)

  bal1:a = env1
  flow1:a = balance(rnd1 + rnd2 + rnd3, bal1 + kvibr) // Noise is used to simulate breath sound.
  sum1:a = ibreath * flow1 + env1 + kvibr           // Add flow, noise and vibrato.
  sum2:a = sum1 + flute1 * feedbk1                  // Add above to scaled feedback.
  afqc:a = 1 / ifqc / bend - sum1 / 20000 - 4 / sr + ifqc / bend / 5000000 // Find delay length.

  temp1:a delayr 1 / ifqc / 2                       // The embouchoure delay should
  ax:a = deltapi(afqc / 2)                          // be about 1/2 the bore delay.
  delayw sum2

  poly:a = ax - ax * ax * ax                        // A polynomial is used to adjust
  sum3:a = poly + flute1 * feedbk2                  // the feedback.

  fco:k = linseg:k(4000, 0.1, 1000, 0.1, 2400, p3 - 0.2, 2000)
  value:a = tone(sum3, fco)

  // Bore, the bore length determines pitch.  Shorter is higher pitch.
  temp2:a delayr 1 / ifqc
  flute1 = deltapi(afqc)
  delayw value

  hpenv:k = linseg:k(600, 0.3, 20, p3 - 0.3, 20)
  aout:a = butterhp(value, hpenv)

  zaw (aout + kbreath * (rnd2 + rnd3) / 9.155) * p4 * env2, ioutch

endin

// Mixer
instr 100

  dur:i = p3
  amp:i = p4
  nach:i = p5
  ipan:i = p6
  ifader:i = p7
  ioutch:i = p8

  sig1:a = zar(nach)                                // Read input channel 1

  kfader:k = oscil:k(1, 1 / dur, ifader)
  panner:k = oscil:k(1, 1 / dur, ipan)

  gl1:k = kfader * sqrt(panner)                     // Left gain
  gr1:k = kfader * sqrt(1 - panner)                 // Right gain

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.002, amp, 0.002, 0) // Declick

  sigl:a = sig1 * gl1                               // Scale and sum
  sigr:a = sig1 * gr1

  outs dclick * sigl, dclick * sigr                 // Output stereo pair
  zaw dclick * kfader * sig1, ioutch                // Output postfader

endin

// Large Room Reverb
instr 105

  dur:i = p3
  amp:i = p4
  inch1:i = p5
  gain1:i = p6
  inch2:i = p7
  gain2:i = p8
  inch3:i = p9
  gain3:i = p10

  out91:a init 0
  del01:a init 0
  del11:a init 0
  del51:a init 0
  del52:a init 0
  del91:a init 0
  del92:a init 0
  del93:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  in1:a = zar(inch1)
  in2:a = zar(inch2)
  in3:a = zar(inch3)
  sig0:a = gain1 * in1 + gain2 * in2 + gain3 * in3

  flt01:a = butterlp(sig0, 4000)                    // Pre-Filter
  flt02:a = butterbp(0.8 * out91, 1000, 500)        // Feed-Back Filter
  sum01:a = flt01 + 0.5 * flt02                     // Initial Mix

  // All-Pass 1
  sub01:a = del01 - 0.3 * sum01
  del01 = delay(sum01 + 0.3 * sub01, 0.008)

  // All-Pass 2
  sub11:a = del11 - 0.3 * sub01
  del11 = delay(sub01 + 0.3 * sub11, 0.012)

  // Delay 1
  del21:a = delay(sub11, 0.004)

  // Out 1
  out31:a = 1.5 * del21

  // Delay 2
  del41:a = delay(del21, 0.017)

  // Single Nested All-Pass
  sum51:a = del52 - 0.25 * del51
  out51:a = sum51 - 0.5 * del41
  del52 = delay(del51 + 0.25 * sum51, 0.062)      // innermost delay first: the order keeps the nest a true all-pass, so the room stays stable
  del51 = delay(del41 + 0.5 * out51, 0.025)

  // Delay 3
  del61:a = delay(out51, 0.031)

  // Out 2
  out71:a = 0.8 * del61

  // Delay 4
  del81:a = delay(del61, 0.003)

  // Double Nested All-Pass
  sum91:a = del92 - 0.25 * del91
  sum92:a = del93 - 0.25 * sum91
  out91 = sum92 - 0.5 * del81
  del93 = delay(sum91 + 0.25 * sum92, 0.030)      // innermost delay first: the order keeps the nest a true all-pass, so the room stays stable
  del92 = delay(del91 + 0.25 * sum91, 0.076)
  del91 = delay(del81 + 0.5 * out91, 0.120)

  aout:a = 0.8 * out91 + out71 + out31

  outs aout * dclick, -aout * dclick

endin

// Clear audio & control channels
instr 110

  zacl 0, 30                                        // Clear audio channels 0 to 30
  zkcl 0, 30                                        // Clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// Valentine's Day
// by Hans Mikelson 1998
//   Sta   Dur
// a0 0     132.8  ; advance
// a0 86.8  140    ; advance
// a0 106.0  140    ; advance

// Sine Wave

// Mixer Tables
// 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5

// Em Arpeggio Intro (10.0-29.2)
//  Sta  Dur Amp     Fqc  Func Meth OutCh Sus
i 2 10.0 0.2 .366    7.04 0    1    1     1.4
i 2 +    .   .273    7.09 .    .    .     <
i 2 .    .   .237    8.04 .    .    .     <
i 2 .    .   .273    8.09 .    .    .     <
i 2 .    .   .366    7.04 .    .    .     <
i 2 .    .   .273    7.09 .    .    .     <
i 2 .    .   .237    8.04 .    .    .     <
i 2 .    .   .273    8.09 .    .    .     0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// D
i 2 . . .366    7.09 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.02 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.09 . . . 0.0
// D
i 2 . . .366    7.02 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.02 . . . 0.0
// C
i 2 . . .366    7.00 0 1 1 1.4
i 2 . . .273    7.04 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.00 . . . <
i 2 . . .273    7.07 . . . 0.0
// C
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.00 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    7.04 . . . 0.0
// Verse 1
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// D
i 2 . . .366    7.09 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.02 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.09 . . . 0.0
// D
i 2 . . .366    7.02 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.02 . . . 0.0
// C
i 2 . . .366    7.00 0 1 1 1.4
i 2 . . .273    7.04 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.00 . . . <
i 2 . . .273    7.07 . . . 0.0
// C
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.00 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    7.04 . . . 0.0
// D
i 2 . . .366    7.09 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.02 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.09 . . . 0.0
// D
i 2 . . .366    7.02 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.02 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Verse 2
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// D
i 2 . . .366    7.09 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.02 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.09 . . . 0.0
// D
i 2 . . .366    7.02 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.02 . . . 0.0
// C
i 2 . . .366    7.00 0 1 1 1.4
i 2 . . .273    7.04 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.00 . . . <
i 2 . . .273    7.07 . . . 0.0
// C
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.00 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    7.04 . . . 0.0
// D
i 2 . . .366    7.09 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.02 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.09 . . . 0.0
// D
i 2 . . .366    7.02 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.02 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Chorus
// D
i 2 80.4 .025 .273    7.09 0 1 1 3.175
i 2 +    .    .273    7.06 . . . <
i 2 .    .    .237    6.09 . . . <
i 2 .    .    .273    7.02 . . . <
i 2 .    .    .366    7.09 . . . <
i 2 .    .    .237    8.02 . . . 3.05
// Em
i 2 83.6 . .273    7.04 0 1 1 3.175
i 2 +    . .273    7.11 . . . <
i 2 .    . .237    8.07 . . . <
i 2 .    . .273    8.04 . . . <
i 2 .    . .366    7.09 . . . <
i 2 .    . .191    6.11 . . . 3.05
// D
i 2 86.8 .025 .273    7.09 0 1 1 3.175
i 2 +    .    .273    7.06 . . . <
i 2 .    .    .237    8.09 . . . <
i 2 .    .    .273    7.02 . . . <
i 2 .    .    .182    6.09 . . . <
i 2 .    .    .237    8.02 . . . 3.05
// Em
i 2 90.0 . .273    7.04 0 1 1 3.175
i 2 +    . .228    7.11 . . . <
i 2 .    . .237    8.07 . . . <
i 2 .    . .366    7.09 . . . <
i 2 .    . .237    8.11 . . . <
i 2 .    . .273    8.04 . . . 3.05
// D
i 2 93.2 .025 .273    7.09 0 1 1 3.175
i 2 +    .    .228    7.06 . . . <
i 2 .    .    .237    8.09 . . . <
i 2 .    .    .228    7.02 . . . <
i 2 .    .    .273    7.09 . . . <
i 2 .    .    .191    8.02 . . . 3.05
// Em
i 2 96.4 . .273    7.04 0 1 1 3.175
i 2 +    . .228    7.11 . . . <
i 2 .    . .237    8.07 . . . <
i 2 .    . .273    8.04 . . . <
i 2 .    . .228    7.09 . . . <
i 2 .    . .191    8.11 . . . 3.05
// Em
i 2 99.6 . .273    7.04 0 1 1 1.575
i 2 +    . .228    7.11 . . . <
i 2 .    . .237    8.07 . . . <
i 2 .    . .273    7.09 . . . <
i 2 .    . .237    8.11 . . . <
i 2 .    . .182    8.04 . . . 1.45
// D
i 2 101.2 .025 .273    7.09 0 1 1 0.775
i 2 +     .    .228    7.06 . . . <
i 2 .     .    .237    8.09 . . . <
i 2 .     .    .228    7.02 . . . <
i 2 .     .    .273    8.06 . . . <
i 2 .     .    .191    6.09 . . . 0.65
// C
i 2 102.0 .025 .273    7.07 0 1 1 0.775
i 2 +     .    .228    7.04 . . . <
i 2 .     .    .237    8.07 . . . <
i 2 .     .    .228    7.00 . . . <
i 2 .     .    .237    8.00 . . . <
i 2 .     .    .182    6.07 . . . 0.65
// B7
i 2 102.8 . .273    7.03 0 1 1 3.175
i 2 +     . .228    6.11 . . . <
i 2 .     . .237    8.06 . . . <
i 2 .     . .273    7.09 . . . <
i 2 .     . .237    8.11 . . . <
i 2 .     . .228    8.03 . . . 3.05
// Verse 3
// Em
i 2 106 .2 .366    7.04 0 1 1 1.4
i 2 +   .  .273    7.09 . . . <
i 2 .   .  .237    8.04 . . . <
i 2 .   .  .273    8.09 . . . <
i 2 .   .  .366    7.04 . . . <
i 2 .   .  .273    7.09 . . . <
i 2 .   .  .237    8.04 . . . <
i 2 .   .  .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// D
i 2 . . .366    7.09 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.02 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.09 . . . 0.0
// D
i 2 . . .366    7.02 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.02 . . . 0.0
// C
i 2 . . .366    7.00 0 1 1 1.4
i 2 . . .273    7.04 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.00 . . . <
i 2 . . .273    7.07 . . . 0.0
// C
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.00 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    7.04 . . . 0.0
// D
i 2 . . .366    7.09 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.02 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.09 . . . 0.0
// D
i 2 . . .366    7.02 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.02 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Verse 4 Fade Out
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.11 0 1 1 1.4
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    8.04 . . . 0.0
// D
i 2 . . .366    7.09 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.02 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.09 . . . 0.0
// D
i 2 . . .366    7.02 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.02 . . . 0.0
// C
i 2 . . .366    7.00 0 1 1 1.4
i 2 . . .273    7.04 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.00 . . . <
i 2 . . .273    7.07 . . . 0.0
// C
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.00 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.07 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    7.04 . . . 0.0
// D
i 2 . . .366    7.09 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.02 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.09 . . . 0.0
// D
i 2 . . .366    7.02 0 1 1 1.4
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.09 . . . <
i 2 . . .273    7.00 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.06 . . . <
i 2 . . .237    8.02 . . . <
i 2 . . .273    7.02 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . <
i 2 . . .366    7.04 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.04 . . . <
i 2 . . .273    8.09 . . . 0.0
// Em
i 2 . . .366    7.04 0 1 1 1.4
i 2 . . .273    7.11 . . . <
i 2 . . .237    8.07 . . . <
i 2 . . .273    8.04 . . . <
i 2 . . .366    7.09 . . . <
i 2 . . .273    7.09 . . . <
i 2 . . .237    8.11 . . . <
i 2 . . .273    8.04 . . . 0.0

// Lorenz Oscillator for Chorus
//  Sta Dur Amp X    Y    Z    S  R  B     h(rate) OutKCh Offset
i 8 10  157.4 2.5 7.8  1.1  33.4 10 28 2.667 1       1      25
i 8 10  157.4 2.5 14.1 20.7 26.6 10 28 2.667 1       2      26
// Guitar Chorus
//   Sta Dur Mix InCh OutCh InKCh
i 35 10  157.4 .5  1    2     1
i 35 10  157.4 .5  1    3     2
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta   Dur  Amp Ch Pan Fader OutCh
i 100 10    6.4  .5  2  6   3     20
i 100 10    6.4  .5  3  8   3     .
i 100 16.4  64.0 .5  2  6   6     .
i 100 16.4  64.0 .5  3  8   6     .
i 100 80.4  25.6 .5  2  6   6     .
i 100 80.4  25.6 .5  3  8   6     .
i 100 106   25.6 .5  2  6   6     .
i 100 106   25.6 .5  3  8   6     .
i 100 131.6 25.6 .5  2  6   5     .
i 100 131.6 25.6 .5  3  8   5     .

// Bass
//   Sta  Dur Amp     Pitch Fco Rez Band OutCh
i 20 29.2 2.8 .16     6.04  400 3   0    4
i 20 +    0.4 .205    6.07  600 .   .    .
i 20 .    3.2 .16     6.04  400 .   .    .
i 20 .    2.8 .205    6.04  400 .   .    .
i 20 .    0.4 .205    6.07  600 .   .    .
i 20 .    3.2 .16     6.04  400 .   .    .
i 20 .    2.4 .16     6.02  400 .   .    .
i 20 .    0.4 .16     6.07  600 3.5 .1   .
i 20 .    0.4 .205    6.09  700 3   0    .
i 20 .    2.4 .16     6.00  400 3   0    .
i 20 .    0.4 .217    7.00  800 3.5 .1   .
i 20 .    0.4 .16     6.00  700 3   0    .
i 20 .    2.4 .16     6.02  400 .   .    .
i 20 .    0.4 .16     6.07  600 3.5 .1   .
i 20 .    0.4 .205    6.09  700 3   0    .
i 20 .    3.2 .16     6.04  400 .   .    .
//   Sta  Dur Amp     Pitch Fco Rez Band OutCh
i 20 54.8 2.8 .16     6.04  400 3   0    4
i 20 +    0.4 .205    6.07  600 .   .    .
i 20 .    3.2 .16     6.04  400 .   .    .
i 20 .    2.8 .205    6.04  400 .   .    .
i 20 .    0.4 .205    6.07  600 .   .    .
i 20 .    3.2 .16     6.04  400 .   .    .
i 20 .    2.4 .16     6.02  400 .   .    .
i 20 .    0.4 .16     6.07  600 3.5 .1   .
i 20 .    0.4 .205    6.09  700 3   0    .
i 20 .    2.4 .16     6.00  400 3   0    .
i 20 .    0.4 .217    7.00  800 3.5 .1   .
i 20 .    0.4 .16     6.00  700 3   0    .
i 20 .    2.4 .16     6.02  400 .   .    .
i 20 .    0.4 .16     6.07  600 3.5 .1   .
i 20 .    0.4 .205    6.09  700 3   0    .
i 20 .    3.2 .16     6.04  400 .   .    .
//   Sta  Dur Amp     Pitch Fco Rez Band OutCh
i 20 80.4 0.8 .16     6.02  400 3   0    4
i 20 +    0.8 .205    6.09  400 .   .    .
i 20 .    0.8 .16     6.02  400 .   .    .
i 20 .    0.4 .182    6.06  400 .   .    .
i 20 .    0.4 .205    6.09  600 .   .    .
i 20 .    0.8 .16     6.04  400 .   .    .
i 20 .    0.8 .205    6.11  400 .   .    .
i 20 .    0.8 .16     6.04  400 .   .    .
i 20 .    0.4 .205    6.11  400 .   .    .
i 20 .    0.4 .16     6.04  400 .   .    .
i 20 .    0.8 .16     6.02  400 .   .    .
i 20 .    0.8 .205    6.09  400 .   .    .
i 20 .    0.8 .16     6.02  400 .   .    .
i 20 .    0.4 .182    6.06  400 .   .    .
i 20 .    0.4 .205    6.09  600 .   .    .
i 20 .    0.8 .16     6.04  400 .   .    .
i 20 .    0.8 .205    6.11  400 .   .    .
i 20 .    0.8 .16     6.04  400 .   .    .
i 20 .    0.4 .182    6.07  400 .   .    .
i 20 .    0.4 .16     6.04  400 .   .    .
i 20 .    0.8 .16     6.02  400 3   0    4
i 20 .    0.8 .205    6.09  400 .   .    .
i 20 .    0.8 .16     6.02  400 .   .    .
i 20 .    0.4 .182    6.06  400 .   .    .
i 20 .    0.4 .205    6.09  600 .   .    .
i 20 .    0.8 .16     6.04  400 .   .    .
i 20 .    0.8 .205    6.11  400 .   .    .
i 20 .    0.8 .16     6.04  400 .   .    .
i 20 .    0.4 .205    6.11  400 .   .    .
i 20 .    0.4 .16     6.04  400 .   .    .
i 20 .    0.8 .16     6.04  400 .   .    .
i 20 .    0.8 .16     6.11  400 .   .    .
i 20 .    0.8 .16     6.02  400 .   .    .
i 20 .    0.8 .16     6.00  600 .   .    .
i 20 .    3.2 .16     5.11  400 .   .    .
//   Sta Dur Amp     Pitch Fco Rez Band OutCh
i 20 106 2.8 .16     6.04  400 3   0    4
i 20 +   0.4 .205    6.07  600 .   .    .
i 20 .   3.2 .16     6.04  400 .   .    .
i 20 .   2.8 .205    6.04  400 .   .    .
i 20 .   0.4 .205    6.07  600 .   .    .
i 20 .   3.2 .16     6.04  400 .   .    .
i 20 .   2.4 .16     6.02  400 .   .    .
i 20 .   0.4 .16     6.07  600 3.5 .1   .
i 20 .   0.4 .205    6.09  700 3   0    .
i 20 .   2.4 .16     6.00  400 3   0    .
i 20 .   0.4 .217    7.00  800 3.5 .1   .
i 20 .   0.4 .16     6.00  700 3   0    .
i 20 .   2.4 .16     6.02  400 .   .    .
i 20 .   0.4 .16     6.07  600 3.5 .1   .
i 20 .   0.4 .205    6.09  700 3   0    .
i 20 .   3.2 .16     6.04  400 .   .    .
//   Sta   Dur Amp     Pitch Fco Rez Band OutCh
i 20 131.6 2.8 .16     6.04  400 3   0    4
i 20 +     0.4 .205    6.07  600 .   .    .
i 20 .     3.2 .16     6.04  400 .   .    .
i 20 .     2.8 .205    6.04  400 .   .    .
i 20 .     0.4 .205    6.07  600 .   .    .
i 20 .     3.2 .16     6.04  400 .   .    .
i 20 .     2.4 .16     6.02  400 .   .    .
i 20 .     0.4 .16     6.07  600 3.5 .1   .
i 20 .     0.4 .205    6.09  700 3   0    .
i 20 .     2.4 .16     6.00  400 3   0    .
i 20 .     0.4 .217    7.00  800 3.5 .1   .
i 20 .     0.4 .16     6.00  700 3   0    .
i 20 .     2.4 .16     6.02  400 .   .    .
i 20 .     0.4 .16     6.07  600 3.5 .1   .
i 20 .     0.4 .205    6.09  700 3   0    .
i 20 .     3.2 .16     6.04  400 .   .    .

// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta   Dur  Amp Ch Pan Fader OutCh
i 100 29.2  102.4 .6  4  7   6     21  // Bass
i 100 131.6 25.6 .6  4  7   5     21  // Bass

// Female Voice
// Verse 1
f 30 29.2 1024 -7 1 508 1 4 1.335 124 1.335 4 1.189 60 1.189 4 1.122 60 1.122 4 1 256 1
f 31 35.6 1024 -7 1 508 1 4 1.335 124 1.335 4 1.189 60 1.189 4 1.335 60 1.335 4 1.498 256 1.498
f 32 42.0 1024 -7 1 380 1 4 .9438 60 .9438 4 .8408 60 .8408 4 .9438 252 .9438 4 .6300 256 .6300
f 33 48.4 1024 -7 1.335 380 1.335 4 1.189 60 1.189 4 1.122 60 1.122 4 1 512 1
//   Sta  Dur Fqc  Amp OutCh PitchTable
i 30 29.2 6.4 8.04 8   5     30
i 30 +    6.4 8.04 8   5     31
i 30 .    6.4 9.00 8   5     32
i 30 .    6.4 8.04 8   5     33

// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0, 9=VocalFadeIn
//    Sta  Dur Amp Ch Pan Fader
i 100 29.2 6.4 .5  5  10  9
i 100 +    6.4 .5  5  11  6
i 100 .    6.4 .5  5  10  6
i 100 .    6.4 .5  5  11  6

// Verse 2
//   Sta  Dur Fqc  Amp OutCh PitchTable
i 30 54.8 6.4 8.04 8   5     30
i 30 +    6.4 8.04 8   5     31
i 30 .    6.4 9.00 8   5     32
i 30 .    6.4 8.04 8   5     33
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta  Dur Amp Ch Pan Fader OutCh
i 100 54.8 6.4 .5  5  10  6     22
i 100 +    .   .   .  11  .     .
i 100 .    .   .   .  10  .     .
i 100 .    .   .   .  11  .     .

// Verse 3
//   Sta Dur Fqc  Amp OutCh PitchTable
i 30 106 6.4 8.04 6   5     30
i 30 +   6.4 8.04 6   5     31
i 30 .   6.4 9.00 6   5     32
i 30 .   6.4 8.04 6   5     33
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta Dur Amp Ch Pan Fader OutCh
i 100 106 6.4 .5  5  10  6     22
i 100 +   6.4 .5  5  11  .     .
i 100 .   6.4 .5  5  10  .     .
i 100 .   6.4 .5  5  11  .     .

// Fade Out
//   Sta   Dur Fqc  Amp OutCh PitchTable
i 30 131.6 6.4 8.04 6   5     30
i 30 +     6.4 8.04 6   5     30
i 30 .     6.4 8.04 6   5     30
i 30 .     6.4 8.04 6   5     30

// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta   Dur  Amp Ch Pan Fader OutCh
i 100 131.6 25.6 .5  5  10  5     22

// Male Voice
// Verse 2
f 34 56.0 1024 -7 1.122 73 1.122 5 1.189 153 1.189 5 1 153 1 5 .8909 310 .8909 5 1 315 1
f 35 62.4 1024 -7 1.122 73 1.122 5 1.189 153 1.189 5 1 153 1 5 1.335 310 1.335 5 1.189 315 1.189
f 36 68.4 1024 -7 1.587 161 1.587 10 1.498 161 1.498 10 1.335 331 1.335 10 1.587 341 1.587
f 37 71.6 1024 -7 1.498 161 1.498 10 1.335 161 1.335 10 1.189 331 1.189 10 1.498 341 1.498
f 38 74.8 1024 -7 1.335 73 1.335 4 1.189 73 1.189 4 1.122 146 1.122 4 1.189 146 1.189 4 1 570 1
//   Sta  Dur Fqc  Amp OutCh PitchTable
i 31 56.0 5.2 7.04 8   6     34
i 31 62.4 5.2 7.04 .   .     35
i 31 68.4 2.4 7.04 .   .     36
i 31 71.6 2.4 7.04 .   .     37
i 31 74.8 5.6 7.04 .   .     38
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0, 9=Voice FadeIn
//    Sta  Dur Amp Ch Pan Fader OutCh
i 100 56.0 5.2 .5  6  10  9     23
i 100 62.4 5.2 .5  6  11  6     .
i 100 68.4 2.4 .5  6  10  .     .
i 100 71.6 2.4 .5  6  11  .     .
i 100 74.8 5.6 .5  6  10  .     .
// Verse 3
//   Sta   Dur Fqc  Amp OutCh PitchTable
i 31 107.2 5.2 7.04 8   6     34
i 31 113.6 5.2 7.04 .   .     35
i 31 119.6 2.4 7.04 .   .     36
i 31 122.8 2.4 7.04 .   .     37
i 31 126.0 5.6 7.04 .   .     38
//    Sta   Dur Amp Ch Pan Fader OutCh
i 100 107.2 5.2 .5  6  10  6     23
i 100 113.6 5.2 .5  6  11  6     .
i 100 119.6 2.4 .5  6  10  .     .
i 100 122.8 2.4 .5  6  11  .     .
i 100 126.0 5.6 .5  6  10  .     .

// Heartbeat/Breathing
f 42 0 1024 -7 0 256 1.5 256 1.5 512 0
f 42 144 1024 -7 0 256 1.5 768 2.5
f 43 0 1024 -7 .3125 256 .3125 256 .625 512 .625
f 43 144 1024 -7 10 256 10 256 10 256 .625 128 .3125 128 .3125
f 46 0 1024 -7 .9375 256 .9375 256 1.875 512 1.875
f 46 144 1024 -7 10 256 10 256 10 256 .9375 128 .625 128 .625
f 47 0 1024 -7 0 256 1 256 1 512 0
f 47 144 1024 -7 0 256 4 768 1.5

// Breathing
//   Sta Dur Amp       RateTable Wave1 Wave2 AmpTable
i 41 0   24  .00228    43        40    41    47
i 41 144 24  .00228    43        40    41    47

// Heartbeat
//   Sta Dur Amp RateTable Shape Wave1 Wave2 AmpTable
i 42 0   24  100 46        48    44    45    42
i 42 144 24  100 46        48    44    45    42

// Verse 3 String Pad
//   Sta   Dur Amp     Pitch AmpEnv FcoEnv RezEnv OutCh
i 50 131.6 6.4 .228    7.04  53     51     52     7
i 50 .     .   .       7.11  .      50     .      .
i 50 .     .   .       8.04  .      50     .      .
i 50 .     .   .       6.04  .      51     .      .
i 50 .     .   .       8.07  .      50     .      .
i 50 138   6.4 .228    7.02  53     51     52     7
i 50 .     .   .       7.09  .      50     .      .
i 50 .     .   .       8.02  .      50     .      .
i 50 .     .   .       6.02  .      51     .      .
i 50 .     .   .       8.06  .      50     .      .
i 50 144.4 6.4 .228    7.04  53     51     52     7
i 50 .     .   .       7.11  .      50     .      .
i 50 .     .   .       8.04  .      50     .      .
i 50 .     .   .       6.04  .      51     .      .
i 50 .     .   .       8.07  .      50     .      .
i 50 150.8 6.4 .228    7.02  53     51     52     7
i 50 .     .   .       7.09  .      50     .      .
i 50 .     .   .       8.02  .      50     .      .
i 50 .     .   .       6.02  .      51     .      .
i 50 .     .   .       8.06  .      50     .      .

// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta   Dur Amp Ch Pan Fader OutCh
i 100 131.6 6.4 .5  7  7   3     24
i 100 138.0 6.4 .5  7  7   6     .
i 100 144.4 6.4 .5  7  7   6     .
i 100 150.8 6.4 .5  7  7   5     .

// Flute
f 60 80.4 1024 -7 1.122 384 1.122 12 1.189 116 1.189 12 1.335 244 1.335 12 1.189 116 1.189 12 1.122
    128 1.122
f 61 80.4 1024 -7 1.189 500 1.189 12 1 512 1
f 62 80.4 1024 -7 1.122 186 1.122 6 1.189 58 1.189 6 1.335 122 1.335 6 1.189 58 1.189 6 1.122 58
    1.122 6 1.189 122 1.189 6 1.335 122 1.335 6 1.498 256 1.498
f 63 80.4 1024 -7 1.498 186 1.498 3 1.335 3 1.498 58 1.498 6 1.335 122 1.335 6 1.189 122 1.189 6
    1.122 512 1.122
//   Sta  Dur Amp     Pitch Bend OutCh Accent
i 60 80.4 3.2 .228    8.04  60   8     1.02
i 60 +    3.2 .228    8.04  61   8     1.02
i 60 .    6.4 .228    8.04  62   8     1.00
i 60 .    3.2 .228    8.04  60   8     1.02
i 60 .    3.2 .228    8.04  61   8     1.00
i 60 .    6.4 .228    8.04  63   8     0.96
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta  Dur  Amp Ch Pan Fader OutCh
i 100 80.4 25.6 .7  8  7   6     25

// Large Room Reverb
//    Sta  Dur Amp InCh1 Gain1 InCh2 Gain2 InCh3 Gain3
i 105 29.2 129  0.2 22    1     23    1     25    1

// Clear ZAK
// Clear Channels
i 110 0 168
</CsScore>
</CsoundSynthesizer>
