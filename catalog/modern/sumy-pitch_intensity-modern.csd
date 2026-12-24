<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-pitch_intensity-modern.csd: Louder Means Higher or Lower
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // SINE WAVE

// pitch and intensity

// sine waves will be presented at 6 different frequencies to the listener(s) in order to illustrate
// the affect of intensity on the listener(s) perception of pitch. the frequencies are as follows:
// 200HZ, 500HZ, 1000HZ, 3000HZ, 4000HZ, 8000HZ. the envelope for each tone burst will be a simple
// gate with a 5ms. delay and release. each tone will have a duration of 500ms. the six pair of tones
// are presented at each frequency such that the second tone will be 40db higher than the first. a
// noticable pitch change should be audible.

// header

instr 1

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  amp = ampdbfs(p4)

  k1:k = linen:k(amp, 0.05, p3, 0.05)
  a1:a = oscili:a(k1, p5, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// PITCH AND INTENSITY

// CALIBRATION TONE
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    0    8   -45 200
s

//    p1      p2      p3    p4       p5
//inst strt  dur amp freq
i 1    1     .5  -45 200
i 1    1.75  .5  -5  200
i 1    3.25  .5  -45 500
i 1    4.00  .5  -5  500
i 1    5.50  .5  -45 1000
i 1    6.25  .5  -5  1000
i 1    7.75  .5  -45 3000
i 1    8.50  .5  -5  3000
i 1    10.00 .5  -45 4000
i 1    10.75 .5  -5  4000
i 1    12.25 .5  -45 8000
i 1    13.00 .5  -5  8000
</CsScore>
</CsoundSynthesizer>
