<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_43_1-modern.csd: Tibetan Chant
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, .3, 0, 0, 0, .1, .1, .1, .1, .1, .1)

// accci:      02_43_1.orc
// timbre:     tibetan chant
// synthesis:  additive same units(02)
// basic instrument with minimal differences in frequency(43)
// arpeggio instrument by Risset
// source:     Phase6, Lorrain(1980); risset1.orc, MIT(1993)
// coded:      jpg 9/93

instr 1                               // *****************************************************************
  dur:i = p3
  amp:i = p4 / 9
  ifq:i = p5
  off1:i = p6
  off2:i = 2 * p6
  off3:i = 3 * p6
  off4:i = 4 * p6
  rise:i = p7
  dec:i = p8

  ae:a = linen:a(amp, rise, dur, dec)

  a1:a = oscili:a(ae, ifq, 1)
  a2:a = oscili:a(ae, ifq + off1, 1)  // nine oscillators with the same ae
  a3:a = oscili:a(ae, ifq + off2, 1)  // and waveform, but slightly different
  a4:a = oscili:a(ae, ifq + off3, 1)  // frequencies create harmonic arpeggio
  a5:a = oscili:a(ae, ifq + off4, 1)
  a6:a = oscili:a(ae, ifq - off1, 1)
  a7:a = oscili:a(ae, ifq - off2, 1)
  a8:a = oscili:a(ae, ifq - off3, 1)
  a9:a = oscili:a(ae, ifq - off4, 1)
  outs1 a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9

endin

instr 2                               // *****************************************************************
  dur:i = p3
  amp:i = p4 / 9
  ifq:i = p5
  off1:i = p6
  off2:i = 2 * p6
  off3:i = 3 * p6
  off4:i = 4 * p6
  rise:i = p7
  dec:i = p8

  ae:a = linen:a(amp, rise, dur, dec)

  a1:a = oscili:a(ae, ifq, 1)
  a2:a = oscili:a(ae, ifq + off1, 1)  // nine oscillators with the same ae
  a3:a = oscili:a(ae, ifq + off2, 1)  // and waveform, but slightly different
  a4:a = oscili:a(ae, ifq + off3, 1)  // frequencies create harmonic arpeggio
  a5:a = oscili:a(ae, ifq + off4, 1)
  a6:a = oscili:a(ae, ifq - off1, 1)
  a7:a = oscili:a(ae, ifq - off2, 1)
  a8:a = oscili:a(ae, ifq - off3, 1)
  a9:a = oscili:a(ae, ifq - off4, 1)
  outs2 a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9
endin
</CsInstruments>
<CsScore>
// ACCCI: 02_43_1.SCO
// coded: jpg 9/93

// GEN functions

// carrier

// score

//  start idur iamp ifq ioff irise idec
i 1 0     35   .244 110 .03  .07   21  // 1st envelope
i 2 5     20   .293 55  .02  .04   12
i 2 20    15   .244 220 .05  1.5   3
i 1 20    20   .293 110 .04  2     4
i 1 28    30   .244 220 .04  3     6  // 2nd env.
i 2 32    26   .293 110 .025 2.6   5.2
i 1 32.1  23   .244 110 .03  2.3   4.6
i 2 36    22   .244 55  .01  .04   13  // 1st envelope
e
</CsScore>
</CsoundSynthesizer>
