<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-drum-replacement-modern.csd: Every Drum Becomes Another Drum
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  sig:a = diskin:a("beats.wav", 1)

  // asig   diskin  "112bpm-Chemical_Reaction.wav", 1

  Threshold:i = 0.05
  Wait:i = 0.1 * sr
  Timer:k init Wait + 1
  SampTim:i = 0.02                   // time across which RMS change is measured
  kRms:k = rms(sig, 20)
  RmsPrev:k = delayk(kRms, SampTim)  // rms from earlier
  Change:k = kRms - RmsPrev          // change (+ve or -ve)

  if Timer > Wait then               // prevent double triggerings

  // generate a trigger
  kTrigger:k = Change > Threshold ? 1 : 0
  // if trigger is generated, reset timer
  Timer = kTrigger == 1 ? 0 : Timer

  else

  Timer += ksmps                     // increment timer
  kTrigger = 0                       // clear trigger
  endif

  fftsize:i = 1024
  // centroid triggered 0.02 after sound onset to avoid noisy attack
  DelTrig:k = delayk(kTrigger, 0.02)
  kcent:k = centroid:k(sig, DelTrig, fftsize) // scan centroid
  if DelTrig == 1 then
  if kcent > 0 && kcent < 500 then   // first freq. band
  event "i", "Cowbell", 0, 0.1
  elseif kcent < 2000 then           // second freq. band
  event "i", "Clap", 0, 0.1
  else                               // third freq. band
  event "i", "Tambourine", 0, 0.5
  endif
  endif

endin

instr Cowbell
  env1:k = transeg:k(1, p3 * 0.3, -30, 0.2, p3 * 0.7, -30, 0.2)
  env2:k = expon:k(1, p3, 0.0005)
  env:k = env1 * env2
  ipw:i = 0.5
  a1:a = vco2(0.65, 562, 2, 0.5)
  a2:a = vco2(0.65, 845, 2, 0.5)
  mix:a = a1 + a2
  LPF2:i = 10000
  kcf:k = expseg:k(12000, 0.07, LPF2, 1, LPF2)
  lpf:a = butlp(mix, kcf)
  abpf:a = reson(mix, 845, 25)
  mix = dcblock2((abpf * 0.06 * env1) + (lpf * 0.5) + (mix * 0.9))
  mix = buthp(mix, 700)
  mix = mix * 0.5 * env
  outall mix
endin

instr Clap
  if frac(p1) == 0 then
  event_i "i", p1 + 0.1, 0, 0.02
  event_i "i", p1 + 0.1, 0.01, 0.02
  event_i "i", p1 + 0.1, 0.02, 0.02
  event_i "i", p1 + 0.1, 0.03, 2
  else
  env:k = transeg:k(1, p3, -25, 0)
  amp:i = random:i(0.7, 1)
  anoise:a = dust2:a(env * amp, 8000)
  iBPF:i = 1100
  ibw:i = 2000
  HPF:i = 1000
  LPF:i = 1
  kcf:k = expseg:k(8000, 0.07, 1700, 1, 800, 2, 500, 1, 500)
  sig:a = butlp(anoise, kcf * LPF)
  sig = buthp(sig, HPF)
  res:a = reson(sig, iBPF, ibw, 1)
  sig = dcblock2((sig * 0.5) + res)
  outall sig
  endif
endin

instr Tambourine
  sig:a = tambourine(0.3, 0.01, 32, 0.47, 0, 2300, 5600, 8000)
  outall sig                         // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
