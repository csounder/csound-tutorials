<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-jnd-modern.csd: The Smallest Difference in Pitch
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, .4, .1, .2)  // SIMPLE TONE

// frequency difference limen

// the ability to distinguish between two nearly equal stimuli is often characterized by a "difference
// limen " or "just noticeable difference"(jnd). two stimuli cannot be distinguished from one another
// if they differ by less than jnd. the jnd for pitch has been found to depend on the frequency, the
// sound level, the duration of the tone, and the suddenness of the frequency change. typically, it
// is found to be about 1/30 of the critical bandwidth at the same frequency.
// in this demonstration, 10 groups of 4 tone pairs are presented. for each pair, the second tone may
// be higher (a) or lower (b) than the first tone. pairs are presented in random order within each
// group, and thefrequency difference decreases by 1 HZ in successive groupthe tones, 500ms long are
// separated by 250ms. following is the order of pairs within each group, where a represents (f,f+ *f),
// b represents (f+ *f,f) and f equals 1000HZ.

// group     *f (HZ)      key
// 1         10         A,B,A,A
// 2          9         A,B,B,B
// 3          8         B,A,A,B
// 4          7         B,A,A,B
// 5          6         A,B,A,B
// 6          5         A,B,A,A
// 7          4         B,B,A,A
// 8          3         A,B,A,B
// 9          2         B,B,B,A
// 10          1         B,A,A,B

// header

instr 1

  amp:i = ampdb(p4)  // p4 = amplitude in db
  freq:i = p5        // p5 = frequency

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  a1:a = oscili:a(k1, freq, 1)
  outs a1 / 7620, a1 / 7620
endin
</CsInstruments>
<CsScore>
// JND SC

// GROUP 1
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    0.00 .5  76  1000
i 1    .75  .5  76  1010
i 1    2.00 .5  76  1010
i 1    2.75 .5  76  1000
i 1    4.00 .5  76  1000
i 1    4.75 .5  76  1010
i 1    6.00 .5  76  1000
i 1    6.75 .5  76  1010
s

// GROUP 2
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    2.00 .5  76  1000
i 1    2.75 .5  76  1009
i 1    4.00 .5  76  1009
i 1    4.75 .5  76  1000
i 1    6.00 .5  76  1009
i 1    6.75 .5  76  1000
i 1    8.00 .5  76  1009
i 1    8.75 .5  76  1000
s

// GROUP 3
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    2.00 .5  76  1008
i 1    2.75 .5  76  1000
i 1    4.00 .5  76  1000
i 1    4.75 .5  76  1008
i 1    6.00 .5  76  1000
i 1    6.75 .5  76  1008
i 1    8.00 .5  76  1008
i 1    8.75 .5  76  1000
s

// GROUP 4
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    2.00 .5  76  1007
i 1    2.75 .5  76  1000
i 1    4.00 .5  76  1000
i 1    4.75 .5  76  1007
i 1    6.00 .5  76  1000
i 1    6.75 .5  76  1007
i 1    8.00 .5  76  1007
i 1    8.75 .5  76  1000
s

// GROUP 5
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    2.00 .5  76  1000
i 1    2.75 .5  76  1006
i 1    4.00 .5  76  1006
i 1    4.75 .5  76  1000
i 1    6.00 .5  76  1000
i 1    6.75 .5  76  1006
i 1    8.00 .5  76  1006
i 1    8.75 .5  76  1000
s

// GROUP 6
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    2.00 .5  76  1000
i 1    2.75 .5  76  1005
i 1    4.00 .5  76  1005
i 1    4.75 .5  76  1000
i 1    6.00 .5  76  1000
i 1    6.75 .5  76  1005
i 1    8.00 .5  76  1000
i 1    8.75 .5  76  1005
s

// GROUP 7
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    2.00 .5  76  1004
i 1    2.75 .5  76  1000
i 1    4.00 .5  76  1004
i 1    4.75 .5  76  1000
i 1    6.00 .5  76  1000
i 1    6.75 .5  76  1004
i 1    8.00 .5  76  1000
i 1    8.75 .5  76  1004
s

// GROUP 8
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    2.00 .5  76  1000
i 1    2.75 .5  76  1003
i 1    4.00 .5  76  1003
i 1    4.75 .5  76  1000
i 1    6.00 .5  76  1000
i 1    6.75 .5  76  1003
i 1    8.00 .5  76  1003
i 1    8.75 .5  76  1000
s

// GROUP 9
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    2.00 .5  76  1002
i 1    2.75 .5  76  1000
i 1    4.00 .5  76  1002
i 1    4.75 .5  76  1000
i 1    6.00 .5  76  1002
i 1    6.75 .5  76  1000
i 1    8.00 .5  76  1000
i 1    8.75 .5  76  1002
s

// GROUP 10
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    2.00 .5  76  1001
i 1    2.75 .5  76  1000
i 1    4.00 .5  76  1000
i 1    4.75 .5  76  1001
i 1    6.00 .5  76  1000
i 1    6.75 .5  76  1001
i 1    8.00 .5  76  1001
i 1    8.75 .5  76  1000
e
</CsScore>
</CsoundSynthesizer>
