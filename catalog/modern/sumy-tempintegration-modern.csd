<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-tempintegration-modern.csd: Short Sounds Are Softer
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // SINE WAVE

// temporal integration

// how does the loudness of an impulsive sound compare with the loudness of a steady sound at the same
// level? numerous experiments have pretty well established that the ear averages sound energy over a
// bout 0.2s (200ms), so loudness grows with duration up to this value. stated another way, loudness
// level increases by 10db when the duration is increased by a factor of 10. the loudness level of
// broadband noise seems to depend somewhat more strongly on stimulus duration than the loudness level
// of pure tones.
// in this demonstration, bursts of broadband noise having durations of 1000, 300,100, 30, 10, 3, and
// 1ms are presented at 8 decreasing levels (0,-16,-20,-24,-28,-32,-36,and -40db) in the presence of
// a broadband masking noise.

// header

instr 1

  amp:i = ampdb(p4)                      // p4 = amplitude in db

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  anoise:a = randi:a(k1, 0.998 * 10010)  // broadband noise 20 - 20khz
  sig:a = oscil:a(anoise, anoise, 1)
  outs sig / 12136, sig / 12136
endin
</CsInstruments>
<CsScore>
// TEMPORAL INTEGRATION
// 1000ms
//    p1      p2      p3     p4
//inst strt dur amp
i 1    1    50  56  // BROADBAND MASKING NOISE
i 1    5    1   80
i 1    6.5  1   64
i 1    8.0  1   60
i 1    9.5  1   56
i 1    11.0 1   52
i 1    12.5 1   48
i 1    14.0 1   44
i 1    15.5 1   40
// 300ms
i 1 17.0 .3 80
i 1 17.8 .3 64
i 1 18.6 .3 60
i 1 19.4 .3 56
i 1 21.2 .3 52
i 1 22.0 .3 48
i 1 22.8 .3 44
i 1 23.6 .3 40
// 100ms
i 1 24.4 .1 80
i 1 25.0 .1 64
i 1 25.6 .1 60
i 1 26.2 .1 56
i 1 26.8 .1 52
i 1 27.4 .1 48
i 1 28.0 .1 44
i 1 28.6 .1 40
// 30ms
i 1 29.2  .03 80
i 1 29.73 .03 64
i 1 30.26 .03 60
i 1 30.79 .03 56
i 1 31.32 .03 52
i 1 31.85 .03 48
i 1 32.38 .03 44
i 1 32.91 .03 40
// 10ms
i 1 33.44 .01 80
i 1 33.95 .01 64
i 1 34.46 .01 60
i 1 34.97 .01 56
i 1 35.48 .01 52
i 1 35.99 .01 48
i 1 36.50 .01 44
i 1 37.01 .01 40
// 3ms
i 1 37.52  .003 80
i 1 38.023 .003 64
i 1 38.526 .003 60
i 1 39.029 .003 56
i 1 39.532 .003 52
i 1 40.035 .003 48
i 1 40.538 .003 44
i 1 41.041 .003 40
// 1ms
i 1 41.544 .001 80
i 1 42.045 .001 64
i 1 42.546 .001 60
i 1 43.047 .001 56
i 1 43.548 .001 52
i 1 44.049 .001 48
i 1 44.550 .001 44
i 1 45.051 .001 40
e
</CsScore>
</CsoundSynthesizer>
