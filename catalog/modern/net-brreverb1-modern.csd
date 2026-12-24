<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-brreverb1-modern.csd: Moorer's Reverb, Six Ways
// Brandt. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// moorer's circulating-delay reverb, sans low-passes

instr 1
  dur:i = p3
  amp:i = p4
  ipan:i = p5
  wetmix:i = p6
  rvbtime:i = p7

  dry:a = soundin("soundin.5", 0.01, 4)
  dry = dry * amp

  wet:a = dry

  comb1:a = comb(wet, rvbtime, 0.050)
  comb2:a = comb(wet, rvbtime, 0.056)
  comb3:a = comb(wet, rvbtime, 0.061)
  comb4:a = comb(wet, rvbtime, 0.068)
  comb5:a = comb(wet, rvbtime, 0.072)
  comb6:a = comb(wet, rvbtime, 0.078)
  wet = (comb1 + comb2 + comb3 + comb4 + comb5 + comb6)

  wet = alpass(wet, 0.12, 0.006)

  aout:a = dry + wet * wetmix
  // aout     =         awet

  outl:a = aout * ipan
  outr:a = aout * (1 - ipan)
  outs outl, outr
endin

// csound reverb instrument for comparison

instr 2
  dur:i = p3
  amp:i = p4
  ipan:i = p5
  wetmix:i = p6
  rvbtime:i = p7

  dry:a = soundin("soundin.5", 0.01, 4)
  dry = dry * amp

  wet:a = reverb(dry, rvbtime)

  aout:a = dry + wet * wetmix
  // aout     =         awet

  outl:a = aout * ipan
  outr:a = aout * (1 - ipan)
  outs outl, outr
endin

// reverbless instrument for further comparison
instr 3
  dur:i = p3
  amp:i = p4
  ipan:i = p5
  wetmix:i = p6
  rvbtime:i = p7

  dry:a = soundin("soundin.5", 0.01, 4)

  aout:a = dry

  outl:a = aout * ipan
  outr:a = aout * (1 - ipan)
  outs outl, outr
endin

// moorer's circulating-delay reverb, rewritten w/ delay-line combs
instr 4
  dur:i = p3
  amp:i = p4
  ipan:i = p5
  wetmix:i = p6
  rvbtime:i = p7

  dry:a = soundin("soundin.5", 0.01, 4)
  dry = dry * amp

  loop1:i = 0.050           // comb lengths
  loop2:i = 0.056
  loop3:i = 0.061
  loop4:i = 0.068
  loop5:i = 0.072
  loop6:i = 0.078

  // calc remix gains for correct -60dB time
  gain1:i = exp(log(0.001) * (loop1 / rvbtime))
  gain2:i = exp(log(0.001) * (loop2 / rvbtime))
  gain3:i = exp(log(0.001) * (loop3 / rvbtime))
  gain4:i = exp(log(0.001) * (loop4 / rvbtime))
  gain5:i = exp(log(0.001) * (loop5 / rvbtime))
  gain6:i = exp(log(0.001) * (loop6 / rvbtime))

  comb1:a delayr loop1
  delayw dry + gain1 * comb1
  comb2:a delayr loop2
  delayw dry + gain2 * comb2
  comb3:a delayr loop3
  delayw dry + gain3 * comb3
  comb4:a delayr loop4
  delayw dry + gain4 * comb4
  comb5:a delayr loop5
  delayw dry + gain5 * comb5
  comb6:a delayr loop6
  delayw dry + gain6 * comb6

  wet:a = (comb1 + comb2 + comb3 + comb4 + comb5 + comb6)
  wet = alpass(wet, 0.12, 0.006)

  aout:a = dry + wet * wetmix

  outl:a = aout * ipan
  outr:a = aout * (1 - ipan)
  outs outl, outr
endin

