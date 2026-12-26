<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-terrain-synth-modern.csd: Wave Terrain Synthesizer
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

gtemp@global:i = ftgen(1, 0, 16384, 10, 1, 0, 0.6, 0, 0.3, 0, 0.2, 0, 0.1)

gtemp = ftgen(2, 0, 16384, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1)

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

  aL:a = (ar1 + ar2 + ar3 + ar4) / 4
  aR:a = (r1l + r2l + r3l + r4l) / 4
  xout aL, aR        // write output

endop

instr 1

  att:i = 0.5        // Adsr: Attack, 0.01 to 3
  dec:i = 0.5        // Adsr: Decay, 0 to 1
  sus:i = 0.8        // Adsr: Sustain, 0 to 1
  rel:i = 0.2        // Adsr: Release, 0.01 to 3
  semi:k init -12    // Tune/filter: Coarse, -24 to 6
  det:k init 0       // Tune/filter: Detune, -1 to 1
  lfoamp:k init 0    // Stereo chorus: LFO amplitude, 0 to 50
  lforate:k init 0   // Stereo chorus: LFO rate, 0 to 20
  cutoff:k init 2000 // Tune/filter: Cutoff, 200 to 12000
  spread:k init 0.5  // Tune/filter: Spread, 0 to 1
  kx1:k init 0       // X
  ky1:k init 0       // Y
  kx:k = portk(kx1, 0.05) // remove noise
  ky:k = portk(ky1, 0.05)
  // midi

  midinn:i = p4
  amp:i = 1 * p5 / 127
  bend:k init 0      // pitch bend
  freq1:k = cpsmidinn(midinn + bend + int(semi)) // controllo midi
  freq2:k = cpsmidinn(midinn + bend + int(semi) + det)

  // lfo
  klfo:k = poscil:k(lfoamp, lforate, 1)

  func1:i = 1
  func2:i = 2

  a1b:a = wterrain(amp, (freq1 + klfo), 0.1 + kx, 0.1 + ky, -kx, 0.1 + ky, func1, func2)
  a2b:a = wterrain(amp, (freq2 + klfo), 0.1 + kx, 0.1 + ky, -kx, 0.1 + ky, func1, func2)

  filt1:a = clfilt(a1b, cutoff, 0, 10)
  filt2:a = clfilt(a2b, cutoff, 0, 10)
  bal1:a = balance(filt1, a1b)
  bal2:a = balance(filt2, a2b)

  aL:a = clip(bal1, 0, 0dbfs)
  aR:a = clip(bal2, 0, 0dbfs)

  outL:a = ((aL * spread) + (aR * (1 - spread))) * 0.5
  outR:a = ((aL * (1 - spread)) + (aR * spread)) * 0.5

  kadsr:k = mxadsr:k(att, dec, sus, rel)

  outs outL * kadsr, outR * kadsr
  vincr ga1, outL * kadsr
  vincr ga2, outR * kadsr
  vincr grev1, outL * kadsr
  vincr grev2, outR * kadsr

endin

// stereo chorus
instr 10

  k1:k init 0        // Stereo chorus: Depth, 0 to 10
  k2:k init 0        // Stereo chorus: Rate, 0 to 10
  fxdepth:k = portk(k1, 0.01)
  fxrate:k = portk(k2, 0.01)

  cho1:a, cho2:a StChorus ga1, ga2, fxdepth, fxdepth * 0.8, fxrate * 0.8, fxrate * 0.5

  outs cho1, cho2
  clear ga1, ga2
endin

instr 12             // reverb
  trig:k init 0      // Reverb: On
  level:k init 0     // Reverb: Level, 0 to 1
  size:k init 0.5    // Reverb: Size, 0.1 to 0.99
  if trig=1 then

  al:a, ar:a reverbsc grev1, grev2, size, 16000, sr, 0
  sum1:a = dcblock2(al)
  sum2:a = dcblock2(ar)
  else
  sum1 = 0
  sum2 = 0
  endif

  outs sum1 * level, sum2 * level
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
