<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_01_2c-modern.csd: Reeds in Chorus
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 1024, 10, .4, .3, .35, .5, .1, .2, .15, 0, .02, .05, .03)  // complex waveform
Tab31@global:i = ftgen(31, 0, 512, 7, 0, 86, 1, 85, .8, 85, .6, 85, .7, 85, .6, 86, 0)  // smooth: reed

// accci:     01_01_2c.orc
// timbre:    reed-like: choral effect
// synthesis: simple(01),
// basic instrument(01), chorus(2C)
// source:    #250 Reedy Tones, Choral Effect Risset(1969)
// coded:     jpg 8/93

instr 1                         // *****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  if2:i = p6

  a2:a = oscili:a(amp, 1 / dur, if2)
  a1:a = oscili:a(a2, fq1, 11)  // 11 = weighted complex
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_01_2C.SCO
// coded: jpg 8/93

// GEN functions
// waveforms
// with 10 harmonics
// envelopes

// score

// 3 voices choral effect

//    start  idur  iamp  ifq1  if2

i 1 1.0  .5 .366  486 31
i 1 1.03 .5 .153  492
i 1 1.08 .5 .0916 473

i 1 1.5  .25 .366  615
i 1 1.53 .25 .153  610
i 1 1.58 .25 .0916 629

i 1 1.75 .25 .366  648
i 1 1.78 .25 .153  660
i 1 1.83 .25 .0916 625

i 1 2    .5 .366  729
i 1 2.03 .5 .153  719
i 1 2.08 .5 .0916 741

i 1 2.5  .25 .366  972
i 1 2.53 .25 .153  990
i 1 2.58 .25 .0916 950

i 1 2.75 .25 .366  890
i 1 2.78 .25 .153  880
i 1 2.83 .25 .0916 884

i 1 3    .25 .366  820
i 1 3.03 .25 .153  830
i 1 3.08 .25 .0916 809

i 1 3.25 .25 .366  820
i 1 3.28 .25 .153  835
i 1 3.33 .25 .0916 807

i 1 3.5  .5 .366  820
i 1 3.53 .5 .153  848
i 1 3.58 .5 .0916 800

i 1 4    2    .366 729
i 1 4.03 1.99 .153 722

i 1 4.08 1.92 .0916 743
e
</CsScore>
</CsoundSynthesizer>