// Moorer's circulating-delay reverb, w/ lowpasses.
instr 5
  dur:i = p3
  amp:i = p4
  ipan:i = p5
  wetmix:i = p6
  rvbtime:i = p7

  dry:a = soundin("soundin.5", 0.01, 4)
  dry = dry * amp

  loop1:i = 0.050           // comb lengths
  loop2:i = 0.056
  loop3:i = 0.061
  loop4:i = 0.068
  loop5:i = 0.072
  loop6:i = 0.078

  // gains forming the lowpasses in the combs
  filtscale:i = sr / 25000  // (a cheap hack)
  filtgain1:i = 0.24 * filtscale
  filtgain2:i = 0.26 * filtscale
  filtgain3:i = 0.28 * filtscale
  filtgain4:i = 0.29 * filtscale
  filtgain5:i = 0.30 * filtscale
  filtgain6:i = 0.32 * filtscale

  // calc remix gains for correct -60db time
  gain1:i = exp(log(0.001) * (loop1 / rvbtime)) * (1 - filtgain1)
  gain2:i = exp(log(0.001) * (loop2 / rvbtime)) * (1 - filtgain2)
  gain3:i = exp(log(0.001) * (loop3 / rvbtime)) * (1 - filtgain3)
  gain4:i = exp(log(0.001) * (loop4 / rvbtime)) * (1 - filtgain4)
  gain5:i = exp(log(0.001) * (loop5 / rvbtime)) * (1 - filtgain5)
  gain6:i = exp(log(0.001) * (loop6 / rvbtime)) * (1 - filtgain6)

  comb1:a delayr loop1
  feedback1:a = dry + gain1 * comb1
  filt1:a = delay1(feedback1)
  delayw feedback1 + filt1 * filtgain1

  comb2:a delayr loop2
  feedback2:a = dry + gain2 * comb2
  filt2:a = delay1(feedback2)
  delayw feedback2 + filt2 * filtgain2

  comb3:a delayr loop3
  feedback3:a = dry + gain3 * comb3
  filt3:a = delay1(feedback3)
  delayw feedback3 + filt3 * filtgain3

  comb4:a delayr loop4
  feedback4:a = dry + gain4 * comb4
  filt4:a = delay1(feedback4)
  delayw feedback4 + filt4 * filtgain4

  comb5:a delayr loop5
  feedback5:a = dry + gain5 * comb5
  filt5:a = delay1(feedback5)
  delayw feedback5 + filt5 * filtgain5

  comb6:a delayr loop6
  feedback6:a = dry + gain6 * comb6
  filt6:a = delay1(feedback6)
  delayw feedback6 + filt6 * filtgain6

  wet:a = (comb1 + comb2 + comb3 + comb4 + comb5 + comb6)
  wet = alpass(wet, 0.12, 0.006)

  aout:a = dry + wet * wetmix
  // aout     =         acomb1

  outl:a = aout * ipan
  outr:a = aout * (1 - ipan)
  outs outl, outr
endin

