<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1304-modern.csd: Quad Granular Synthesis
// Allan S. C. Lee. From The Csound Book, chapter 13. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Source@global:i = ftgen(1, 0, 524288, 1, "sine220.aif", 0, 4, 0)  // a 220 Hz sine tone

// one stream of granule, with its 22 numbers read from the score
opcode cloud(amp:k, seed:i, shape:i):(a)
  out:a = granule(amp, p5, p6, p7, p8, p9,   // voices, ratio, direction, threshold, source table
                  p10, p11, p12, p13,        // number of pitches; skip, random skip, length
                  p14, p15, p16, p17,        // gap, random gap %; grain size, random size %
                  p18, p19, seed,            // attack %, decay %; random seed
                  p21, p22, p23, p24, shape) // four pitches; envelope table
  xout(out)
endop

instr 1304                                   // quad granular synthesizer
  env:k = linseg(0, 0.05 * p3, 1, 0.9 * p3, 1, 0.05 * p3, 0)
  amp:k = p4 * env * 0.7
  // for four speakers, set nchnls = 4 and send the clouds to channels 1, 2, 3 and 4
  outch(1, cloud(amp, p20, p25) + cloud(amp, p20 + 0.13, p25),
        2, cloud(amp, p20 + 0.17, p25) + cloud(amp, p20 + 0.33, p25))
endin
</CsInstruments>
<CsScore>
// GRAINS OF 5 MS, GAPS OF 100 MS
//ins   strt  dur  amp    voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1304  0     10   0.105  12      1      1     0    1   4       0     0        10      0.1   30      .005  30       20   20   0.39  1       1.42    0.29    4       0

// GRAINS OF 50 MS, GAPS OF 100 MS
//ins   strt  dur  amp    voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1304  12    10   0.105  12      1      1     0    1   4       0     0        10      0.1   30      .05   30       20   20   0.39  1       1.42    0.29    4       0

// GRAINS OF 50 MS, GAPS OF 10 MS
//ins   strt  dur  amp    voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1304  24    10   0.105  12      1      1     0    1   4       0     0        10      0.01  30      .05   30       20   20   0.39  1       1.42    0.29    4       0
</CsScore>
</CsoundSynthesizer>
