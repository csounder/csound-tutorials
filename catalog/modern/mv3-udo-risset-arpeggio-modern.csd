<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-risset-arpeggio-modern.csd: Risset's Harmonic Arpeggio as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, 0, 0, .8, .8, .8, .8, .8, .8)

// arpeggio.o
// this instrument, designed by risset, produces an arpeggiation in the
// harmonic series.  one can hear very clearly the individual harmonics
// come into phase.  the phenomenon of beating is again the means for
// doing this.  see the relavent passage in chapter 3 (pp. 101-102) dodge.

// RissHarmon-Udo by Giorgio Zucco

opcode RissHarmon(kveloc:k, note:k):a
  gsine@global:i = ftgen(0, 0, 1024, 10, 1, 0, 0, 0, 0.7, 0.7, 0.7, 0.7, 0.7, 0.7)

  gate:k = linenr:k(kveloc, 1, 2, 0.01)
  i1:i = 0.03
  i2:i = 2 * 0.03
  i3:i = 3 * 0.03
  i4:i = 4 * 0.03
  mpenv:a = linenr:a(9, 0.01, 1, 0.01)
  a1:a = oscili:a(mpenv, note, gsine)
  a2:a = oscili:a(mpenv, note + i1, gsine)
  a3:a = oscili:a(mpenv, note + i2, gsine)
  a4:a = oscili:a(mpenv, note + i3, gsine)
  a5:a = oscili:a(mpenv, note + i4, gsine)
  a6:a = oscili:a(mpenv, note - i1, gsine)
  a7:a = oscili:a(mpenv, note - i2, gsine)
  a8:a = oscili:a(mpenv, note - i3, gsine)
  a9:a = oscili:a(mpenv, note - i4, gsine)
  aout:a = ((a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9) * gate) * 0.05
  xout aout
endop

instr 1
  level:i = 15000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = RissHarmon(level, freq)

  outs a1 / 40960, a1 / 40960

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
