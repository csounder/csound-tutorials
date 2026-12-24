<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-random-masking-modern.csd: Take Grains Away by Chance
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
  amp:k = adsr:k(0.0001, 0.3, 0.5, 0.5)
  amp = amp * ampdbfs(-6)
  samplepos1:a = a(0)
  GrainRate:k = cpsmidinn(p4)
  sync:a = a(0.0)  // (disable external sync)
  GrainDur:k = 1.0
  gdur:k = (GrainDur * 1000) / GrainRate
  a_d_ratio:k = 0.5
  wavfreq:k = GrainRate * 4
  wavekey1:k = 1
  wavfm:a = a(0)   // (FM disabled)
  randommask:k = line:k(0, p3, p5)
  a1:a = partikkel(GrainRate, 0, -1, sync, 0, -1, gSigmoRise, gSigmoFall, 0, a_d_ratio, gdur, amp, -1, wavfreq, 0.5, -1, -1, wavfm, -1, -1, gCosine, 1, 1, 1, -1, randommask, gSine, gSine, gSine, gSine, -1, samplepos1, samplepos1, samplepos1, samplepos1, wavekey1, wavekey1, wavekey1, wavekey1, 100)
  outall a1 * 0.88
endin
</CsInstruments>
<CsScore>
i 1 0 2 48 0.3
i 1 2 . 51 .
i 1 4 . 53 .
i 1 6 4 60 .
s
i 1 0 2 48 1.0
i 1 2 . 51 .
i 1 4 . 53 .
i 1 6 4 60 .
</CsScore>
</CsoundSynthesizer>
