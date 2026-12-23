<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_01_2b-modern.csd: Plucked Tones with envlpx
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 1024, 10, .4, .3, .35, .5, .1, .2, .15, 0, .02, .05, .03)  // complex waveform
Tab51@global:i = ftgen(51, 0, 513, 5, .00195, 512, 1)  // exponential increase over 512 points

// accci:     01_01_2b.orc
// timbre:    plucked instrument
// synthesis: simple(01),
// basic instrument(01)
// source:    #250 Reedy and Plucked Tones, Choral Effect, Risset(1969)
// coded:     jpg 8/93

instr 1  // *****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  dec:i = p6
  // ;xamp, irise,idur,idec,   ifn,   iatss,iatdec
  a1:a = envlpx:a(amp, 0.01, dur, dec, 51, 1, 0.01)
  a1 = oscili:a(a1, fq1, 11)
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_01_2B.SCO
// source: #250 Reedy and Plucked Tones, Choral Effect, Risset(1969)
// coded: jpg 8/93

// GEN functions
// waveforms
// with 10 harmonics
// envelope

// score
//  start idur iamp ifq1 idec
i 1 1     .5   .244 486  2  // plucked sounds
i 1 1.5   .25  .    615  1
i 1 1.75  .25  .    648

i 1 2 1 . 486 2
i 1 2 1 . 615 1.5
i 1 2 1 . 729

i 1 2.5  .5  . 1944 .9
i 1 2.75 .5  . 1728
i 1 3    .25 . 1640 .5
i 1 3.25 .25 . 1458
i 1 3.5  .5  . 1640 1

i 1 4 .9 . 1458 1
i 1 4 .8 . 1230
i 1 4 .9 . 731
e
</CsScore>
</CsoundSynthesizer>
