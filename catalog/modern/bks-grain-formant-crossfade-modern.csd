<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-grain-formant-crossfade-modern.csd: Step from Harmonic to Harmonic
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
  amp:k = linen:k(1, 0.1, p3, 0.1)
  amp = amp * ampdbfs(-3)
  samplepos1:a = a(0)
  // invert phase to retain constant
  // power during crossfade
  samplepos2:a = a(0.5)
  samplepos3:a = a(0)
  GrainRate:k = p4
  sync:a = a(0.0)  // (disable external sync)
  GrainDur:k = 1.0
  gdur:k = (GrainDur * 1000) / GrainRate
  a_d_ratio:k = 0.5
  wavfm:a = a(0)   // (FM disabled)
  wavfreq:k = 1
  wavekey1:k = p4 * 2
  wavekey2:k = p4 * 3
  wavekey3:k = p4 * 4
  // crossface by using wave mix masks
  waveamptab:i = ftgentmp(0, 0, 32, -2, 0, 0, 0, 0, 0, 0, 0)
  amp1:k = linseg:k(1, 1, 1, 2, 0, 4, 0)
  amp2:k = linseg:k(0, 1, 0, 2, 1, 1, 1, 2, 0, 2, 0)
  amp3:k = linseg:k(0, 4, 0, 2, 1, 1, 1)
  tablew amp1, 2, waveamptab
  tablew amp2, 3, waveamptab
  tablew amp3, 4, waveamptab
  a1:a = partikkel(GrainRate, 0, -1, sync, 0, -1, gSigmoRise, gSigmoFall, 0, a_d_ratio, gdur, amp, -1, wavfreq, 0.5, -1, -1, wavfm, -1, -1, gCosine, 1, 1, 1, -1, 0, gSine, gSine, gSine, gSine, waveamptab, samplepos1, samplepos2, samplepos3, samplepos1, wavekey1, wavekey2, wavekey3, wavekey1, 100)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 7 200
</CsScore>
</CsoundSynthesizer>
