<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_01_7-modern.csd: Decay Experiments with a Chord
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab31@global:i = ftgen(31, 0, 1024, 7, 0, 128, 10, 256, 10, 256, -10, 256, -10, 128, 0)  // ca. square wave
Tab11@global:i = ftgen(11, 0, 1024, 10, 1, .5, .3, .2, .15, .12)  // six weighted sinusoids
Tab12@global:i = ftgen(12, 0, 1024, 10, 1, .2, .05)  // three weighted sinusoids
Tab32@global:i = ftgen(32, 0, 512, 7, .99, 512, 0)
Tab51@global:i = ftgen(51, 0, 513, 5, 256, 512, 1)

// accci:     02_01_7.orc
// synthesis: additive with same units via parallel score file calls(02),
// basic instrument(01)
// experiments (7)
// source:    #300  Linear  and  Exponential  Decay  Experiments,
// Risset(1969)
// coded:     jpg 8/93

instr 1                               // ****************************************************************
  dur:i = p3
  fq1:i = p4
  if1:i = p5
  amp:i = p6
  if2:i = p7

  a2:a = oscili:a(amp, 1 / dur, if2)  // if2 chooses lin or exp decay
  a1:a = oscili:a(a2, fq1, if1)       // if1 chooses waveform
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 02_01_7.SCO
// coded: jpg 8/93

// GEN functions
// waveform

// envelopes

// dependency harmonic content and decay time is compared
// alternating straight 440 frequency with beats, i.e. slightly detuned

// score

//    start  idur  ifq1  if1  iamp   if2

i 1 0 .1  440 31 .305 51  // section 1
i 1 0 1.8 .   11 .107
i 1 0 3   .   12 .061

i 1 4 .1  443 31 .305 51  // section 2
i 1 4 1.8 440 11 .107
i 1 4 3   441 12 .061

i 1 8 .1  440 12 .305 51  // section 3
i 1 8 1.8 .   11 .107
i 1 8 3   .   31 .061

i 1 12 .1  443 12 .305 51  // section 4
i 1 12 1.8 440 11 .107
i 1 12 3   441 31 .061

i 1 16 .1  440 31 .305 51  // section 5
i 1 16 1   .   11 .107
i 1 16 3.8 .   12 .061

i 1 20 .1  448 31 .305 51  // section 6
i 1 20 1   440 11 .107
i 1 20 3.8 444 12 .061

e
</CsScore>
</CsoundSynthesizer>
