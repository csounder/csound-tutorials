<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-virtualpitch-modern.csd: The Missing Fundamental
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)  // FUNDAMENTAL WITH 9 HARMONICS
Tab2@global:i = ftgen(2, 0, 512, 10, 0, .5, .5, .5, .5, .5, .5, .5, .5, .5)  // MISSING FUDAMENTAL
Tab3@global:i = ftgen(3, 0, 512, 10, 0, 0, .5, .5, .5, .5, .5, .5, .5, .5)  // MISSING FUDAMENTAL AND 2ND HARMONIC
Tab4@global:i = ftgen(4, 0, 512, 10, 0, 0, 0, .5, .5, .5, .5, .5, .5, .5)  // MISSING FUNDAMENTAL AND 2ND AND 3RD
Tab5@global:i = ftgen(5, 0, 512, 10, 0, 0, 0, 0, .5, .5, .5, .5, .5, .5)  // MISSING FUNDAMENTAL AND 2ND - 4TH
Tab6@global:i = ftgen(6, 0, 512, 10, 0, 0, 0, 0, 0, .5, .5, .5, .5, .5)  // MISSING FUNDAMENTAL AND 2ND - 5TH
Tab7@global:i = ftgen(7, 0, 512, 10, 0, 0, 0, 0, 0, 0, .5, .5, .5, .5)  // MISSING FUNDAMENTAL AND 2ND - 6TH
Tab8@global:i = ftgen(8, 0, 512, 10, 0, 0, 0, 0, 0, 0, 0, .5, .5, .5)  // MISSING FUNDAMENTAL AND 2ND - 7TH
Tab9@global:i = ftgen(9, 0, 512, 10, 0, 0, 0, 0, 0, 0, 0, 0, .5, .5)  // MISSING FUNDAMENTAL AND 2ND - 8TH
Tab10@global:i = ftgen(10, 0, 512, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, .5)  // MISSING FUNDAMENTAL AND 2ND - 9TH

// virtual pitch

// One of the most remarkable properties of the auditory system is its ability to extract pitch from
// complex tones. When the complex tone consists of a given number of harmonically related partials,
// the pitch corresponds to the 'missing fundamental'. This pitch is often referred to as "pitch of
// the missing fundamental", "virtual pitch", or "musical pitch".
// A complex tone consisting of 10 harmonics of 200Hz having equal amplitude will be presented to the l
// listener(s), first with all harmonics, then without the fundamental, then without the two lowest
// harmonics,etc. Does the pitch of the complex tone change?

// header

instr 1

  amp:i = ampdb(p4)
  func:i = p6

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  a1:a = oscili:a(k1, p5, func)
  outall a1 / 12136
endin
</CsInstruments>
<CsScore>
// VIRTUAL PITCH
//    p1      p2      p3    p4       p5       p6
//inst strt dur iamp freq ifunc
i 1    1.00 .75 80   200  1
i 1    2.00 .75 80   200  2
i 1    3.00 .75 80   200  3
i 1    4.00 .75 80   200  4
i 1    5.00 .75 80   200  5
i 1    6.00 .75 80   200  6
i 1    7.00 .75 80   200  7
</CsScore>
</CsoundSynthesizer>
