<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-grain-displacement-modern.csd: From Rhythm to Chance
// Øyvind Brandtsegg. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 65536, 10, 1)
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)
gSigmoRise@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 270, 1)
gSigmoFall@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 90, 1)

instr 1
  iamp:i = ampdbfs(-12)
  kamp:k = linen:k(iamp, 0.01, p3, 1)
  samplepos1:a = a(0)
  GrainRate:k = p4
  sync:a = a(0.0)  // (disable external sync)
  distribution:k = line:k(0, p3 - 1, 1)
  disttab:i = ftgen(0, 0, 32768, 7, 0, 32768, 1)
  GrainDur:k = 1.0
  gdur:k = (GrainDur * 1000) / GrainRate
  a_d_ratio:k = 0.1
  wavfreq:k = 880
  wavekey1:k = 1
  wavfm:a = a(0)   // (FM disabled)
  a1:a = partikkel(GrainRate, distribution, disttab, sync, 0, -1, gSigmoRise, gSigmoFall, 0, a_d_ratio, gdur, 1, -1, wavfreq, 0.5, -1, -1, wavfm, -1, -1, gCosine, 1, 1, 1, -1, 0, gSine, gSine, gSine, gSine, -1, samplepos1, samplepos1, samplepos1, samplepos1, wavekey1, wavekey1, wavekey1, wavekey1, 100)
  outall a1 * kamp
endin
</CsInstruments>
<CsScore>
i 1 0 4  440
i 1 4 10 8
</CsScore>
</CsoundSynthesizer>
