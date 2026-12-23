<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_01_2a-modern.csd: Reedy Tones with Six Envelopes
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 1024, 10, .4, .3, .35, .5, .1, .2, .15, 0, .02, .05, .03)  // complex waveform
Tab31@global:i = ftgen(31, 0, 512, 7, 0, 86, 1, 85, .8, 85, .6, 85, .7, 85, .6, 86, 0)
Tab32@global:i = ftgen(32, 0, 512, 7, 0, 86, .7, 85, .8, 85, 1, 85, .5, 85, .5, 86, 0)
Tab33@global:i = ftgen(33, 0, 512, -7, 0, 1, .6, 109, .9, 150, .7, 100, .8, 80, .6, 72, 0)
Tab34@global:i = ftgen(34, 0, 512, -7, 0, 1, .5, 209, .6, 230, .5, 72, 0)  // <minus> inhibits rescaling
Tab35@global:i = ftgen(35, 0, 512, -7, 0, 1, .6, 19, .9, 300, .3, 192, 0)
Tab36@global:i = ftgen(36, 0, 512, -7, 0, 1, .5, 39, .8, 260, .2, 212, 0)

// accci:     01_01_2a.orc
// timbre:    from reed towards plucked chord, effect of changing envelopes
// synthesis: simple(01), basic instrument(01)
// source:    #250 Reedy and Plucked Tones, Choral Effect, Risset(1969)
// coded:     jpg 8/93

instr 1                         // *****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  if2:i = p6                    // controlling timbre with different envelopes

  a2:a = oscili:a(amp, 1 / dur, if2)
  a1:a = oscili:a(a2, fq1, 11)  // 11 = complex weighted
  outs a1, a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 01_01_2A.SCO
// timbre: from reed towards plucked chord, effect of changing envelopes
// source: 250.orc Reedy and Plucked Tones, Choral Effect, Risset(1969)
// coded: jpg 8/93

// GEN functions
// waveform
// with 10 weighted harmonics
// envelopes

// score

//  section 1      one single voice

//    start  idur  iamp  ifq1  if2

i 1 1   .5  .244 486 31  // 6 different envelopes
i 1 1.5 .25 .    615
i 1 +   .25 .    648
i 1 +   .5  .    729
i 1 +   .25 .    972
i 1 +   .   .    890
i 1 +   .   .    820
i 1 +   .   .    729
i 1 +   .5  .    820
i 1 +   2.0 .    729

s
i 1 1   .5  .244 486 32
i 1 1.5 .25 .    615
i 1 +   .25 .    648
i 1 +   .5  .    729
i 1 +   .25 .    972
i 1 +   .   .    890
i 1 +   .   .    820
i 1 +   .   .    729
i 1 +   .5  .    820
i 1 +   2.0 .    729

s

i 1 1   .5  .244 486 33
i 1 1.5 .25 .    615
i 1 +   .25 .    648
i 1 +   .5  .    729
i 1 +   .25 .    972
i 1 +   .   .    890
i 1 +   .   .    820
i 1 +   .   .    729
i 1 +   .5  .    820
i 1 +   2.0 .    729

s

i 1 1   .5  .244 486 34
i 1 1.5 .25 .    615
i 1 +   .25 .    648
i 1 +   .5  .    729
i 1 +   .25 .    972
i 1 +   .   .    890
i 1 +   .   .    820
i 1 +   .   .    729
i 1 +   .5  .    820
i 1 +   2.0 .    729

s

i 1 1   .5  .244 486 35
i 1 1.5 .25 .    615
i 1 +   .25 .    648
i 1 +   .5  .    729
i 1 +   .25 .    972
i 1 +   .   .    890
i 1 +   .   .    820
i 1 +   .   .    729
i 1 +   .5  .    820
i 1 +   2.0 .    729

s

i 1 1   .5  .244 486 36
i 1 1.5 .25 .    615
i 1 +   .25 .    648
i 1 +   .5  .    729
i 1 +   .25 .    972
i 1 +   .   .    890
i 1 +   .   .    820
i 1 +   .   .    729
i 1 +   .5  .    820
i 1 +   2.0 .    729

e
</CsScore>
</CsoundSynthesizer>
