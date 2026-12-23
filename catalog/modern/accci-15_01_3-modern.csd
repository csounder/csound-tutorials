<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-15_01_3-modern.csd: Pluck with linseg
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab71@global:i = ftgen(71, 0, 1024, 1, "10_02_1.aiff", .2, 0, 0)  // fqr = 10000
Tab72@global:i = ftgen(72, 0, 1024, 1, "10_02_1.aiff", 1.2, 0, 0)  // fqr = 5000
Tab73@global:i = ftgen(73, 0, 1024, 1, "10_02_1.aiff", 2.2, 0, 0)  // fqr = 2500
Tab74@global:i = ftgen(74, 0, 1024, 1, "10_02_1.aiff", 3.2, 0, 0)  // fqr = 2000
Tab75@global:i = ftgen(75, 0, 1024, 1, "10_02_1.aiff", 4.2, 0, 0)  // fqr = 1000
Tab76@global:i = ftgen(76, 0, 1024, 1, "10_02_1.aiff", 5.2, 0, 0)  // fqr = 500
Tab77@global:i = ftgen(77, 0, 1024, 1, "10_02_1.aiff", 6.2, 0, 0)  // fqr = 250
Tab78@global:i = ftgen(78, 0, 1024, 1, "10_02_1.aiff", 7.2, 0, 0)  // fqr = 125
Tab79@global:i = ftgen(79, 0, 1024, 1, "10_02_1.aiff", 8.2, 0, 0)  // fqr = 50
Tab80@global:i = ftgen(80, 0, 1024, 1, "10_02_1.aiff", 9.2, 0, 0)  // fqr = 25

// accci:        15_01_3.orc
// timbre:       plucked string
// synthesis:    Karplus-Strong algorithm(15)
// pluck (01)
// LINSEG envelope,
// varying parameter if1: 10 different sources of random
// numbers, two different buffer sizes (3)
// coded:        jpg 9/92

instr 1       // *****************************************************************
  dur:i = p3
  iamp:i = p4
  ifq:i = p5  // frequency
  buf:i = p6  // buffer size
  if1:i = p7  // various random number sources are called
  meth:i = 1  // simple averaging

  kamp:k = linseg:k(iamp, 8 / 10 * dur, iamp, 2 / 10 * dur, 0)
  a1:a = pluck(kamp, ifq, buf, if1, meth)
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 15_01_3.SCO
// coded: jpg 8/92

// GEN functions
// "10_02_1.aiff contains random noise with center frequency 'fqr'
// changing each second...

//        size GEN  inputfile             start

// score

//             iamp    ifq   ibuf  if1
i 1 0 1 .244 220 128 0  // pluck-made random numbers
i 1 2 2 .    .   .

s

// section 2

//             iamp    ifq   ibuf  if1
i 1 1  1 .244 220 128 71  // random numbers from audio file
i 1 3  . .    .   .   72
i 1 5  . .    .   .   73
i 1 7  . .    .   .   74
i 1 9  . .    .   .   75
i 1 11 . .    .   .   76
i 1 13 . .    .   .   77
i 1 15 . .    .   .   78
i 1 17 . .    .   .   79
i 1 19 . .    .   .   80

s

// section 3: changed ibuf to 1024

//             iamp    ifq   ibuf  if1
i 1 1  1 .244 220 1024 71
i 1 3  . .    .   .    72
i 1 5  . .    .   .    73
i 1 7  . .    .   .    74
i 1 9  . .    .   .    75
i 1 11 . .    .   .    76
i 1 13 . .    .   .    77
i 1 15 . .    .   .    78
i 1 17 . .    .   .    79
i 1 19 . .    .   .    80

e
</CsScore>
</CsoundSynthesizer>
