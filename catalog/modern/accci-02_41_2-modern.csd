<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_41_2-modern.csd: Brass from Measured Envelopes
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // sinus
Tab31@global:i = ftgen(31, 0, 1024, 7, 0, 20, .001, 32, .282, 28, .112, 778, .178, 88, .159, 54, .008, 24, .001)
Tab32@global:i = ftgen(32, 0, 1024, 7, 0, 38, .001, 830, .5, 40, .355, 72, .016, 44, .001)
Tab33@global:i = ftgen(33, 0, 1024, 7, 0, 46, .001, 824, .56, 144, .001)
Tab34@global:i = ftgen(34, 0, 1024, 7, 0, 20, .001, 18, .005, 798, .224, 26, .224, 54, .178, 108, .001)
Tab35@global:i = ftgen(35, 0, 1024, 7, 0, 20, .001, 22, .009, 24, .089, 24, .022, 56, .022, 306, .112, 76, .178, 162, .071, 246, .062, 88, .001)

// accci:     02_41_2.orc
// timbre:    brass
// synthesis: additive, with equivalent parallel units(02)
// basic instrument with added random frequency variation(41)
// source:    #200 Brass-like Sounds through Independent Control of
// Harmonics, Risset(1969) /instr 1 and instr2-6/
// coded:     jpg 8/93

instr 1                                // *****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  if2:i = p6                           // function number for envelope
  fundr:i = p7 * 0.04                  // 4% of fundamental

  fqr:a = randi:a(fundr, 20)           // random frequency fluctuations
  env:a = oscili:a(amp, 1 / dur, if2)  // envelope
  a1:a = oscili:a(env, fq1 + fqr, 1)   // carrier
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 02_41_2.SCO
// source: #200 Brass-like Sounds through Independent Control of
// Harmonics, Risset(1969)
// coded: jpg 8/93

// GEN functions
// waveforms
// envelopes
// These envelopes reach maximum amplitudes of: .282, .5, .56, .224, .178
// Total possible value is 1.744

// score
//  instr 1  idur  iamp ifq1   if2   ifundr

i 1 0 .4 .061 784  31 784  // note 1
i 1 . .  .    1568 32  // 5 harmonics
i 1 . .  .    2352 33
i 1 . .  .    3136 34
i 1 . .  .    3920 35

i 1 1 .7 .0763 830  31 830  // note 2
i 1 . .  .     1660 32  // 5 harmonics
i 1 . .  .     2490 33
i 1 . .  .     3320 34
i 1 . .  .     4150 35

e
</CsScore>
</CsoundSynthesizer>
