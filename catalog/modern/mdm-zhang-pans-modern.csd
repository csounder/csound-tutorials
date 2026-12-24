<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-zhang-pans-modern.csd: Five Ways to Pan
// Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab4@global:i = ftgen(4, 0, 16384, 10, 1)  // sine wave.

// Generate a sinewave table.
gwave@global:i = ftgen(1, 0, 1024, 10, 1)
// Generate two empty tables for adsynt.
gfrqs@global:i = ftgen(2, 0, 32, 7, 0, 32, 0)
// A table for freqency and amp parameters.
gamps@global:i = ftgen(3, 0, 32, 7, 0, 32, 0)

greverb@global:a init 0
gcrush@global:a init 0
gdelay@global:a init 0

gflange@global:a init 0

// instruments

instr 1                                     // env controlled lfo panning

  envpan:k = madsr:k(0.1, 0.5, 0.3, 2)
  envamp:k = madsr:k(0.1, 0.6, 0.2, 2)
  lfopan:k = lfo:k(1, 4 * envpan)           // kenvpan modulating the speed of lfo
  lfopw:k = lfo:k(1, 8)                     // pwm
  amp:i = 6500 * p5 / 127
  kpitch:k = cpsmidinn(p4)
  kpan:k = (lfopan + 0.5) * envpan

  a1:a = vco2(amp * envamp, kpitch, 10, 1 * (lfopw + 0.5)) // setting pwm and bias 0.5 into the lfo
  af:a = mvclpf3(a1, 500 + 5000 * envpan, 0.3)
  outs (af * (1 + kpan)) / 3948, (af * (1 - kpan)) / 3948
  sendrate:k = 0.1
  as:a = sendrate * af
  vincr greverb, as

  // send to delay
  sendrated:k = 0.1
  asd:a = sendrated * a1
  vincr gdelay, asd

  // send to reverb
  sendrater:k = 0.2
  asr:a = sendrater * a1
  vincr greverb, asr

endin

instr 2                                     // random hold pan

  envctf:k = madsr:k(0.05, 0.2, 0.3, 0.3)
  amp:i = 3000 * p5 / 127
  envamp:k = madsr:k(0.01, 0.8, 0.6, 0.3)
  kpitch:k = cpsmidinn(p4)
  trig:k = madsr:k(0.001, 0.001, 0, 0.001)  // small triggering signal by midi
  panr:k = trandom(trig, 0, 127)            // triggering random value from 0 to 127
  kpan:k = panr / 128                       // make random value to the range of 0-1
  weight:k = 0.5                            // weight the output range

  a1:a = vco2(amp * envamp, kpitch)         // setting pwm and bias 0.5 into the lfo
  af:a = mvclpf3(a1, 500 + 5000 * envctf, 0.1)
  outs (af * (1 + kpan * weight)) / 3948, (af * (1 - kpan * weight)) / 3948
  sendrate:k = 0.3
  as:a = sendrate * af
  vincr greverb, as

  // send to delay
  sendrated:k = 0.6
  asd:a = sendrated * af
  vincr gdelay, asd
endin

instr 3                                     // discrete panning ,Plucked Bass

  envctf:k = madsr:k(0.01, 0.2, 0.3, 0.3)
  amp:i = 80000 * p5 / 127
  envamp:k = madsr:k(0.01, 0.6, 0.2, 0.3)
  kpitch:k = cpsmidinn(p4)
  ipitch:i = cpsmidinn(p4)
  ipan:i = 0.2                              // descrete panning with a constant

  a1:a = pluck(envamp * amp, kpitch, ipitch, 0, 1)
  af:a = mvclpf3(a1, 500 + 2000 * envctf, 0.1) // filter
  af = clip(af, 0, 30000)
  outs (af * (1 + ipan)) / 3948, (af * (1 - ipan)) / 3948

  // send to delay
  sendrated:k = 0.3
  asd:a = sendrated * af
  vincr gdelay, asd

  // send to reverb
  sendrater:k = 0.1
  as:a = sendrater * af
  vincr greverb, as

  // send to crush
  sendratec:k = 0.4
  asc:a = sendratec * af
  vincr gcrush, asc

endin

