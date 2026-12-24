<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-glisson-pitch-modern.csd: Grains Become a Tone
// Øyvind Brandtsegg. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 65536, 10, 1)
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)
gSigmoRise@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 270, 1)
gSigmoFall@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 90, 1)
instr 1999         // the end
  event_i "e", 0, 30
endin

instr 1
  amp:k = adsr:k(0.0001, 0.3, 0.5, 0.5)
  amp = amp * ampdbfs(-6)
  samplepos1:a = a(0)
  GrainRate:k = cpsmidinn(p4)
  sync:a = a(0.0)  // (disable external sync)
  GrainDur:k = 1.0
  gdur:k = (GrainDur * 1000) / GrainRate
  a_d_ratio:k = p5
  wavfreq:k = line:k(200, p3, 500)
  wavekey1:k = 1
  wavfm:a = a(0)   // (FM disabled)
  a1:a = partikkel(GrainRate, 0, -1, sync, 0, -1, gSigmoRise, gSigmoFall, 0, a_d_ratio, gdur, amp, -1, wavfreq, 0.5, -1, -1, wavfm, -1, -1, gCosine, 1, 1, 1, -1, 0, gSine, gSine, gSine, gSine, -1, samplepos1, samplepos1, samplepos1, samplepos1, wavekey1, wavekey1, wavekey1, wavekey1, 100)
  outall a1 * 0.86
endin

schedule(1, 0, 1, 48, 0.5)
schedule(1, 1, 1, 51, 0.5)
schedule(1, 2, 1, 53, 0.5)
schedule(1, 3, 1, 55, 0.5)
schedule(1, 4, 3, 58, 0.5)

schedule(1, 8, 1, 48, 0.1)
schedule(1, 9, 1, 51, 0.1)
schedule(1, 10, 1, 53, 0.1)
schedule(1, 11, 1, 55, 0.1)
schedule(1, 12, 3, 58, 0.1)
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
