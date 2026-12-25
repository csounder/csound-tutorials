<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-mikelson-new-age-bull-modern.csd: New Age Bull
// Hans Mikelson. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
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
Tab12@global:i = ftgen(12, 0, 1024, -7, 0, 256, 1, 512, 1, 256, 0)  // FadeIn-Hold-FadeOut
Tab13@global:i = ftgen(13, 0, 1024, 7, 1, 1024, -1)  // DownSaw2
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)
Tab40@global:i = ftgen(40, 0, 1024, 8, 0, 256, .4, 128, .7, 128, .9, 128, 1, 128, .8, 256, 0)
Tab41@global:i = ftgen(41, 0, 1024, 8, 0, 256, .1, 128, .2, 128, .3, 128, 1, 128, .6, 256, 0)
Tab42@global:i = ftgen(42, 0, 16384, 10, 1, 0, 0, 0, .1)
Tab43@global:i = ftgen(43, 0, 16384, 10, 1, 0, .33, 0, .2, 0, .14, 0, .11)  // Saw=All/i, Square=Odd/i, Tri=Odd/i^2, Pulse=Saw-i=6

// New Age Bull

zakinit 30, 30

// Waveguide Pluck
instr 2

  iamp:i = p4
  fqc:i = cpspch(p5)                                  // Convert to frequency
  tab1:i = p6                                         // Initial table
  atk:i = p7                                          // Attack
  ioutch:i = p8                                       // Output channel
  sus:i = p9
  p3 = p3 + sus
  meth:i = 1

  kamp:k = linseg:k(0, atk, 1, p3 - atk - 0.05, 1, 0.05, 0) // Amplitude

  plk:a = pluck(iamp, fqc, fqc, tab1, meth)           // Pluck waveguide model
  zawm plk * kamp, ioutch                             // Write to output
endin

