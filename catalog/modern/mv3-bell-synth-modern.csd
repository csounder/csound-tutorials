<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-bell-synth-modern.csd: Bell Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

// Author: Giorgio Zucco (2012)

// turnon 10 ;chorus
// turnon 12 ;reverb

ga1@global:a init 0
ga2@global:a init 0
grev1@global:a init 0
grev2@global:a init 0

opcode StChorus(sigr:a, sigl:a, depth:k, depthl:k, rate:k, ratel:k):(a, a)

  // legge i parametri in entrata

  // ar,al  StChorus asigr,asigl,kdepth,kdepthl,krate,kratel

  k1ch:k = randi:k(depth / 2, rate, 1)
  ar1:a = vdelay3(sigr, depth / 2 + k1ch, 10)
  k2ch:k = randi:k(depth / 2, rate * 0.9, 0.2)
  ar2:a = vdelay3(sigr, depth / 2 + k2ch, 10)
  k3ch:k = randi:k(depth / 2, rate * 1.1, 0.2)
  ar3:a = vdelay3(sigr, depth / 2 + k3ch, 10)
  k4ch:k = randi:k(depth / 2, rate * 1.3, 0.1)
  ar4:a = vdelay3(sigr, depth / 2 + k4ch, 10)

  k1chl:k = randi:k(depthl / 2, ratel, 1)
  r1l:a = vdelay3(sigl, depthl / 2 + k1chl, 10)
  k2chl:k = randi:k(depthl / 2, ratel * 0.9, 0.2)
  r2l:a = vdelay3(sigl, depthl / 2 + k2chl, 10)
  k3chl:k = randi:k(depthl / 2, ratel * 1.1, 0.2)
  r3l:a = vdelay3(sigl, depthl / 2 + k3chl, 10)
  k4chl:k = randi:k(depthl / 2, ratel * 1.3, 0.1)
  r4l:a = vdelay3(sigl, depthl / 2 + k4chl, 10)

  aL:a = (ar1 + ar2 + ar3 + ar4) / 2
  aR:a = (r1l + r2l + r3l + r4l) / 2
  xout aL, aR       // write output

endop

instr 1

  att:i = 0.001     // Adsr: Attack, 0.001 to 1
  dec:i = 0.5       // Adsr: Decay, 0 to 1
  sus:i = 0.8       // Adsr: Sustain, 0 to 1
  rel:i = 0.2       // Adsr: Release, 0.01 to 1
  det:k init 0      // Tune: Detune, -1 to 1
  semi:k init 0     // Tune: Semitones, -24 to 12
  cut:k init 3000   // Tune: Cutoff, 200 to 12000
  spread:k init 0.5 // Tune: Spread, 0 to 1
  lfoamp:k init 0   // Stereo chorus: LFO amplitude, 0 to 5
  lforate:k init 0  // Stereo chorus: LFO rate, 0 to 10
  index:k = chnget:k("fmamp")
  fmrate:k = chnget:k("fmrate")
  cutoff:k init 3000 // Tune: Cutoff 2, 200 to 12000
  reso:k = chnget:k("resonance")
  kc1:k init 0      // X
  kc2:k init 0      // Y
  // midi
  midinn:i = p4
  amp:i = 1 * p5 / 127
  bend:k init 0     // pitch bend
  freq1:k = cpsmidinn(midinn + bend + int(semi)) // controllo midi
  freq2:k = cpsmidinn(midinn + bend + int(semi) + det)

  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 1
  vfn:i = 1

  sig1:a = fmbell(amp, freq1, kc1 + 1, kc2, lfoamp, lforate, fn1, fn2, fn3, fn4, vfn)
  sig2:a = fmbell(amp, freq2, kc1 + 1, kc2, lfoamp, lforate, fn1, fn2, fn3, fn4, vfn)

  fl1:a = clfilt(sig1, cutoff, 0, 4)
  fl2:a = clfilt(sig2, cutoff, 0, 4)

  // master
  al:a = ((fl1 * spread) + (fl2 * (1 - spread))) * 0.2
  ar:a = ((fl1 * (1 - spread)) + (fl2 * spread)) * 0.2

  outL:a = clip(al, 0, 0dbfs)
  outR:a = clip(ar, 0, 0dbfs)

  kadsr:k = mxadsr:k(att, dec, sus, rel)

  outs ((outL * kadsr)) * 2.2, ((outR * kadsr)) * 2.2

  vincr ga1, (outL * kadsr)
  vincr ga2, (outR * kadsr)
  vincr grev1, (outL * kadsr)
  vincr grev2, (outR * kadsr)

endin

// stereo chorus
instr 10

  k1:k init 0       // Stereo chorus: Depth, 0 to 10
  k2:k init 0       // Stereo chorus: Rate, 0 to 10
  fxdepth:k = portk(k1, 0.01)
  fxrate:k = portk(k2, 0.01)

  cho1:a, cho2:a StChorus ga1, ga2, fxdepth, fxdepth * 0.8, fxrate, fxrate * 0.8

  outs cho1 * 2.2, cho2 * 2.2
  clear ga1, ga2
endin

instr 12            // reverb
  trig:k init 0     // Reverb: On
  level:k init 0.7  // Reverb: Level, 0 to 1
  size:k init 0.8   // Reverb: Size, 0.1 to 0.99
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

  outs sum1 * 2.2, sum2 * 2.2
  clear grev1, grev2
endin
</CsInstruments>
<CsScore>
// sine wave.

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
