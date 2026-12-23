<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-03_01_1-modern.csd: Drum and Snare Drum
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 512, 9, 1, 1, 0)
Tab12@global:i = ftgen(12, 0, 512, 9, 10, 1, 0)
Tab13@global:i = ftgen(13, 0, 512, 9, 10, 1, 0, 16, 1, 0, 22, 1, 0, 23, 1, 0)
Tab51@global:i = ftgen(51, 0, 513, 5, 256, 512, 1)
Tab52@global:i = ftgen(52, 0, 513, 5, 4096, 512, 1)

// accci:     03_01_1.orc
// timbre:    drum and snare drum
// synthesis: additive different units(03)
// units: noise/inharm/fundamental (01)
// source:    #400  Drum and Snare-drum like Sounds, Risset(1969)
// coded:     jpg 8/93

instr 1  // *****************************************************************
  dur:i = p3
  amp7:i = p4
  fq1:i = p5
  amp2:i = p6
  amp4:i = p7
  fq5:i = p8
  fq7:i = p9

  a5:a = rand:a(amp7, fq7)
  a5 = oscili:a(a5, 1 / dur, 52)
  a5 = oscili:a(a5, fq5, 11)

  a3:a = oscili:a(amp4, 1 / dur, 52)
  a3 = oscili:a(a3, fq1, 13)

  a1:a = oscili:a(amp2, 1 / dur, 51)
  a1 = oscili:a(a1, fq1, 12)

  outall (a1 + a3 + a5) * 12
endin
</CsInstruments>
<CsScore>
// ACCCI: 03_01_1.SCO
// coded: jpg 8/93

// GEN functions
// waveforms

// envelopes

// score

//  section 1                                 c-fq  1/2 bwdth
//  start idur iamp7 ifq1 iamp2 iamp4  ifq5 ifq7
i 1 .4    .2   .0305 20   .0244 .00916 4000 1500
i 1 .8    .2
i 1 1.1   .15
i 1 1.2   .2
i 1 1.6   .2
i 1 1.9   .15
i 1 2.0   .2
i 1 2.4   .2
i 1 2.8   .2
i 1 3.1   .15
i 1 3.2   .2
i 1 3.6   .2
i 1 3.9   .15
i 1 4     .2
i 1 4.4
i 1 4.8
i 1 5.2
i 1 5.6
i 1 6     .    .0397

s
//  section 2               the noise unit is inactive (iamp7=0)
//  start idur iamp7 ifq1 iamp2 iamp4 ifq5 ifq7
i 1 .4    .3   0     12   .0458 .0153 0    2.5
i 1 .8    .2   .     16
i 1 1.07  .2   .     12
i 1 1.2   .2   .     16
i 1 1.6   .3   .     12
i 1 2.0   .25  .     14
i 1 2.4   .23  .     15
i 1 2.6   .27
i 1 3.07  .23
i 1 3.2
i 1 3.6
i 1 4

s
// section 3
//  start idur iamp7 ifq1 iamp2 iamp4  ifq5 ifq7
i 1 .4    .15  .0305 20   .0244 .00916 4000 1500
i 1 .6    .20
i 1 1.07
i 1 1.2
i 1 1.6
i 1 2.0
i 1 2.4   .25
i 1 2.9   .15
i 1 3
i 1 3.1
i 1 3.2   .20
i 1 3.55  .15  .0214
i 1 3.6   .20
i 1 4     .15  .0244
i 1 4.06
i 1 4.13
i 1 4.20
i 1 4.27
i 1 4.33
i 1 4.40  .22  .0366

e
</CsScore>
</CsoundSynthesizer>
