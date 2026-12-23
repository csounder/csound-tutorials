<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-arpeggio-modern.csd: Risset's Harmonic Arpeggio
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7)

// arpeggio.o
// This instrument, designed by Risset, produces an arpeggiation in the
// harmonic series.  One can hear very clearly the individual harmonics
// come into phase.  The phenomenon of beating is again the means for
// doing this.  See the relavent passage in Chapter 3 (pp. 101-102) Dodge.

instr 1

  // p4      =         freq of fundamental (Hz)
  // p5      =         amp
  // p6      =         initial offset of freq - .03 Hz

  // init values correspond to freq. offsets for oscillators based on original p6

  i1:i = p6
  i2:i = 2 * p6
  i3:i = 3 * p6
  i4:i = 4 * p6

  mpenv:a = linen:a(p5, 0.01, p3, 0.02)  // a simple envelope to prevent clicking.

  a1:a = oscili:a(mpenv, p4, 1)          // nine oscillators with the same amplitude env
  a2:a = oscili:a(mpenv, p4 + i1, 1)     // and waveform, but slightly different
  a3:a = oscili:a(mpenv, p4 + i2, 1)     // frequencies to create the beating effect
  a4:a = oscili:a(mpenv, p4 + i3, 1)
  a5:a = oscili:a(mpenv, p4 + i4, 1)
  a6:a = oscili:a(mpenv, p4 - i1, 1)
  a7:a = oscili:a(mpenv, p4 - i2, 1)
  a8:a = oscili:a(mpenv, p4 - i3, 1)
  a9:a = oscili:a(mpenv, p4 - i4, 1)

  outall a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9
endin
</CsInstruments>
<CsScore>
// Risset's arpeggio score

//        start   dur     freq    amp     offset

i 1 1 10 96 .0763 .03
e
</CsScore>
</CsoundSynthesizer>
