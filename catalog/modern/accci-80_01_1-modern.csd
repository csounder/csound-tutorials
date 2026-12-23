<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-80_01_1-modern.csd: Flute Melody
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

// accci:     80_01_1.orc
// timbre:    flute-like
// synthesis: other instruments(80)
// twin instruments(1)
// i1: LFO on amplitude, i2: LFO on frequency(1)
// source:    #100 Flute-like Melody, Risset(1969)
// coded:     jpg 8/93

instr 1                              // ****************************************************************
  dur:i = p3
  if1:i = p5                         // oscili 1: waveform
  fq1:i = p6
  if2:i = p7                         // oscili 2: envelope
  fq3:i = p8
  if3:i = p9                         // oscili 3
  ampr:i = p4                        // randi
  fqr:i = p7

  // initializing a variable idc to .6 or .74
  if if3 == 12 igoto dc1
  idc:i = 0.6
  goto start

dc1:
  idc = 0.74
  goto start

start:
  a4:a = randi:a(ampr / 100, fqr)    // small value amp & fq
  a4 = a4 + ampr                     // band limited noise

  a3:a = oscili:a(a4, fq3, if3)      // DC bias function, LFO
  a3 = a3 + idc                      // amplitude modulation input

  a2:a = oscili:a(a3, 1 / dur, if2)  // envelope

  a1:a = oscili:a(a2, fq1, if1)      // carrier: 3 waveforms & AM
  outall (a1 * 10) / 32768           // scaling up & out
endin

instr 2                              // ****************************************************************
  dur:i = p3
  if1:i = p4
  amp2:i = p5                        // FM
  if2:i = p6
  amp3:i = p7                        // AM
  if3:i = p8

  a3:a = oscili:a(amp3, 1 / dur, if3) // k3: AM control
  a2:a = oscili:a(amp2, 1 / dur, if2) // k2: FM control
  a1:a = oscili:a(a3, a2, if1)       // sinus wave
  outall (a1 * 10) / 32768

endin
</CsInstruments>
<CsScore>
// ACCCI: 80_01_1.SCO
// coded: jpg 8/93

// GEN functions
// carriers: instrument 1

// envelopes: instrument 1 & 2

// pitch envelope functions: instrument 2

// DC bias functions

// score

//  instr 1  idur  iamp1 if1 ifq1   if2   ifq3 if3
// ifqr -- FM -- -- AM
//  instr 2   idur if1  iamp2 if2  iamp3 if3
i 2 .88   .12 1    988  10    1200 8
i 1 1     2   800  2    1109  5    4.16  12
i 2 1     .7  1    1107 10    300  8
i 1 3     .9  300  2    784   4    4.16  13
i 2 4.5   .15 1    1397 10    1200 4
i 2 4.85  .15 1    992  9     1200 8
i 2 5.01  .7  1    1100 9     300  8
i 1 5.01  2   1200 2    1109  6    4.16  13
i 1 7     .2  400  2    784   7    4.16  13
i 1 7.2   .3  300  2    698   5    4.16  13
i 1 7.51  1   300  3    370   6    4.16  13
i 2 7.5   .5  1    368  9     150  8
i 1 8.5   .5  400  3    415   5    4.16  13
i 1 9     .12 900  2    1396  4    4.16  13
i 1 9.1   1.2 900  2    1568  4    4.16  13
i 1 10.25 1   900  3    277   7    3.23  13
i 2 10.25 1   1    275  10    200  6
i 1 11.35 .36 500  2    329   5    3.57  13
i 1 11.72 .36 800  2    528   5    3.57  13
i 2 12.09 .2  1    2217 9     950  6
i 1 12.10 .15 700  1    1975  5    3.57  13
i 1 12.25 2.5 999  1    2217  4    3.57  13
e
</CsScore>
</CsoundSynthesizer>
