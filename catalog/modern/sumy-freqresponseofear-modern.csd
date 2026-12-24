<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-freqresponseofear-modern.csd: How Your Ear Hears Frequencies
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // Sine wave

// frequency response of the ear
// although sounds with a greater sound pressure level usually sound louder, this is not always the case.
// the sensitivity of the ear varies with the frequency and the quality of the sound. many years ago
// fletcher and munson (1933) determined curves of equal loudness for pure tones (that is, tones of a
// single frequency). these curves or similar curves can usually be found in acoustic textbooks. these
// demonstrate the relative insensitivity of the ear to low intensity levels. hearing sensitivity reach
// es a maximum around 4000HZ, which is near the first resonance frequency of the outer ear canal, and
// again peaks around 13khz, the frequency of the second resonance.
// in this demonstration, we compare the thresholds of audibility (in a room) of tones having frequen
// cies of 125, 250, 500, 1000, 2000, 4000, and 8000HZ. the tones are 100ms in length and decrease in 10
// steps of -5db.
// first adjust the level of the calibration tone so that it is just audible.
// header

instr 1

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  a1:a = oscili:a(k1, freq, 1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// FREQUENCY RESPONSE OF THE EAR

//    p1      p2      p3     p4      p5
//inst strt dur amp   ifreq
i 1    1.0  10  -31.4 1000  // CALIBRATION TONE
s
// 5dB DECRIMENTS

//    p1      p2      p3     p4      p5
//inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  125
i 1    1.4  .1  -6.4  125
i 1    1.8  .1  -11.4 125
i 1    2.2  .1  -16.4 125
i 1    2.6  .1  -21.4 125
i 1    3.0  .1  -26.4 125
i 1    3.4  .1  -31.4 125
i 1    3.8  .1  -36.4 125
i 1    4.2  .1  -41.4 125
i 1    4.6  .1  -46.4 125
i 1    5.0  .1  -51.4 125
s
//    p1      p2      p3     p4      p5
//inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  250
i 1    1.4  .1  -6.4  250
i 1    1.8  .1  -11.4 250
i 1    2.2  .1  -16.4 250
i 1    2.6  .1  -21.4 250
i 1    3.0  .1  -26.4 250
i 1    3.4  .1  -31.4 250
i 1    3.8  .1  -36.4 250
i 1    4.2  .1  -41.4 250
i 1    4.6  .1  -46.4 250
i 1    5.0  .1  -51.4 250
s
//    p1      p2      p3     p4      p5
//inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  500
i 1    1.4  .1  -6.4  500
i 1    1.8  .1  -11.4 500
i 1    2.2  .1  -16.4 500
i 1    2.6  .1  -21.4 500
i 1    3.0  .1  -26.4 500
i 1    3.4  .1  -31.4 500
i 1    3.8  .1  -36.4 500
i 1    4.2  .1  -41.4 500
i 1    4.6  .1  -46.4 500
i 1    5.0  .1  -51.4 500
s
//    p1      p2      p3     p4      p5
//inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  1000
i 1    1.4  .1  -6.4  1000
i 1    1.8  .1  -11.4 1000
i 1    2.2  .1  -16.4 1000
i 1    2.6  .1  -21.4 1000
i 1    3.0  .1  -26.4 1000
i 1    3.4  .1  -31.4 1000
i 1    3.8  .1  -36.4 1000
i 1    4.2  .1  -41.4 1000
i 1    4.6  .1  -46.4 1000
i 1    5.0  .1  -51.4 1000
s
//    p1      p2      p3     p4      p5
//inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  2000
i 1    1.4  .1  -6.4  2000
i 1    1.8  .1  -11.4 2000
i 1    2.2  .1  -16.4 2000
i 1    2.6  .1  -21.4 2000
i 1    3.0  .1  -26.4 2000
i 1    3.4  .1  -31.4 2000
i 1    3.8  .1  -36.4 2000
i 1    4.2  .1  -41.4 2000
i 1    4.6  .1  -46.4 2000
i 1    5.0  .1  -51.4 2000
s
//    p1      p2      p3     p4      p5
//inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  4000
i 1    1.4  .1  -6.4  4000
i 1    1.8  .1  -11.4 4000
i 1    2.2  .1  -16.4 4000
i 1    2.6  .1  -21.4 4000
i 1    3.0  .1  -26.4 4000
i 1    3.4  .1  -31.4 4000
i 1    3.8  .1  -36.4 4000
i 1    4.2  .1  -41.4 4000
i 1    4.6  .1  -46.4 4000
i 1    5.0  .1  -51.4 4000
s
//    p1      p2      p3     p4      p5
//inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  8000
i 1    1.4  .1  -6.4  8000
i 1    1.8  .1  -11.4 8000
i 1    2.2  .1  -16.4 8000
i 1    2.6  .1  -21.4 8000
i 1    3.0  .1  -26.4 8000
i 1    3.4  .1  -31.4 8000
i 1    3.8  .1  -36.4 8000
i 1    4.2  .1  -41.4 8000
i 1    4.6  .1  -46.4 8000
i 1    5.0  .1  -51.4 8000
e
</CsScore>
</CsoundSynthesizer>
