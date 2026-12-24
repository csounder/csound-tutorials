<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-experiment1sones-modern.csd: What Is Twice as Loud?
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SINE WAVE

// doubling of loudness
// the "sone" is defined as the loudness of a 1000HZ tone at 40db( a loudness level of 40 phons). for
// loudness levels of 40 phons or greater, the relationship between loudness s in sones and loudness
// level l(s) in phons recommended by the international standards organization (iso) is s = 2 raised to
// {l(s) - 40}/10. an equivalent expression for loudness s that avoids the use of l(s) is s = cp raised
// to the 0.6, where p is the sound pressure and c depends on the frequency. the above equations are
// based on the work of s.s. stevens, which indicated a doubling of loudness for a 10db increases in
// sound pressure level. some investigators, however, have found a doubling of loudness for a 6db in
// crease in sound pressure level (warren, 1970). this suggests the use of the formula in which loudness
// is proportional to sound pressure (howes, 1974): ss = k{p - p(0)}, where p is the sound pressure and
// p(0) is the pressure at some threshold level.
// this controversy actuated me to conduct my own experiment, evaluate the results, and draw my "own"
// conclusions. what is presented to the listener is noise and 5000HZ tone pairs at varied decibel
// levels. the first tone will remain at a constant of 70db, while the second of the tone pair will vary
// from +6db - +15db. the tones are .3 seconds each. a calibration tone of 7 seconds is provided before
// each section with noise and 5000HZ.
// header

instr 1

  amp:i = ampdb(p4)                      // p4 = amplitude in db
  freq:i = p5                            // p5 = frequency

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  a1:a = oscili:a(k1, freq, 1)
  outs a1 / 32768, a1 / 32768
endin

instr 2

  amp:i = ampdb(p4)                      // p4 = amplitude in db

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  anoise:a = randi:a(k1, 0.998 * 10010)  // broadband noise 20 - 20khz
  sig:a = oscil:a(anoise, anoise, 1)
  outs sig / 32768, sig / 32768
endin
</CsInstruments>
<CsScore>
// BROADBAND NOISE
//    p1      p2      p3     p4
//inst strt dur amp
i 2    1.0  7   70  // CALIBRATION NOISE
s
// 6DB - 15DB ACCRETION
//    p1      p2      p3     p4
//inst strt dur amp
i 2    1.0  .3  70
i 2    1.40 .3  76
s
i 2 1.0  .3 70
i 2 1.40 .3 76.5
s
i 2 1.0  .3 70
i 2 1.40 .3 77
s
i 2 1.0  .3 70
i 2 1.40 .3 77.5
s
i 2 1.0  .3 70
i 2 1.40 .3 78
s
i 2 1.0  .3 70
i 2 1.40 .3 78.5
s
i 2 1.0  .3 70
i 2 1.40 .3 79
s
i 2 1.0  .3 70
i 2 1.40 .3 79.5
s
i 2 1.0  .3 70
i 2 1.40 .3 80
s
i 2 1.0  .3 70
i 2 1.40 .3 80.5
s
i 2 1.0  .3 70
i 2 1.40 .3 81
s
i 2 1.0  .3 70
i 2 1.40 .3 81.5
s
i 2 1.0  .3 70
i 2 1.40 .3 82
s
i 2 1.0  .3 70
i 2 1.40 .3 82.5
s
i 2 1.0  .3 70
i 2 1.40 .3 83
s
i 2 1.0  .3 70
i 2 1.40 .3 83.5
s
i 2 1.0  .3 70
i 2 1.40 .3 84
s
i 2 1.0  .3 70
i 2 1.40 .3 84.5
s
i 2 1.0  .3 70
i 2 1.40 .3 85
s

// 5000Hz
//    p1      p2      p3     p4      p5
//inst strt dur amp ifreq
i 1    1.0  7   70  5000  // CALIBRATION TONE
s
// 6DB - 15DB ACCRETION
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 76 5000
s
i 1 1.0  .3 70   5000
i 1 1.40 .3 76.5 5000
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 77 5000
s
i 1 1.0  .3 70   5000
i 1 1.40 .3 77.5 5000
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 78 5000
s
i 1 1.0  .3 70   5000
i 1 1.40 .3 78.5 5000
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 79 5000
s
i 1 1.0  .3 70   5000
i 1 1.40 .3 79.5 5000
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 80 5000
s
i 1 1.0  .3 70   5000
i 1 1.40 .3 80.5 5000
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 81 5000
s
i 1 1.0  .3 70   5000
i 1 1.40 .3 81.5 5000
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 82 5000
s
i 1 1.0  .3 70   5000
i 1 1.40 .3 82.5 5000
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 83 5000
s
i 1 1.0  .3 70   5000
i 1 1.40 .3 83.5 5000
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 84 5000
s
i 1 1.0  .3 70   5000
i 1 1.40 .3 84.5 5000
s
i 1 1.0  .3 70 5000
i 1 1.40 .3 85 5000
e
</CsScore>
</CsoundSynthesizer>
