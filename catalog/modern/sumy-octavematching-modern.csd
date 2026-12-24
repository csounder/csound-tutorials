<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-octavematching-modern.csd: Which Octave Is Right?
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, .4, .1, .2)  // SIMPLE TONE

// octave matching
// experiments on octave matching usually indicate a preference for ratios that are greater than 2.0.
// this preference for stretched octaves is not well understood. it is only partly related to our exper
// ience with hearing stretch-tuned pianos. more likely, it is related to the phenomenon we encountered
// in "influence of masking noise on pitch"., although in that demonstration the tones are presented al
// ternately rather than simultaneously.
// in this demonstration, a 500HZ tone of one second duration alternates with another tone that varies
// from 985 to 1035HZ in steps of 5HZ. which one sounds like a correct octave? most listeners will pro
// bably select a tone somewhere around 1010HZ.

// header

instr 1

  amp:i = ampdb(p4)  // p4 = amplitude in db
  freq:i = p5        // p5 = frequency

  k1:k = linen:k(amp, 0.03, p3, 0.03)
  a1:a = oscili:a(k1, freq, 1)
  outs a1 / 12136, a1 / 12136
endin
</CsInstruments>
<CsScore>
// OCTAVE MATCHING

//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    1.0  1.0 80  500
i 1    2.5  1.0 80  985
i 1    4.0  1.0 80  500
i 1    5.5  1.0 80  990
i 1    7.0  1.0 80  500
i 1    8.5  1.0 80  995
i 1    10.0 1.0 80  500
i 1    11.5 1.0 80  1000
i 1    13.0 1.0 80  500
i 1    14.5 1.0 80  1005
i 1    16.0 1.0 80  500
i 1    17.5 1.0 80  1010
i 1    19.0 1.0 80  500
i 1    20.5 1.0 80  1015
i 1    22.0 1.0 80  500
i 1    23.5 1.0 80  1020
i 1    25.0 1.0 80  500
i 1    26.5 1.0 80  1025
i 1    28.0 1.0 80  500
i 1    29.5 1.0 80  1030
i 1    31.0 1.0 80  500
i 1    32.5 1.0 80  1035
e
</CsScore>
</CsoundSynthesizer>
