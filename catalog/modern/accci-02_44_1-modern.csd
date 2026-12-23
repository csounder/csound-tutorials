<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_44_1-modern.csd: Endless Glissando, ACCCI Version
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 513, 9, 1, 1, 0)
Tab71@global:i = ftgen(71, 0, 513, 1, "88_01_1.tab", 0, 0, 0)  // possible since Csound 1992
Tab51@global:i = ftgen(51, 0, 513, 5, 1024, 512, 1)  // post-normalized

// accci:      02_44_1.orc
// synthesis:  additive, same building blocks(02)
// basic instrument with continuous pitch and amp control(44)
// source:     #514   Part 2 of Endless Glissando, Risset(1969)
// notes:      Prior to running this, the table controlling the amplitudes
// (bell-shaped function) needs to be created: 88_01_1.TAB
// coded:      jpg 9/93

instr 1                                                   // *****************************************************************
  dur:i = p3
  ifq:i = p4
  amp:i = p5

  a11:a = oscili:a(amp, 1 / dur, 71, 0)                   // f71 reads soundfile with gen01
  a22:a = oscili:a(ifq, 1 / dur, 51, 0)
  a1:a = oscili:a(a11, a22, 11)

  a11 = oscili:a(amp, 1 / dur, 71, 0.1)
  a22 = oscili:a(ifq, 1 / dur, 51, 0.1)
  a2:a = oscili:a(a11, a22, 11)

  a11 = oscili:a(amp, 1 / dur, 71, 0.2)
  a22 = oscili:a(ifq, 1 / dur, 51, 0.2)
  a3:a = oscili:a(a11, a22, 11)

  a11 = oscili:a(amp, 1 / dur, 71, 0.3)
  a22 = oscili:a(ifq, 1 / dur, 51, 0.3)
  a4:a = oscili:a(a11, a22, 11)

  a11 = oscili:a(amp, 1 / dur, 71, 0.4)
  a22 = oscili:a(ifq, 1 / dur, 51, 0.4)
  a5:a = oscili:a(a11, a22, 11)

  a11 = oscili:a(amp, 1 / dur, 71, 0.5)
  a22 = oscili:a(ifq, 1 / dur, 51, 0.5)
  a6:a = oscili:a(a11, a22, 11)

  a11 = oscili:a(amp, 1 / dur, 71, 0.6)
  a22 = oscili:a(ifq, 1 / dur, 51, 0.6)
  a7:a = oscili:a(a11, a22, 11)

  a11 = oscili:a(amp, 1 / dur, 71, 0.7)
  a22 = oscili:a(ifq, 1 / dur, 51, 0.7)
  a8:a = oscili:a(a11, a22, 11)

  a11 = oscili:a(amp, 1 / dur, 71, 0.8)
  a22 = oscili:a(ifq, 1 / dur, 51, 0.8)
  a9:a = oscili:a(a11, a22, 11)

  a11 = oscili:a(amp, 1 / dur, 71, 0.9)
  a22 = oscili:a(ifq, 1 / dur, 51, 0.9)
  a10:a = oscili:a(a11, a22, 11)

  a1 = a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10
  a33:a = linseg:a(0, p3 * 0.01, 1, p3 * 0.95, 1, p3 * 0.04, 0) // envelope
  outall a1 * a33
endin
</CsInstruments>
<CsScore>
// ACCCI: 02_44_1.SCO
// coded: jpg 9/93

// GEN functions
// carrier

// bell shaped control function ; "named" soundfiles for GEN 01 are
// Using an earlier Csound version, one needs to adapt
// this to fit the soundin.x mechanism.

// exponential envelope

// score
//      idur  ifq   iamp
i 1 1 120 3900 .244
e
</CsScore>
</CsoundSynthesizer>
