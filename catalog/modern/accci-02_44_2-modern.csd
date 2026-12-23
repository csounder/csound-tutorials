<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_44_2-modern.csd: Endless Glissando: the Speed of the Cycle
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab31@global:i = ftgen(31, 0, 513, 7, 0, 512, 1)
Tab51@global:i = ftgen(51, 0, 513, 5, 1, 512, .0009766)
Tab71@global:i = ftgen(71, 0, 2049, 1, "88_01_2.tab", 0, 0, 0)

// accci:      02_44_2.orc
// synthesis:  additive, same building blocks(02)
// continuous pitch control and amp control(44)
// source:     endless.orc   MIT 1993
// notes:      Prior to running this, make sure that the table
// with the bell-shaped function that controls the amplitudes
// has been created: 88_01_2.TAB
// coded:      jpg 10/93

instr 1                          // *****************************************************************
  dur:i = p3
  amp:i = p4
  ifq:i = p5
  cycle:i = p6

  if (ifq >= 20) igoto resume
  ifq = cpspch(p5)               // optional: p5 in oct.pch
resume:
  phase:k = phasor:k(1 / cycle)  // speed at which tables are scanned
  envlp:k = linen:k(amp, 1, dur, 1)

  amp1:k = table:k(phase, 71, 1, 0, 1)
  cps1:k = tablei:k(phase, 51, 1, 0, 1)
  sig1:a = oscili:a(amp1, cps1 * ifq, 1)

  amp2:k = table:k(phase + 0.1, 71, 1, 0, 1)
  cps2:k = tablei:k(phase + 0.1, 51, 1, 0, 1)
  sig2:a = oscili:a(amp2, cps2 * ifq, 1)

  amp3:k = table:k(phase + 0.2, 71, 1, 0, 1)
  cps3:k = tablei:k(phase + 0.2, 51, 1, 0, 1)
  sig3:a = oscili:a(amp3, cps3 * ifq, 1)

  amp4:k = table:k(phase + 0.3, 71, 1, 0, 1)
  cps4:k = tablei:k(phase + 0.3, 51, 1, 0, 1)
  sig4:a = oscili:a(amp4, cps4 * ifq, 1)

  amp5:k = table:k(phase + 0.4, 71, 1, 0, 1)
  cps5:k = tablei:k(phase + 0.4, 51, 1, 0, 1)
  sig5:a = oscili:a(amp5, cps5 * ifq, 1)

  amp6:k = table:k(phase + 0.5, 71, 1, 0, 1)
  cps6:k = tablei:k(phase + 0.5, 51, 1, 0, 1)
  sig6:a = oscili:a(amp6, cps6 * ifq, 1)

  amp7:k = table:k(phase + 0.6, 71, 1, 0, 1)
  cps7:k = tablei:k(phase + 0.6, 51, 1, 0, 1)
  sig7:a = oscili:a(amp7, cps7 * ifq, 1)

  amp8:k = table:k(phase + 0.7, 71, 1, 0, 1)
  cps8:k = tablei:k(phase + 0.7, 51, 1, 0, 1)
  sig8:a = oscili:a(amp8, cps8 * ifq, 1)

  amp9:k = table:k(phase + 0.8, 71, 1, 0, 1)
  cps9:k = tablei:k(phase + 0.8, 51, 1, 0, 1)
  sig9:a = oscili:a(amp9, cps9 * ifq, 1)

  amp10:k = table:k(phase + 0.9, 71, 1, 0, 1)
  cps10:k = tablei:k(phase + 0.9, 51, 1, 0, 1)
  sig10:a = oscili:a(amp10, cps10 * ifq, 1)

  asum:a = sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7 + sig8 + sig9 + sig10
  outall asum * envlp            // apply envelope
endin
</CsInstruments>
<CsScore>
// ACCCI: 02_44_2.SCO
//  source:     endless.sco   MIT,1993
// coded: jpg, 10/93

// GEN functions
// waveform
// p4 of f71(GEN 01) is positive: soundfile amps are post-normalized
// p4 negative: rescaling is skipped

// score

// cycle time studies

//  idur iamp ifq  icycle time
i 1 0    20   .244 32000  100
i 1 21   .    .    .      50
i 1 42   .    .    .      25

e
</CsScore>
</CsoundSynthesizer>
