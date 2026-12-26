<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-vector-synth-modern.csd: Vector Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Giorgio Zucco (2012)

// turnon don't work!
// turnon 10 ;chorus
// turnon 12 ;reverb

ga1@global:a init 0
ga2@global:a init 0
grev1@global:a init 0
grev2@global:a init 0

gifn@global:i = ftgen(1, 0, 16384, 10, 1)
gifn = ftgen(2, 0, 16384, 10, 1, 0, 1)
gifn = ftgen(3, 0, 16384, 10, 1, 0, 0, 1)
gifn = ftgen(4, 0, 16384, 10, 1, 0, 0, 0, 1)
gifn = ftgen(5, 0, 16384, 10, 1, 0, 0, 0, 0, 1)
gifn = ftgen(6, 0, 16384, 10, 1, 0, 1, 0, 0, 0, 1)
gifn = ftgen(7, 0, 16384, 10, 1, 0, 0, 1, 0, 0, 0, 1)
gifn = ftgen(8, 0, 16384, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1)
gifn = ftgen(9, 0, 16384, 10, 1, 0, 0, 0, 0, 1, 0, 0, 1, 1)
gifn = ftgen(10, 0, 16384, 10, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1)
gifn = ftgen(11, 0, 16384, 10, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1)
gifn = ftgen(12, 0, 16384, 10, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1)
gifn = ftgen(13, 0, 16384, 10, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1)
gifn = ftgen(14, 0, 16384, 10, 1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1)
gifn = ftgen(15, 0, 16384, 10, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
gifn = ftgen(16, 0, 16384, 10, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
gbell@global:i = ftgen(17, 0, 16384, 9, 1, 1, 0, 1.02, 0.28, 0, 0.98, 0.14, 0, 4, 0.22, 0, 7, 0.39, 0) // bell
gchord@global:i = ftgen(18, 0, 16384, 9, 1, 1, 0, 1.25, 0.08, 0, 1.49, 0.28, 0, 2, 0.52, 0, 2.52, 0.74, 0) // chord
gtemp@global:i = ftgen(19, 0, 16384, 10, 1, 1, 0, 5, 0, 3, 0, 1)
gtemp = ftgen(20, 0, 16384, 10, 1, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)
gtemp = ftgen(21, 0, 16384, 10, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)
gtemp = ftgen(22, 0, 16384, 10, 1, 0, 0.2, 0.2, 0.03, 0.12, 0.22, 0.11, 0.022, 0.0101, 0.0167)

opcode StChorus(sigr:a, sigl:a, depth:k, depthl:k, rate:k, ratel:k):(a, a)

  // legge i parametri in entrata

  // ar,al  StChorus asigr,asigl,kdepth,kdepthl,krate,kratel

  k1ch:k = randi:k(depth / 2, rate, 1)
  ar1:a = vdelay(sigr, depth / 2 + k1ch, 10)
  k2ch:k = randi:k(depth / 2, rate * 0.9, 0.2)
  ar2:a = vdelay(sigr, depth / 2 + k2ch, 10)
  k3ch:k = randi:k(depth / 2, rate * 1.1, 0.2)
  ar3:a = vdelay(sigr, depth / 2 + k3ch, 10)
  k4ch:k = randi:k(depth / 2, rate * 1.3, 0.1)
  ar4:a = vdelay(sigr, depth / 2 + k4ch, 10)

  k1chl:k = randi:k(depthl / 2, ratel, 1)
  r1l:a = vdelay(sigl, depthl / 2 + k1chl, 10)
  k2chl:k = randi:k(depthl / 2, ratel * 0.9, 0.2)
  r2l:a = vdelay(sigl, depthl / 2 + k2chl, 10)
  k3chl:k = randi:k(depthl / 2, ratel * 1.1, 0.2)
  r3l:a = vdelay(sigl, depthl / 2 + k3chl, 10)
  k4chl:k = randi:k(depthl / 2, ratel * 1.3, 0.1)
  r4l:a = vdelay(sigl, depthl / 2 + k4chl, 10)

  aL:a = (ar1 + ar2 + ar3 + ar4) / 2
  aR:a = (r1l + r2l + r3l + r4l) / 2
  xout aL, aR                                     // write output

endop

instr 1

  att:i = 0.5                                     // Adsr: Attack, 0.01 to 3
  dec:i = 0.5                                     // Adsr: Decay, 0 to 1
  sus:i = 0.8                                     // Adsr: Sustain, 0 to 1
  rel:i = 0.2                                     // Adsr: Release, 0.01 to 3
  det1:k init 0                                   // Tune: Detune 1, -24 to 12
  det2:k init -5                                  // Tune: Detune 2, -24 to 12
  det3:k init 0                                   // Tune: Detune 3, -24 to 12
  det4:k init -12                                 // Tune: Detune 4, -24 to 12
  lfoamp:k init 0                                 // Stereo chorus: LFO amplitude, 0 to 50
  lforate:k init 0                                // Stereo chorus: LFO rate, 0 to 20
  index:k = chnget:k("fmamp")
  fmrate:k = chnget:k("fmrate")
  cutoff:k = chnget:k("cutoff")
  reso:k = chnget:k("resonance")
  kx:k init 0                                     // X
  ky:k init 0                                     // Y
  // midi

  midinn:i = p4
  amp:i = 1 * p5 / 127
  bend:k init 0                                   // pitch bend
  freq1:k = cpsmidinn(midinn + bend + int(det1))  // controllo midi
  freq2:k = cpsmidinn(midinn + bend + int(det2))
  freq3:k = cpsmidinn(midinn + bend + int(det3))
  freq4:k = cpsmidinn(midinn + bend + int(det4))

  // lfo
  klfo:k = poscil:k(lfoamp, lforate, 1)

  freq1 = freq1 + klfo
  freq2 = freq2 + klfo
  freq3 = freq3 + klfo
  freq4 = freq4 + klfo

  func1:i = rnd(15)
  func2:i = rnd(15)
  func3:i = rnd(15)
  func4:i = rnd(15)

  // 4 osc
  in1:a = poscil:a(amp, freq1, func1 + 1)
  in2:a = poscil:a(amp, freq2, func2 + 1)
  in3:a = poscil:a(amp, freq3, func3 + 1)
  in4:a = poscil:a(amp, freq4, func4 + 1)

  // vectorial mixing
  k1:k = (1 - kx) * (1 - ky)
  k2:k = kx * (1 - ky)
  k3:k = (1 - kx) * ky
  k4:k = kx * ky

  k1port:k = portk(k1, 0.01)
  k2port:k = portk(k2, 0.01)
  k3port:k = portk(k3, 0.01)
  k4port:k = portk(k4, 0.01)

  kadsr:k = mxadsr:k(att, dec, sus, rel)

  aout:a = (in1 * k1port + in2 * k2port + in3 * k3port + in4 * k4port) * 0.3 // global out

  // abulp1 butterlp aout,kcutoff*kadsrfilt

  // aring poscil aout,kcutoff,1
  // amaster balance  afilt1,aout

  aclip:a = clip(aout, 0, 0dbfs)

  kpan:k = jspline:k(1, 0, 4)
  al:a, ar:a pan2 aclip, kpan
  outs (al * kadsr), (ar * kadsr)
  vincr ga1, (al * kadsr)
  vincr ga2, (ar * kadsr)
  vincr grev1, (al * kadsr)
  vincr grev2, (ar * kadsr)

endin

// stereo chorus
instr 10

  k1:k init 0                                     // Stereo chorus: Depth, 0 to 10
  k2:k init 0                                     // Stereo chorus: Rate, 0 to 10
  fxdepth:k = portk(k1, 0.01)
  fxrate:k = portk(k2, 0.01)

  cho1:a, cho2:a StChorus ga1, ga2, fxdepth, fxdepth * 0.8, fxrate, fxrate * 0.8

  outs cho1, cho2
  clear ga1, ga2
endin

instr 12                                          // reverb
  trig:k init 0                                   // Reverb: On
  level:k init 0                                  // Reverb: Level, 0 to 1
  size:k init 0.5                                 // Reverb: Size, 0.1 to 0.99
  if trig=1 then

  al:a, ar:a reverbsc grev1, grev2, size, 16000, sr, 0
  dc1:a = dcblock2(al)
  dc2:a = dcblock2(ar)
  pan1:k = randomi:k(0, 1, 4)
  kpan2:k = randomi:k(0, 1, 8)
  out1:a, out2:a pan2 dc1, pan1
  out3:a, out4:a pan2 dc2, 1 - kpan2
  sum1:a = (out1 + out2) * level
  sum2:a = (out3 + out4) * level
  else
  sum1 = 0
  sum2 = 0
  endif

  outs sum1, sum2
  clear grev1, grev2
endin
</CsInstruments>
<CsScore>
// f0 36000

i 10 0 14
i 12 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
