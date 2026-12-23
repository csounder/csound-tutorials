<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-15_01_4-modern.csd: Bottleneck Guitar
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

// accci:        15_01_4.orc
// timbre:       plucked string with bottle neck
// synthesis:    Karplus-Strong algorithm(15)
// PLUCK with imeth=1 (01)
// Pitchbend mechanism, stereo (4)
// coded:        jpg 8/92

instr 1              // *****************************************************************
  dur:i = p3
  iamp:i = p4
  ifq:i = cpspch(p5) // convert pitch to frequency, init pass
  buf:i = p6         // buffer size

  if1:i = p7         // various random number sources are called
  if2:i = p8         // left and right channel use different sources !
  meth:i = 1         // simple averaging
  gliss:i = p9 / 24  // deviation width of pitch

  kamp:k = linseg:k(iamp, 8 / 10 * dur, iamp, 2 / 10 * dur, 0)

  // pitch bend control signal
  kfq:k = expseg:k(1, 5 / 10 * dur, 1 - gliss, 5 / 10 * dur, 1 - gliss)

  a1:a = pluck(kamp, kfq * ifq, buf, if1, meth)
  a2:a = pluck(kamp, kfq * ifq, buf, if2, meth)

  outs a1, a2        // stereo
endin
</CsInstruments>
<CsScore>
// ACCCI: 15_01_4.SCO
// coded: jpg 8/92

// GEN functions
// "10_02_1.aiff" contains random noise with center frequency 'fqr'
// changing each second...

//        size GEN  inputfile            start

// score

//             iamp    ipch  ibuf   if1    if2    igliss
i 1 0 .5 .244 8.00 1024 73 75 3  // major second
i 1 1 .5 .    8.02 1024 73 75 4  // no name

e
</CsScore>
</CsoundSynthesizer>