// moorer's circulating-delay reverb, w/ lowpasses.
// and fine-tuned early echoes.
instr 6
  dur:i = p3
  amp:i = p4
  ipan:i = p5
  wetmix:i = p6
  rvbtime:i = p7

  dry:a = soundin("soundin.5", 0.01, 4)
  dry = dry * amp

  loop1:i = 0.050           // comb lengths
  loop2:i = 0.056
  loop3:i = 0.061
  loop4:i = 0.068
  loop5:i = 0.072
  loop6:i = 0.078

  // gains forming the lowpasses in the combs
  filtscale:i = sr / 25000  // (a cheap hack)
  filtgain1:i = 0.24 * filtscale
  filtgain2:i = 0.26 * filtscale
  filtgain3:i = 0.28 * filtscale
  filtgain4:i = 0.29 * filtscale
  filtgain5:i = 0.30 * filtscale
  filtgain6:i = 0.32 * filtscale

  // calc remix gains for correct -60db time
  gain1:i = exp(log(0.001) * (loop1 / rvbtime)) * (1 - filtgain1)
  gain2:i = exp(log(0.001) * (loop2 / rvbtime)) * (1 - filtgain2)
  gain3:i = exp(log(0.001) * (loop3 / rvbtime)) * (1 - filtgain3)
  gain4:i = exp(log(0.001) * (loop4 / rvbtime)) * (1 - filtgain4)
  gain5:i = exp(log(0.001) * (loop5 / rvbtime)) * (1 - filtgain5)
  gain6:i = exp(log(0.001) * (loop6 / rvbtime)) * (1 - filtgain6)

  comb1:a delayr loop1
  feedback1:a = dry + gain1 * comb1
  filt1:a = delay1(feedback1)
  delayw feedback1 + filt1 * filtgain1

  comb2:a delayr loop2
  feedback2:a = dry + gain2 * comb2
  filt2:a = delay1(feedback2)
  delayw feedback2 + filt2 * filtgain2

  comb3:a delayr loop3
  feedback3:a = dry + gain3 * comb3
  filt3:a = delay1(feedback3)
  delayw feedback3 + filt3 * filtgain3

  comb4:a delayr loop4
  feedback4:a = dry + gain4 * comb4
  filt4:a = delay1(feedback4)
  delayw feedback4 + filt4 * filtgain4

  comb5:a delayr loop5
  feedback5:a = dry + gain5 * comb5
  filt5:a = delay1(feedback5)
  delayw feedback5 + filt5 * filtgain5

  comb6:a delayr loop6
  feedback6:a = dry + gain6 * comb6
  filt6:a = delay1(feedback6)
  delayw feedback6 + filt6 * filtgain6

  late:a = (comb1 + comb2 + comb3 + comb4 + comb5 + comb6)
  late = alpass(late, 0.12, 0.006)

  echo1time:i = 0.0043      // early echo times
  echo2time:i = 0.0215
  echo3time:i = 0.0225
  echo4time:i = 0.0268
  echo5time:i = 0.0270
  echo6time:i = 0.0298
  echo7time:i = 0.0458
  echo8time:i = 0.0485
  echo9time:i = 0.0572
  echo10time:i = 0.0587
  echo11time:i = 0.0595
  echo12time:i = 0.0612
  echo13time:i = 0.0707
  echo14time:i = 0.0708
  echo15time:i = 0.0726
  echo16time:i = 0.0741
  echo17time:i = 0.0753
  echo18time:i = 0.0797

  echo1gain:i = 0.841       // early echo gains
  echo2gain:i = 0.504
  echo3gain:i = 0.491
  echo4gain:i = 0.379
  echo5gain:i = 0.380
  echo6gain:i = 0.346
  echo7gain:i = 0.289
  echo8gain:i = 0.272
  echo9gain:i = 0.192
  echo10gain:i = 0.193
  echo11gain:i = 0.217
  echo12gain:i = 0.181
  echo13gain:i = 0.180
  echo14gain:i = 0.181
  echo15gain:i = 0.176
  echo16gain:i = 0.142
  echo17gain:i = 0.167
  echo18gain:i = 0.134

  dump:a delayr 0.1
  echo1:a = deltap(echo1time)
  echo1 = echo1 * echo1gain
  echo2:a = deltap(echo2time)
  echo2 = echo2 * echo2gain
  echo3:a = deltap(echo3time)
  echo3 = echo3 * echo3gain
  echo4:a = deltap(echo4time)
  echo4 = echo4 * echo4gain
  echo5:a = deltap(echo5time)
  echo5 = echo5 * echo5gain
  echo6:a = deltap(echo6time)
  echo6 = echo6 * echo6gain
  echo7:a = deltap(echo7time)
  echo7 = echo7 * echo7gain
  echo8:a = deltap(echo8time)
  echo8 = echo8 * echo8gain
  echo9:a = deltap(echo9time)
  echo9 = echo9 * echo9gain
  echo10:a = deltap(echo10time)
  echo10 = echo10 * echo10gain
  echo11:a = deltap(echo10time)
  echo11 = echo11 * echo11gain
  echo12:a = deltap(echo11time)
  echo12 = echo12 * echo12gain
  echo13:a = deltap(echo12time)
  echo13 = echo13 * echo13gain
  echo14:a = deltap(echo13time)
  echo14 = echo14 * echo14gain
  echo15:a = deltap(echo14time)
  echo15 = echo15 * echo15gain
  echo16:a = deltap(echo15time)
  echo16 = echo16 * echo16gain
  echo17:a = deltap(echo16time)
  echo17 = echo17 * echo17gain
  echo18:a = deltap(echo17time)
  echo18 = echo18 * echo18gain

  early:a = echo1 + echo2 + echo3 + echo4 + echo5 + echo6 + echo7 + echo8 + echo9
  early = early + echo10 + echo11 + echo12 + echo13 + echo14 + echo15 + echo16 + echo17 + echo18

  late2:a = delay(late, 0.015)
  wet:a = early + late2

  aout:a = dry + wet * wetmix
  // aout     =         acomb1

  outl:a = aout * ipan
  outr:a = aout * (1 - ipan)
  outs outl, outr
endin
</CsInstruments>
<CsScore>
//ins time dur  amp pan wet rvbt
i 3   0    6.24 1   .5  .3  3  // raw
s
i 2 0 6.24 1 .5 .3 3  // csound
s
i 1 0 6.24 1 .5 .3 3  // unlowpassed Moorer
s
i 4 0 6.24 1 .5 .3 3  // gainscaled Moorer
s
i 5 0 6.24 1 .5 .3 3  // lowpassed Moorer
s
i 6 0 6.24 1 .5 .3 3  // fancy Moorer-17
e
</CsScore>
</CsoundSynthesizer>
