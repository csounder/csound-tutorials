<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-octave-by-pitch-modern.csd: Another Pitch for Every Second Grain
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
  GrainDur:k = 0.5
  gdur:k = (GrainDur * 1000) / GrainRate
  a_d_ratio:k = 0.5
  wavfreq:k = GrainRate * 2
  wavekey1:k = 1
  wavfm:a = a(0)   // (FM disabled)
  randommask:k = 0

  // pitch masking tables
  wavfreqstarttab:i = ftgentmp(0, 0, 16, -2, 0, 1, 1, 1)
  wavfreqendtab:i = ftgentmp(0, 0, 16, -2, 0, 1, 1, 1)

  octaviation:k = linseg:k(1, 0.5, 1, p3 - 0.5, 2)
  tablew octaviation, 2, wavfreqstarttab
  tablew octaviation, 2, wavfreqendtab

  a1:a = partikkel(GrainRate, 0, -1, sync, 0, -1, gSigmoRise, gSigmoFall, 0, a_d_ratio, gdur, amp, -1, wavfreq, 0.5, wavfreqstarttab, wavfreqendtab, wavfm, -1, -1, gCosine, 1, 1, 1, -1, randommask, gSine, gSine, gSine, gSine, -1, samplepos1, samplepos1, samplepos1, samplepos1, wavekey1, wavekey1, wavekey1, wavekey1, 100)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 2 48
i 1 2 . 51
i 1 4 . 53
i 1 6 4 60
</CsScore>
</CsoundSynthesizer>
