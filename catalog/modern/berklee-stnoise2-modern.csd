<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-stnoise2-modern.csd: Stereo Noise Chords
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  anoise:a = randi:a(0.247, 22000)
  env:k = linseg:k(20000, 0.5, 60, p3 - 2.5, 1700, 2, 1000)
  filt:a = reson(anoise, 0, env, 2)
  noise2:a = randi:a(0.371, 22000)
  filt2:a = reson(noise2, 0, 60, 2)
  kpan:k = linseg:k(1, 0.5, 0, p3 - 2.5, 0.5, 0.7, 0.35, 0.7, 0.65, 0.6, 0.5)

  left:a = (filt * kpan) + (filt2 * (1 - kpan))
  right:a = (filt * (1 - kpan)) + (filt2 * kpan)

  amp:k = linseg:k(1, p3 - 2, 1, 2, 0)

  outs left * amp, right * amp
endin
</CsInstruments>
<CsScore>
i 1 0     8
i 1 8.5   4
i 1 12.9  3
i 1 16.5  6.75
i 1 22.75 5.3
e
</CsScore>
</CsoundSynthesizer>
