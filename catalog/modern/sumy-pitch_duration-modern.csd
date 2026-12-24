<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-pitch_duration-modern.csd: From Click to Tone
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // SINE WAVE

// pitch and duration

// sine waves will be presented at 3 different frequencies to the listener(s) in order to illustrate
// the relationship between pitch salience and duration. the frequencies are as follows: 300HZ,
// 1000HZ, and 3000HZ. each tone will be presented in bursts of 1, 2, 4, 8, 16, 32, 64, and 128 per
// iods. you should perceive a change from a click to a tone.

// header

instr 1

  del:i = p6                // p4 = amplitude in db
  rel:i = p7                // p5 = frequency
  sus:i = p3 - (del + rel)  // p6 = attack of envelope
  amp:i = ampdb(p4)         // p7 = release of envelope

  k1:k = linen:k(amp, p6, p3, p7)
  a1:a = oscili:a(k1, p5, 1)
  outall a1 / 3855
endin
</CsInstruments>
<CsScore>
// PITCH AND DURATION
//    p1      p2      p3    p4       p5       p6      p7
//inst strt  dur  amp freq atk rel
i 1    1.00  .003 66  300  0   0
i 1    1.253 .006 66  300  0   0
i 1    1.509 .013 66  300  0   0
i 1    1.772 .024 66  300  0   0
i 1    2.046 .053 66  300  0   0
i 1    2.349 .106 66  300  0   0
i 1    2.705 .213 66  300  0   0
i 1    3.168 .426 66  300  0   0
s
//    p1      p2      p3    p4       p5       p6      p7
//inst strt  dur  amp freq atk rel
i 1    1.00  .001 70  1000 0   0
i 1    1.253 .002 70  1000 0   0
i 1    1.509 .004 70  1000 0   0
i 1    1.772 .008 70  1000 0   0
i 1    2.046 .016 70  1000 0   0
i 1    2.349 .032 70  1000 0   0
i 1    2.705 .064 70  1000 0   0
i 1    3.168 .128 70  1000 0   0
s
//    p1      p2      p3     p4       p5       p6      p7
//inst strt  dur   amp freq atk rel
i 1    1.00  .0003 63  3000 0   0
i 1    1.253 .0006 63  3000 0   0
i 1    1.509 .0013 63  3000 0   0
i 1    1.772 .0024 63  3000 0   0
i 1    2.046 .0053 63  3000 0   0
i 1    2.349 .0106 63  3000 0   0
i 1    2.705 .0213 63  3000 0   0
i 1    3.168 .0426 63  3000 0   0
</CsScore>
</CsoundSynthesizer>