// LFO
instr 7
  amp:i = p4
  fqc:i = p5
  tab1:i = p6
  phase:i = p7
  offset:i = p8
  iout:i = p9

  koscil:k = oscil:k(amp, fqc, tab1, phase)           // Table oscillator
  kout:k = koscil + offset

  zkw kout, iout                                      // Send to output channel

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

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)            // Avoid aliasing
  pulse3:a = buzz(1, fqc, sr / 2 / fqc, 1)
  pulse2:a = delay(pulse3, 1 / fqc / 2)
  vpw:a = pulse1 - pulse2                             // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)
  tri:a = integ:a(pwmdc)
  axn:a = butterhp(tri, 10)                           // remove DC offset caused by integ

  // Resonant Lowpass Filter (4 Pole)
  kc:k = fqcadj / kfco
  rez2:k = krez / (1 + exp(kfco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  zaw kamp * ayn, ioutch
endin

// Female Ahh
instr 30
  dur:i = p3
  ifq:i = cpspch(p4)
  ioutch:i = p6
  bendtab:i = p7

  k1:k = oscil:k(2, 3, 1)                             // vibrato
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

  bal1:a = p5 * 500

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

  mixch:i = p4                                        // Mix of chorused signal
  mix:i = 1 - mixch                                   // Mix of direct signal
  zin:i = p5                                          // Input channel
  zout:i = p6                                         // Output channel
  kin:i = p7                                          // Input K Channel

  sig:a = zar(zin)                                    // Read input channel
  insig:k = zkr(kin)                                  // Read K Input

  del1:a = vdelay(sig, insig, 100)                    // Variable delay tap
  aout:a = del1 * mixch + sig * mix                   // Mix direct and chorused signals

  // aout     =       kinsig*500
  zaw aout, zout                                      // Write to output channel

endin

// Wave
instr 41

  dur:i = p3
  amp:i = p4
  fqc:i = p5
  irate:i = p6
  wave1:i = p7
  wave2:i = p8
  amptab:i = p9

  adel1:a init 0
  adel2:a init 0

  krate:k = zkr(irate)
  amp1:k = oscili:k(1, krate, wave1)
  amp2:k = oscili:k(1, krate, wave2)
  amp3:k = oscili:k(1, 1 / dur, amptab)

  osc1:k = oscil:k(20, 0.5, 1)
  osc2:k = oscil:k(20, 0.5, 1, 0.25)

  kdel1:k = osc1 + 21
  kdel2:k = osc2 + 21

  anoise:a = rand:a(amp / 10)

  a1:a = reson(anoise, fqc * 3, fqc)
  a2:a = reson(anoise, fqc, fqc / 3)

  out1:a = amp1 * a1 * amp3
  out2:a = amp2 * a2 * amp3

  adel1 = delay(out1, 0.15)
  adel2 = delay(out2, 0.15)

  outs (out1 - 0.5 * adel2) / 32768, (out2 - 0.5 * adel1) / 32768

endin

// The Birds
instr 42

  dur:i = p3
  iamp:i = p4
  ifqc:i = cpspch(p5)
  wrbfm:i = p6
  wrbrt:i = p7
  wrbam:i = p8
  wave:i = p9
  ioutch:i = p10

  wbeg:i = (wrbfm > 0 ? 1 + wrbfm : 1 / (1 - wrbfm))  // Determine whether to
  wend:i = (wrbfm > 0 ? 1 / (1 + wrbfm) : 1 - wrbfm)  // ramp up or down.

  kamp:k = linseg:k(0, 0.01, iamp, dur - 0.02, iamp, 0.01, 0) // Declick

  // Frequency Modulation
  rate:k = linseg:k(wbeg, dur, wend)
  kfmod:k = oscil:k(wrbam * rate, wrbrt * rate, 1)
  kfmod = 1 + kfmod
  kfqc:k = kfmod * ifqc

  aout:a = oscil:a(kamp * kfmod, kfqc, wave)

  zawm aout, ioutch

endin

// More Birds
instr 43

  dur:i = p3
  iamp:i = p4
  ifqc:i = cpspch(p5)
  form1:i = p6
  form2:i = p7
  form3:i = p8
  ioutch:i = p9
  rate:i = p10

  kamp:k = linseg:k(0, 0.01, iamp, dur - 0.02, iamp, 0.01, 0) // Declick
  aamp:a = oscil:a(1, 500, 1)

  // koc    linseg 0, idur/2, 0, idur/2, 2
  // kfqc   linseg ifqc*4, idur, ifqc/4
  koc:k = oscil:k(2, rate, 5)
  kfqc:k = oscil:k(ifqc * 4, rate, 5)
  amp2:k = oscil:k(1, rate, 19)

  // xamp   xfund xform   koct kband kris  kdur  kdec  iolaps ifnb ifna Dur
  a1:a = fof(1, kfqc, form1, koc, 50, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a2:a = fof(1, kfqc, form2, koc, 50, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)
  a3:a = fof(1, kfqc, form3, koc, 50, 0.003, 0.017, 0.005, 50, 1, 19, dur, 0, 1)

  aout:a = balance(a1 + a2 + a3 / 2, aamp)

  zawm aout * kamp, ioutch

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

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)            // Avoid aliasing
  pulse3:a = buzz(1, fqc, sr / 2 / fqc, 1)
  pulse2:a = vdelay(pulse3, 1000 / fqc / (lfo1 + 1) / 2, 1000 / fqc)
  vpw1:a = pulse1 - pulse2                            // two inverted pulses at variable distance
  pwmdc1:a = integ:a(vpw1)

  pulse4:a = buzz(1, fqc * 0.995, sr / 2 / fqc, 1)    // Avoid aliasing
  pulse6:a = buzz(1, fqc * 0.995, sr / 2 / fqc, 1)
  pulse5:a = vdelay(pulse6, 1000 / fqc / (lfo2 + 1) / 2 * 0.995, 1000 / fqc)
  vpw2:a = delay(pulse4 - pulse5, 0.05)               // two inverted pulses at variable distance
  pwmdc2:a = integ:a(vpw2)

  pulse7:a = buzz(1, fqc * 0.997, sr / 2 / fqc, 1)    // Avoid aliasing
  pulse9:a = buzz(1, fqc * 0.997, sr / 2 / fqc, 1)
  pulse8:a = vdelay(pulse6, 1000 / fqc / (lfo2 + 1) / 2 * 0.997, 1000 / fqc)
  vpw3:a = delay(pulse7 - pulse8, 0.02)               // two inverted pulses at variable distance
  pwmdc3:a = integ:a(vpw3)

  axn:a = pwmdc1 + pwmdc2 + pwmdc3

  // Resonant Lowpass Filter (4 Pole)
  kc:k = fqcadj / fco
  rez2:k = rez / (1 + exp(fco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  zawm kamp * yn2, ioutch
endin

// Flute Instrument based on Perry Cook's Slide Flute
instr 60

  flute1:a init 0
  ifqc:i = cpspch(p5)
  press:i = 0.9                                       // p6
  ibreath:i = 0.01                                    // p7
  feedbk1:i = 0.4                                     // p8
  feedbk2:i = 0.4                                     // p9
  bendtab:i = p6
  ioutch:i = p7
  accnt:i = p8
  kbreath:k = linseg:k(0, 0.005, 0.4 * accnt, 0.2, 0, p3 - 0.205, 0)

  env1:k = linseg:k(0, 0.01, accnt * 1.4 * press, 0.1, press, p3 - 0.17, press, 0.06, 0)
  // Flow setup
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0) // Flow must be about 1 or it will blow up
  envibr:k = linseg:k(0, 0.5, 0, 0.5, 1, p3 - 1, 1)   // Vibrato envelope
  vbrate:k = oscil:k(1, 1, 1)
  kvibr:k = oscil:k(0.02 * envibr, 5 + vbrate, 1)     // Low frequency vibrato
  bend:k = oscil:k(1, 1 / p3, bendtab)

  rnd0:a = rand:a(p4)
  rnd1:a = reson(rnd0, 1230, 200)
  rnd2:a = reson(rnd0, 3202, 1000)
  rnd3:a = reson(rnd0, 6402, 2000)

  bal1:a = env1
  flow1:a = balance(rnd1 + rnd2 + rnd3, bal1 + kvibr) // Noise is used to simulate breath sound.
  sum1:a = ibreath * flow1 + env1 + kvibr             // Add flow, noise and vibrato.
  sum2:a = sum1 + flute1 * feedbk1                    // Add above to scaled feedback.
  afqc:a = 1 / ifqc / bend - sum1 / 20000 - 4 / sr + ifqc / bend / 5000000 // Find delay length.

  temp1:a delayr 1 / ifqc / 2                         // The embouchoure delay should
  ax:a = deltapi(afqc / 2)                            // be about 1/2 the bore delay.
  delayw sum2

  poly:a = ax - ax * ax * ax                          // A polynomial is used to adjust
  sum3:a = poly + flute1 * feedbk2                    // the feedback.

  fco:k = linseg:k(4000, 0.1, 1000, 0.1, 2400, p3 - 0.2, 2000)
  value:a = tone(sum3, fco)

  // Bore, the bore length determines pitch.  Shorter is higher pitch.
  temp2:a delayr 1 / ifqc
  flute1 = deltapi(afqc)
  delayw value

  hpenv:k = linseg:k(600, 0.3, 20, p3 - 0.3, 20)
  aout:a = butterhp(value, hpenv)

  zaw (aout + kbreath * (rnd2 + rnd3) / 400000) * p4 * env2, ioutch

endin

// Mixer
instr 100

  dur:i = p3
  amp:i = p4
  nach:i = p5
  ipan:i = p6
  ifader:i = p7
  ioutch:i = p8

  sig1:a = zar(nach)                                  // Read input channel 1

  kfader:k = oscil:k(1, 1 / dur, ifader)
  panner:k = oscil:k(1, 1 / dur, ipan)

  gl1:k = kfader * sqrt(panner)                       // Left gain
  gr1:k = kfader * sqrt(1 - panner)                   // Right gain

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.002, amp, 0.002, 0) // Declick

  sigl:a = sig1 * gl1                                 // Scale and sum
  sigr:a = sig1 * gr1

  outs (dclick * sigl) / 32768, (dclick * sigr) / 32768 // Output stereo pair
  zaw dclick * kfader * sig1, ioutch                  // Output postfader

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

  flt01:a = butterlp(sig0, 4000)                      // Pre-Filter
  flt02:a = butterbp(0.8 * out91, 1000, 500)          // Feed-Back Filter
  sum01:a = flt01 + 0.5 * flt02                       // Initial Mix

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
  del51 = delay(del41 + 0.5 * out51, 0.025)
  del52 = delay(del51 + 0.25 * sum51, 0.062)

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
  del91 = delay(del81 + 0.5 * out91, 0.120)
  del92 = delay(del91 + 0.25 * sum91, 0.076)
  del93 = delay(sum91 + 0.25 * sum92, 0.030)

  aout:a = 0.8 * out91 + out71 + out31

  outs (aout * dclick) / 32768, (-aout * dclick) / 32768

endin

// Clear audio & control channels
instr 110

  zacl 0, 30                                          // Clear audio channels 0 to 30
  zkcl 0, 30                                          // Clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// New Age Bull
// Copyright 1998 Hans Mikelson
//   Sta   Dur
// a0 0     28      ; advance
// a0 32  140    ; advance
// a0 106.0  140    ; advance

// Sine Wave

// Mixer Tables
// 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5

// Flute
f 60 10 1024 -7 1.6 64 1.95 128 1.94 54 1.95 16 1.93 250 1.97 12 1.95 400 1.95 100 1.5
f 60 14 1024 -7 1.5 74 1.96 118 1.95 54 1.94 16 1.97 250 1.96 12 1.95 350 1.95 150 1.7
f 60 22.5 1024 -7 1.7 74 1.95 118 1.96 54 1.94 16 1.97 250 1.96 12 1.95 370 1.95 130 1.7
f 60 30 1024 -7 1.7 74 2.05 38 2.06 16 1.52 30 1.52 12 2.05 724 2.05 130 1.7
//   Sta  Dur Amp   Pitch Bend OutCh Accent
i 60 10   0.2 10000 8.04  6    8     1.06
i 60 10.5 0.1 .     8.04  6    8     1.06
i 60 +    0.2 .     8.04  6    8     1.02
i 60 11.0 2.0 .     7.10  60   8     1.02
i 60 13.3 0.1 .     8.09  6    8     1.06
i 60 +    0.2 .     8.09  6    8     1.02
i 60 14   0.2 10000 8.04  6    8     1.05
i 60 14.5 0.1 .     8.04  6    8     1.06
i 60 +    0.1 .     8.07  6    8     1.02
i 60 +    0.2 .     8.07  6    8     1.04
i 60 15.0 2.0 .     7.09  60   8     1.02
i 60 17.3 0.2 .     8.04  6    8     1.03
i 60 +    0.1 .     8.06  6    8     1.05
i 60 .    0.1 .     8.06  6    8     1.04
i 60 22.3 0.2 .     7.09  6    8     1.04
i 60 +    1.5 .     8.00  60   8     1.02
i 60 .    0.2 .     8.04  6    8     1.03
//   Sta  Dur Amp   Pitch Bend OutCh Accent
i 60 29   0.1 10000 8.09  6    8     1.06
i 60 +    0.2 .     8.04  6    8     1.06
i 60 29.5 0.1 .     8.09  6    8     1.02
i 60 +    0.2 .     8.04  6    8     1.02
i 60 30.0 2.0 .     8.03  60   8     1.02
// I60 32.3  0.1  .      8.09   6     8     1.06
// I60  +    0.2  .      8.09   6     8     1.02
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta Dur Amp Ch Pan Fader OutCh
i 100 10  35  .7  8  7   6     25

// New Age Pluck
//  Sta  Dur Amp   Fqc  Func Attack OutCh Sus
i 2 18.5 .2  10500 7.04 0    .040   1     0
i 2 +    .2  8500  8.04 .    .020   .     .
i 2 19.0 1.0 16000 8.09 .    .020   .     .
i 2 20.8 .2  10500 8.02 .    .020   .     .
i 2 +    1.0 8500  8.04 .    .100   .     .
i 2 21.5 .5  12000 7.07 .    .020   .     .
i 2 21.5 1.0 13000 8.00 .    .020   .     .
i 2 21.8 .2  10500 8.09 .    .020   .     .
i 2 +    1.0 8500  8.04 .    .030   .     .
i 2 24.6 .5  10500 7.02 .    .040   1     0
i 2 25.0 1.0 16000 8.07 .    .015   .     .
i 2 25.8 .2  12000 8.00 .    .020   .     .
i 2 26.0 .3  13000 8.02 .    .020   .     .
i 2 26.3 .5  10500 7.09 .    .020   .     .
i 2 27.0 1.2 10500 8.00 .    .020   .     .
//  Sta   Dur Amp   Fqc  Func Attack OutCh Sus
i 2 31.5  .2  10500 7.02 0    .040   1     0
i 2 +     .22 8500  8.02 .    .020   .     .
i 2 32.0  1.0 16000 8.09 .    .020   .     .
i 2 33.8  .2  10500 8.03 .    .020   .     .
i 2 +     1.0 8500  8.04 .    .100   .     .
i 2 34.5  .5  12000 7.04 .    .020   .     .
i 2 34.5  0.1 13000 7.10 .    .020   .     .
i 2 +     0.9 13000 7.11 .    .020   .     .
i 2 35.0  .2  10500 8.03 .    .020   .     .
i 2 +     1.0 8500  8.04 .    .030   .     .
i 2 36.3  .2  10500 7.09 .    .020   .     .
i 2 +     1.0 8500  7.07 .    .100   .     .
i 2 37.0  .5  12000 7.02 .    .020   .     .
i 2 37.0  1.0 13000 7.09 .    .020   .     .
i 2 37.5  .2  10500 7.02 .    .020   .     .
i 2 +     1.0 8500  8.04 .    .030   .     .
i 2 38.9  .2  10500 8.03 .    .020   .     .
i 2 +     1.0 8500  8.02 .    .100   .     .
i 2 39.6  .5  12000 8.04 .    .020   .     .
i 2 39.6  1.0 13000 7.11 .    .020   .     .
i 2 40.1  .2  10500 8.03 .    .020   .     .
i 2 +     1.0 8500  8.04 .    .030   .     .
i 2 41.8  .5  10500 7.02 .    .040   1     0
i 2 42.2  1.0 16000 8.11 .    .015   .     .
i 2 43.0  .2  12000 8.00 .    .020   .     .
i 2 43.2  .3  13000 8.02 .    .020   .     .
i 2 43.5  .5  10200 7.11 .    .020   .     .
i 2 44.2  1.2 11500 8.07 .    .020   .     .
i 2 45.7  2.5 12000 7.04 .    .020   .     .
i 2 45.7  2.5 13000 7.11 .    .020   .     .
i 2 45.75 2.5 12050 8.04 .    .020   .     .
// Lorenz Oscillator for Chorus
//  Sta  Dur Amp X    Y    Z    S  R  B     h(rate) OutKCh Offset
i 8 18.5 30  4   7.8  1.1  33.4 10 28 2.667 1       1      25
i 8 18.5 30  4   14.1 20.7 26.6 10 28 2.667 1       2      26
// Guitar Chorus
//   Sta  Dur Mix InCh OutCh InKCh
i 35 18.5 30  .5  1    2     1
i 35 18.5 30  .5  1    3     2
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta  Dur Amp Ch Pan Fader OutCh
i 100 18.5 30  .8  2  6   6     20
i 100 18.5 30  .8  3  8   6     .

// Large Room Reverb
//    Sta Dur Amp InCh1 Gain1 InCh2 Gain2 InCh3 Gain3
i 105 0   50  0.6 20    1     23    1     25    1

// Waves at the Seashore
// Lorenz Oscillator for Wave Rate
//  Sta Dur Amp X    Y    Z    S  R  B     h(rate) OutKCh Offset
i 8 0   50  .5  7.8  1.1  33.4 10 28 2.667 .70     3      .105
i 8 .2  50  .5  14.1 20.7 26.6 10 28 2.667 .84     4      .112
i 8 .4  50  .5  13.8 21.7 26.2 10 28 2.767 .90     5      .121
// Waves
//   Sta Dur Amp  Fqc  RateKCh Wave1 Wave2 AmpTable
i 41 0   50  1500 1000 3       40    41    12
i 41 .2  50  1300 800  4       .     .     .
i 41 .4  50  500  400  5       .     .     .
i 41 .5  50  900  700  5       .     .     .

// The Birds
//   Sta  Dur Amp Pitch WarbFM WarbRate WarbAM Wave OutCh
i 42 1.0  1.5 450 11.00 1.2    12       .20    1    4
i 42 3.0  0.5 600 11.09 -2.9   74       .50    .    .
i 42 5.2  1.0 700 12.05 2.1    20       .04    .    .
i 42 7.0  1.0 500 11.04 1.1    14       .18    .    .
i 42 9.4  1.2 450 10.09 1.2    34       .38    .    .
i 42 13.2 1.0 400 12.01 2.1    20       .04    .    .
i 42 16.5 0.5 350 12.02 -2.5   80       .48    .    .
i 42 17.2 0.7 600 11.08 -1.2   10       .80    .    .
i 42 18.0 1.0 500 11.02 2.1    16       .38    .    .
i 42 19.6 1.5 800 11.03 1.2    12       .20    .    .
i 42 21.0 1.0 500 11.07 1.1    14       .18    .    .
i 42 35.5 0.5 700 12.00 -2.7   82       .52    .    .
i 42 36.2 0.5 600 12.00 -2.5   30       .80    .    .
i 42 4.3  0.7 400 11.02 .2     60       .52    43   5
i 42 4.7  1.5 500 11.04 .5     15       .28    .    .
i 42 8.2  1.2 600 10.11 -2.5   6        .49    .    .
i 42 12.3 0.7 700 11.02 .2     60       .52    .    .
i 42 16.2 1.0 600 12.00 -1.5   80       .49    .    .
i 42 22.8 0.4 700 11.04 .4     50       .32    .    .
i 42 26.9 0.3 600 11.09 1.3    74       .40    .    .
i 42 27.2 1.2 550 11.00 -1.1   12       .20    .    .
i 42 28.2 1.7 600 11.04 -.8    42       .60    .    .
i 42 28.7 0.7 650 12.02 1.5    62       .29    .    .
i 42 39.7 1.5 800 11.04 .8     15       .28    .    .
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//    Sta Dur  Amp Ch Pan Fader OutCh
i 100 0.0 50.0 1   4  4   6     20
i 100 0.0 50.0 1   5  11  6     20

// The Birds II
//    Sta   Dur   Amp  Pitch  Form1  Form2  Form3  OutCh  Rate
// I43 40.0  0.3  2600  6.00   570    840    2410   6      10
// I43 +     0.3  2600  7.00   570    840    2410   6      10
// I43 .     0.3  2600  8.00   570    840    2410   6      10
// Mixer 3=FadeIn, 5=FadeOut, 6=Const1, 7=Const.5, 8=Const0
//     Sta  Dur   Amp  Ch  Pan  Fader  OutCh
// i100 40.0 1.0   2    6   3    6      20

// Clear ZAK
// Clear Channels
i 110 0 50
</CsScore>
</CsoundSynthesizer>
