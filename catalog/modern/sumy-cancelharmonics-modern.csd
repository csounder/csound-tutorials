<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-cancelharmonics-modern.csd: Cancelled Harmonics
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, .5, .5, .5, .5, .5, .5, .5, .7, .7, .7, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab2@global:i = ftgen(2, 0, 512, 10, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab3@global:i = ftgen(3, 0, 512, 10, .5, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab4@global:i = ftgen(4, 0, 512, 10, .5, .5, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab5@global:i = ftgen(5, 0, 512, 10, .5, .5, .5, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab6@global:i = ftgen(6, 0, 512, 10, .5, .5, .5, .5, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab7@global:i = ftgen(7, 0, 512, 10, .5, .5, .5, .5, .5, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab8@global:i = ftgen(8, 0, 512, 10, .5, .5, .5, .5, .5, .5, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab9@global:i = ftgen(9, 0, 512, 10, .5, .5, .5, .5, .5, .5, .5, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab10@global:i = ftgen(10, 0, 512, 10, .5, .5, .5, .5, .5, .5, .5, .5, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab11@global:i = ftgen(11, 0, 512, 10, .5, .5, .5, .5, .5, .5, .5, .5, .5, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)

// cancelled harmonics

// this demonstration illustrates fourier analysis of a complex tone consisting of 20 harmonics of a
// 200HZ fundamental. it also illustrates how our auditory system, like our other senses, has the abi
// lity to listen to complex sounds in different modes. when we listen "analytically or in an isolative
// way", we hear the different components separately; when we listen "holistically",we focus on the
// whole sound and pay little attention to the components.
// a compex tone is presented to the listener(s), followed by several cancellations and restorations of
// a particular harmonic. this is done for harmonics 1 through 10.

// header

instr 1

  amp:i = ampdbfs(p4)
  func:i = p5

  a1:a = oscili:a(amp, 200, func)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// Harmonics   1   2   3   4   5   6   7   8   9  10  11  12  13  14  15  16  17  18  19  20

// CANCELLED HARMONICS
//    p1      p2      p3    p4       p5
//inst strt dur amp ifunc
i 1    1.0  1.0 -14 1
i 1    2.0  1.0 -14 2
i 1    3.0  1.0 -14 1
i 1    4.0  1.0 -14 2
i 1    5.0  1.0 -14 1
i 1    6.0  1.0 -14 2
i 1    7.0  1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 3
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 3
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 3
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 4
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 4
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 4
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 5
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 5
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 5
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 6
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 6
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 6
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 7
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 7
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 7
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 8
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 8
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 8
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 9
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 9
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 9
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 10
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 10
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 10
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 11
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 11
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 11
i 1 7.0 1.0 -14 1
e
</CsScore>
</CsoundSynthesizer>
