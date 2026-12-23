<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-80_01_1c-modern.csd: Flute Melody, Version C
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // fundamental
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .2, .08, .07)  // four harmonics
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, .4, .2, .1, .1, .05)  // six harmonics
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 1, 0, 49, .2, 90, .6, 40, .99, 25, .9, 45, .5, 50, .25, 50, .12, 50, .06, 50, .02, 62, 0)
Tab5@global:i = ftgen(5, 0, 512, 7, 0, 1, 0, 49, .2, 100, .6, 50, .99, 150, .2, 162, 0)
Tab6@global:i = ftgen(6, 0, 512, 7, 0, 1, 0, 49, .2, 200, .5, 100, .2, 162, 0)
Tab7@global:i = ftgen(7, 0, 512, 7, 0, 1, 0, 79, .5, 60, .5, 20, .99, 120, .4, 140, .6, 92, 0)
Tab8@global:i = ftgen(8, 0, 512, 7, 0, 1, 0, 149, .4, 200, .99, 50, .5, 50, .24, 62, 0)
Tab9@global:i = ftgen(9, 0, 512, 7, 0, 1, .895, 511, .99)  // gen07 line segments 10% rise
Tab10@global:i = ftgen(10, 0, 512, 7, 0, 1, .99, 511, .99)  // 0% rise
Tab12@global:i = ftgen(12, 0, 512, 9, 1, .26, 0)  // fundamental at .26
Tab13@global:i = ftgen(13, 0, 512, 9, 1, .3, 0)  // fundamental at .3

// accci:     80_01_1c.orc
// timbre:    flute-like
// synthesis: other instruments(80)
// twin instruments(1)
// note:      playing only i2: LFO on frequency
// source:    #100 Flute-like Melody, Risset(1969)
// coded:     jpg 8/93

instr 2                                // ****************************************************************
  dur:i = p3
  if1:i = p4
  amp2:i = p5                          // FM
  if2:i = p6
  amp3:i = p7                          // AM
  if3:i = p8

  a3:a = oscili:a(amp3, 1 / dur, if3)  // k3: AM control
  a2:a = oscili:a(amp2, 1 / dur, if2)  // k2: FM control
  a1:a = oscili:a(a3, a2, if1)         // sinus wave
  outall a1 * 10

endin
</CsInstruments>
<CsScore>
// ACCCI: 80_01_1C.SCO
// note: plays instrument 2 only
// coded: jpg 8/93

// GEN functions
// waveforms: Instrument 1

// amplitude envelope functions: instrument 1 & 2

// pitch envelope functions: instrument 2

// DC bias functions

// score
// FM -- -- AM
//  instr 2   if1 iamp2 if2 iamp3  if3
i 2 .88   .12 1   988   10  .0366  8
i 2 1     .7  1   1107  10  .00916 8
i 2 4.5   .15 1   1397  10  .0366  4
i 2 4.85  .15 1   992   9   .0366  8
i 2 5.01  .7  1   1100  9   .00916 8
i 2 7.5   .5  1   368   9   .00458 8
i 2 10.25 1   1   275   10  .0061  6
i 2 12.09 .2  1   2217  9   .029   6
e
</CsScore>
</CsoundSynthesizer>
