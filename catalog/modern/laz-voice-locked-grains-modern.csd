<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-voice-locked-grains-modern.csd: Grains That Keep the Vowels
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 65536, 10, 1)
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)
gSigmoRise@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 270, 1)
gSigmoFall@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 90, 1)
gSoundfile@global:i = ftgen(0, 0, 0, 1, "virtualsound_voice.wav", 0, 0, 0)

instr 1
  amp:k = adsr:k(0.0001, 0.3, 0.5, 0.5)
  amp = amp * ampdbfs(-6)
  soundDur:i = filelen("virtualsound_voice.wav")
  samplepos1:a = phasor:a(1 / soundDur)
  ref:a loscil 1, 1, gSoundfile, 1
  cps:k, krms:k pitchamdf ref, 100, 800
  GrainRate:k = limit:k(cps, 100, 800)
  sync:a = a(0.0)  // (disable external sync)
  GrainDur:k = 2.0
  gdur:k = (GrainDur * 1000) / GrainRate
  a_d_ratio:k = 0.5
  wavfreq:k = semitone(p4)
  wavekey1:k = 1 / soundDur
  wavfm:a = a(0)   // (FM disabled)
  a1:a = partikkel(GrainRate, 0, -1, sync, 0, -1, gSigmoRise, gSigmoFall, 0, a_d_ratio, gdur, amp, -1, wavfreq, 0.5, -1, -1, wavfm, -1, -1, gCosine, 1, 1, 1, -1, 0, gSoundfile, gSoundfile, gSoundfile, gSoundfile, -1, samplepos1, samplepos1, samplepos1, samplepos1, wavekey1, wavekey1, wavekey1, wavekey1, 100)
  outall a1 * 0.7
endin
</CsInstruments>
<CsScore>
i 1 0  5 0
i 1 5  5 4
i 1 10 5 8
i 1 15 5 -4
i 1 20 5 -8
e
</CsScore>
</CsoundSynthesizer>
