<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-grains-to-effects-modern.csd: Send Each Grain Somewhere Else
// Øyvind Brandtsegg. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 65536, 10, 1)
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)
// (additive) saw wave
gSaw@global:i = ftgen(0, 0, 65536, 10, 1, 1 / 2, 1 / 3, 1 / 4, 1 / 5, 1 / 6, 1 / 7, 1 / 8, 1 / 9, 1 / 10, 1 / 11, 1 / 12, 1 / 13, 1 / 14, 1 / 15, 1 / 16, 1 / 17, 1 / 18, 1 / 19, 1 / 20)
gSigmoRise@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 270, 1)
gSigmoFall@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 90, 1)

instr 1
  amp:k = ampdbfs(-12)
  samplepos1:a = a(0)
  GrainRate:k = transeg:k(p4, 0.5, 1, p4, 4, -1, p5, 1, 1, p5)
  sync:a = a(0.0)                    // (disable external sync)
  GrainDur:k = 0.5
  gdur:k = (GrainDur * 1000) / GrainRate
  a_d_ratio:k = 0.5
  wavfreq:k = 880
  wavekey1:k = 1
  wavfm:a = a(0)                     // (FM disabled)
  randommask:k = 0

  // channel masking table,
  // output routing for individual grains
  // (zero based, a value of 0.0 routes to output 1)
  // output 0 and 1 are used for stereo channels L and R,
  // output 2 and 3 for reverb left and right
  // output 4 and 5 is sent to two different filters
  channelmasks:i = ftgentmp(0, 0, 16, -2, 0, 9, 0, 1, 0, 1, 2, 1, 0, 1, 0, 3)

  // randomly route some grains (mask index 4 or 5)
  // to the first filter
  filt1control:k = randh:k(1, GrainRate, 0.1)
  filt1trig:k = (abs(filt1control) > 0.2 ? 4 : 0)
  filt1trig = (abs(filt1control) > 0.6 ? 5 : filt1trig)
  if filt1trig > 0 then
  tablew 4, filt1trig, channelmasks  // send to output 4
  else
  tablew 0, 4, channelmasks          // reset to original values
  tablew 1, 5, channelmasks
  endif

  // randomly route some grains (mask index 9 or 10)
  // to the second filter
  filt2control:k = randh:k(1, GrainRate, 0.2)
  filt2trig:k = (abs(filt2control) > 0.2 ? 9 : 0)
  filt2trig = (abs(filt2control) > 0.6 ? 10 : filt2trig)
  if filt2trig > 0 then
  tablew 5, filt2trig, channelmasks  // send to output 5
  else
  tablew 1, 9, channelmasks          // reset to original values
  tablew 0, 10, channelmasks
  endif

  a1:a, a2:a, a3:a, a4:a, a5:a, a6:a partikkel GrainRate, 0, -1, sync, 0, -1, gSigmoRise, gSigmoFall, 0, a_d_ratio, gdur, amp, -1, wavfreq, 0.5, -1, -1, wavfm, -1, -1, gCosine, 1, 1, 1, channelmasks, randommask, gSaw, gSaw, gSaw, gSaw, -1, samplepos1, samplepos1, samplepos1, samplepos1, wavekey1, wavekey1, wavekey1, wavekey1, 100

  outs a1, a2
  chnset a3, "reverbLeft"
  chnset a4, "reverbRight"
  chnset a5, "filter1"
  chnset a6, "filter2"
endin

instr 11
  a1:a = chnget:a("reverbLeft")
  a2:a = chnget:a("reverbRight")
  ar1:a, ar2:a freeverb a1, a2, 0.8, 0.3
  dry:i = 0.2
  ar1 = ar1 + (a1 * dry)
  ar2 = ar2 + (a2 * dry)
  outs ar1, ar2
  a0:a = a(0)
  chnset a0, "reverbLeft"
  chnset a0, "reverbRight"
endin

instr 12
  a1:a = chnget:a("filter1")
  a2:a = chnget:a("filter2")
  filt1:a = butterlp(a1, 800)
  filt2:a = butterhp(a2, 2000)
  asum:a = filt1 + filt2
  outs asum, asum
  a0:a = a(0)
  chnset a0, "filter1"
  chnset a0, "filter2"
endin
</CsInstruments>
<CsScore>
i 1  0 20 330 6
i 11 0 24  // reverb
i 12 0 24  // filters
</CsScore>
</CsoundSynthesizer>
