<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-asymaskpulsetones-modern.csd: Masking: Low Hides High
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// asymmetry of masking by pulsed tones
// a pure tone masks tones of higher frequency more effectively than tones of low
// frequency. this maybe explained by reference to the simplified response of the
// basilar membtrane for two pure tones a and b.
// this demonstration uses tones of 1200HZ and 2000HZ, presented as 200ms tone
// bursts separated by 100ms. the test tone, which appears every other pulse, de
// creases in 10 steps of 5db, except the first step which is 15db.

// masker
// 200MS        100MS

// test tone
// 200MS

// header

instr 1

  amp:i = ampdbfs(p4)
  k1:k = linen:k(amp, 0.01, p3, 0.01)
  a1:a = oscili:a(k1, p5, 1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// ASYMMETRY OF MASKING BY PULSED TONES
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    1.0  .2  -15 1200
i 1    1.3  .2  -15 1200
i 1    1.3  .2  -15 2000
i 1    1.6  .2  -15 1200
i 1    1.9  .2  -15 1200
i 1    1.9  .2  -30 2000
i 1    2.2  .2  -15 1200
i 1    2.5  .2  -15 1200
i 1    2.5  .2  -35 2000
i 1    2.8  .2  -15 1200
i 1    3.1  .2  -15 1200
i 1    3.1  .2  -40 2000
i 1    3.4  .2  -15 1200
i 1    3.7  .2  -15 1200
i 1    3.7  .2  -45 2000
i 1    4.0  .2  -15 1200
i 1    4.3  .2  -15 1200
i 1    4.3  .2  -50 2000
i 1    4.6  .2  -15 1200
i 1    4.9  .2  -15 1200
i 1    4.9  .2  -55 2000
i 1    5.2  .2  -15 1200
i 1    5.5  .2  -15 1200
i 1    5.5  .2  -60 2000
i 1    5.8  .2  -15 1200
i 1    6.1  .2  -15 1200
i 1    6.1  .2  -65 2000
i 1    6.4  .2  -15 1200
i 1    6.7  .2  -15 1200
i 1    6.7  .2  -70 2000
i 1    7.0  .2  -15 1200
i 1    7.3  .2  -15 1200
i 1    7.3  .2  -75 2000
s
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    1.0  .2  -15 2000
i 1    1.3  .2  -15 2000
i 1    1.3  .2  -15 1200
i 1    1.6  .2  -15 2000
i 1    1.9  .2  -15 2000
i 1    1.9  .2  -30 1200
i 1    2.2  .2  -15 2000
i 1    2.5  .2  -15 2000
i 1    2.5  .2  -35 1200
i 1    2.8  .2  -15 2000
i 1    3.1  .2  -15 2000
i 1    3.1  .2  -40 1200
i 1    3.4  .2  -15 2000
i 1    3.7  .2  -15 2000
i 1    3.7  .2  -45 1200
i 1    4.0  .2  -15 2000
i 1    4.3  .2  -15 2000
i 1    4.3  .2  -50 1200
i 1    4.6  .2  -15 2000
i 1    4.9  .2  -15 2000
i 1    4.9  .2  -55 1200
i 1    5.2  .2  -15 2000
i 1    5.5  .2  -15 2000
i 1    5.5  .2  -60 1200
i 1    5.8  .2  -15 2000
i 1    6.1  .2  -15 2000
i 1    6.1  .2  -65 1200
i 1    6.4  .2  -15 2000
i 1    6.7  .2  -15 2000
i 1    6.7  .2  -70 1200
i 1    7.0  .2  -15 2000
i 1    7.3  .2  -15 2000
i 1    7.3  .2  -75 1200
e
</CsScore>
</CsoundSynthesizer>
