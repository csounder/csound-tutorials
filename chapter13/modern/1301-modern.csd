<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1301-modern.csd: Granular Synthesis with One Output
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

instr 1301                                   // simple granular synthesizer
  env:k = linseg(0, 0.05 * p3, 1, 0.9 * p3, 1, 0.05 * p3, 0)
  outall(cloud(p4 * env, p20, p25))
endin
</CsInstruments>
<CsScore>
// GRAINS OF 5 MS, GAPS OF 100 MS
//ins   strt  dur  amp    voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1301  0     10   0.105  12      1      1     0    1   4       0     0        10      0.1   30      .005  30       20   20   0.39  1       1.42    0.29    4       0

// GRAINS OF 50 MS, GAPS OF 100 MS
//ins   strt  dur  amp    voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1301  12    10   0.105  12      1      1     0    1   4       0     0        10      0.1   30      .05   30       20   20   0.39  1       1.42    0.29    4       0

// GRAINS OF 50 MS, GAPS OF 10 MS
//ins   strt  dur  amp    voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1301  24    10   0.105  12      1      1     0    1   4       0     0        10      0.01  30      .05   30       20   20   0.39  1       1.42    0.29    4       0
</CsScore>
</CsoundSynthesizer>