instr 4                                     // equal power panning

  envpitch:k = madsr:k(2, 0.2, 1, 0.5)
  lfopitch:k = lfo:k(1, 6)
  amp:i = 8000 * p5 / 127
  envamp:k = madsr:k(1, 0.2, 1, 1)
  kpitch:k = cpsmidinn(p4)
  klfo:k = lfo:k(1, 3)
  left:k = sqrt(1 + klfo)                   // equal power
  right:k = sqrt(1 - klfo)

  // getting this setup from adsynt.csd

  // Generate 5 voices.
  cnt:i = 5
  // Init loop index.
  ndex:i = 0

  // Loop only executed at init time.
loop:
  // Define non-harmonic partials.
  freq:i = pow:i(ndex + 1, 2)
  // Define amplitudes.
  amp = 1 / (ndex + 1)
  // Write to tables.
  tablew freq, ndex, gfrqs
  // Used by adsynt.
  tablew amp, ndex, gamps

  ndex = ndex + 1
  // Do loop/
  if (ndex < cnt) igoto loop

  a1:a = adsynt(envamp * amp * 2000, kpitch + (lfopitch * envpitch * 0.01 * kpitch), gwave, gfrqs, gamps, cnt)
  outs (a1 * left) / 3948, (a1 * right) / 3948

  // send to delay
  sendrated:k = 1
  asd:a = sendrated * a1
  vincr gdelay, asd

  // send to reverb
  sendrater:k = 0.6
  asr:a = sendrater * a1
  vincr greverb, asr

  // send to crush
  sendratec:k = 0.4
  asc:a = sendratec * a1
  vincr gcrush, asc

  // send to flange
  sendratef:k = 0.2
  asf:a = sendratec * a1
  vincr gflange, asf

endin

// effects

instr 96                                    // overdrive

  denorm gcrush
  gcrush = gcrush / 6                       // less volume of crush

  outxl:a init 0
  outxr:a init 0
  ampdiv:k = 35                             // even less volumn of crush

  aout:a = chebyshevpoly(gcrush, 0.3, 0.1, 0.05, 0.01) // chebyshev style waveshaping
  outr:a = vdelay(aout, 30, 50)             // haas effect
  outxl = limit:a(aout, 0, 50000)           // drive limiter
  outxr = limit:a(outr, 0, 50000)
  outxl = outxl / ampdiv
  outxr = outxr / ampdiv

  outs outxl / 3948, outxr / 3948

  // send to delay
  sendrated:k = 0.5
  asd:a = sendrated * outxl
  vincr gdelay, asd

  // send to reverb
  sendrater:k = 0.4
  asr:a = sendrater * outxl
  vincr greverb, asr
  clear gcrush

endin

instr 97                                    // flanger

  dell:a = lfo:a(0.3, 0.1)
  dell = dell + 2
  delr:a = vdelay(dell, 150, 5000)          // shift right lfo delay time to right flanger
  a1:a = flanger(gflange, dell, 0.3)        // flanger due to lfo delay time
  a2:a = flanger(gflange, delr, 0.3)
  a1 = clip(a1, 0, 25000)
  a2 = clip(a2, 0, 25000)
  outs (a1 / 2) / 3948, (a2 / 2) / 3948

  // send to reverb
  sendrater:k = 0.4
  asr:a = sendrater * a1
  vincr greverb, asr

  clear gflange
endin

instr 98                                    // delay + modulated delaytime, kind of chorusing?
  fdbk:k = 0.8
  adelay:a = gdelay
  dltlfo:a = lfo:a(1, 0.6)
  dltm:a init 2
  dlt:k = 250 + dltlfo * dltm
  // delay line
  adelay1:a = vdelay(adelay * fdbk, dlt, 1000)
  delay2:a = vdelay(adelay1 * fdbk, dlt / 1.5, 1000)
  delay3:a = vdelay(delay2 * fdbk, dlt / 2, 1000)
  delay4:a = vdelay(delay3 * fdbk, dlt / 2.5, 1000)

  delayL:a = adelay1 + delay3
  adelayR:a = delay2 + delay4

  rsend:k = 0.3
  vincr greverb, (delayL + adelayR) * rsend
  clear gdelay

  outs (delayL / 2) / 3948, (adelayR / 2) / 3948
endin

instr 999
endin

instr 99                                    // reverb send

  denorm greverb

  al:a, ar:a reverbsc greverb, greverb, 0.85, 15000
  outs (al / 1.5) / 3948, (ar / 1.5) / 3948
  clear greverb
endin
</CsInstruments>
<CsScore>
f 5 0 16384 10 1 0.5 0.3 0.23 0.1 0.12, 0.05 0.04
i 96 0 14
i 97 0 14
i 98 0 14
i 99 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
