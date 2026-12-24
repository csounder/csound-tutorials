<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-virtpitchrandharm-modern.csd: Westminster from Random Partials
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 0, .5, .5, .5, 0, 0)  // HARMONICS 2,3,4
Tab2@global:i = ftgen(2, 0, 512, 10, 0, 0, .5, .5, .5, 0)  // HARMONICS 3,4,5
Tab3@global:i = ftgen(3, 0, 512, 10, 0, 0, 0, .5, .5, .5)  // HARMONICS 4,5,6
Tab4@global:i = ftgen(4, 0, 512, 10, 0, 0, 0, 0, .5, .5, .5, 0, 0)  // HARMONICS 5,6,7
Tab5@global:i = ftgen(5, 0, 512, 10, 0, 0, 0, 0, 0, .5, .5, .5, 0)  // HARMONICS 6,7,8
Tab6@global:i = ftgen(6, 0, 512, 10, 0, 0, 0, 0, 0, 0, .5, .5, .5)  // HARMONICS 7,8,9
Tab7@global:i = ftgen(7, 0, 512, 10, 0, 0, 0, 0, 0, 0, 0, .5, .5, .5, 0, 0)  // HARMONICS 8,9,10
Tab8@global:i = ftgen(8, 0, 512, 10, 0, 0, 0, 0, 0, 0, 0, 0, .5, .5, .5, 0)  // HARMONICS 9,10,11
Tab9@global:i = ftgen(9, 0, 512, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, .5, .5, .5)  // HARMONICS 10,11,12

// virtual pitch with random harmonics

// this demonstration compares the virtual pitch and the timbre of complex tones with low and high har
// monics of a missing fundamental. within three groups (low,medium,high harmonics) the harmonic number
// are randomly chosen. the westminister chime melody is clearly recognizable in all three cases. this
// shows that the virtual-pitch melody is not based on aural tracking of a particular harmonic in the
// successive complex-tone stimuli.
// the tune of the westminister chime is played with tone complexes of three random successive harmon
// ics. in the first presentation harmonic numbers are limited between 2 and 6, then between 5 and 9,
// and finally between 8 and 12.

// header

instr 1

  amp:i = ampdb(p4)
  func:i = p6
  k1:k = linen:k(amp, 0.03, p3, 0.03)
  a1:a = oscili:a(k1, p5, func)
  outs a1 / 7620, a1 / 7620
endin
</CsInstruments>
<CsScore>
// MASKING SPECTRAL AND VIRTUAL PITCH

// RANDOM HARMONICS 2 - 6
t 0 75
//    p1      p2      p3    p4       p5       p6
//inst strt  isus amp ifc    ifunc
i 1    1.00  .5   76  261.63 1
i 1    2.00  .5   76  329.63 3
i 1    3.00  .5   76  293.66 1
i 1    4.00  .75  76  196.00 2
i 1    5.50  .5   76  261.63 2
i 1    6.50  .5   76  293.66 3
i 1    7.50  .5   76  329.63 1
i 1    8.50  .75  76  261.63 2
i 1    10.00 .5   76  329.63 1
i 1    11.00 .5   76  293.66 3
i 1    12.00 .5   76  261.63 2
i 1    13.00 .75  76  196.00 2
i 1    14.50 .5   76  261.63 1
i 1    15.50 .5   76  293.66 1
i 1    16.50 .5   76  329.63 3
i 1    17.50 .75  76  261.63 1
s
// RANDOM HARMONICS 5 - 9

t 0 75
//    p1      p2      p3    p4       p5       p6
//inst strt  isus amp ifc    ifunc
i 1    1.00  .5   76  261.63 4
i 1    2.00  .5   76  329.63 6
i 1    3.00  .5   76  293.66 5
i 1    4.00  .75  76  196.00 5
i 1    5.50  .5   76  261.63 5
i 1    6.50  .5   76  293.66 4
i 1    7.50  .5   76  329.63 6
i 1    8.50  .75  76  261.63 4
i 1    10.00 .5   76  329.63 5
i 1    11.00 .5   76  293.66 6
i 1    12.00 .5   76  261.63 4
i 1    13.00 .75  76  196.00 4
i 1    14.50 .5   76  261.63 5
i 1    15.50 .5   76  293.66 4
i 1    16.50 .5   76  329.63 6
i 1    17.50 .75  76  261.63 6
s
// RANDOM HARMONICS 8 - 12

t 0 75
//    p1      p2      p3    p4       p5       p6
//inst strt  isus amp ifc    ifunc
i 1    1.00  .5   76  261.63 9
i 1    2.00  .5   76  329.63 7
i 1    3.00  .5   76  293.66 7
i 1    4.00  .75  76  196.00 8
i 1    5.50  .5   76  261.63 9
i 1    6.50  .5   76  293.66 7
i 1    7.50  .5   76  329.63 8
i 1    8.50  .75  76  261.63 8
i 1    10.00 .5   76  329.63 9
i 1    11.00 .5   76  293.66 7
i 1    12.00 .5   76  261.63 9
i 1    13.00 .75  76  196.00 7
i 1    14.50 .5   76  261.63 7
i 1    15.50 .5   76  293.66 8
i 1    16.50 .5   76  329.63 9
i 1    17.50 .75  76  261.63 7

e
</CsScore>
</CsoundSynthesizer>
