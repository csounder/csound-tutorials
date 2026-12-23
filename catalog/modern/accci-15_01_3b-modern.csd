<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-15_01_3b-modern.csd: Pluck: Length and Frequency
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab73@global:i = ftgen(73, 0, 1024, 1, "10_02_1.aiff", 2.2, 0, 0)  // fqr = 2500

// accci:        15_01_3b.orc
// timbre:       plucked string
// synthesis:    Karplus-Strong algorithm(15)
// pluck (01)
// varying duration and frequency on a single buffer (3B)
// coded:        jpg 8/92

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
// ACCCI: 15_01_3B.SCO
// coded: jpg 8/92

// GEN functions
// "10_02_1.aiff" contains random noise with center frequency 'fqr'
// changing each second...

//        size GEN  inputfile            start

// score

//             iamp    ifq   ibuf  if1
i 1 0   1  .244 220  1024 73
i 1 1   .1 .    2490 .    .
i 1 1.1 .1 .    2200 .    .
i 1 1.2 .1 .    235  .    .
i 1 2   .5 .    7800 .    .

e
</CsScore>
</CsoundSynthesizer>
