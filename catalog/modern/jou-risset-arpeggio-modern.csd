<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-risset-arpeggio-modern.csd: Risset's Arpeggio
// Reginald Bain. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Tab3@global:i = ftgen(3, 0, 4096, 10, 0, 0, 0, 1, 1, 1)
Tab4@global:i = ftgen(4, 0, 4096, 10, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 1, 1)

instr 10

  dur:i = p3
  freq:i = p4
  amp:i = p5
  deltaf:i = p6
  rise:i = p7
  decay:i = p8
  iwf:i = p9

  i1:i = deltaf
  i2:i = 2 * deltaf
  i3:i = 3 * deltaf
  i4:i = 4 * deltaf

  env:a = linen:a(amp, rise, dur, decay)

  a1:a = oscili:a(env, freq, iwf)

  a2:a = oscili:a(env, freq + i1, iwf)
  a3:a = oscili:a(env, freq - i1, iwf)

  a4:a = oscili:a(env, freq + i2, iwf)
  a5:a = oscili:a(env, freq - i2, iwf)

  a6:a = oscili:a(env, freq + i3, iwf)
  a7:a = oscili:a(env, freq - i3, iwf)

  a8:a = oscili:a(env, freq + i4, iwf)
  a9:a = oscili:a(env, freq - i4, iwf)

  outall a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9

endin
</CsInstruments>
<CsScore>
// HARMONIC PARTIAL NUMBERS
//              1  2  3  4  5  6  7  8  9  10 11 12 13 14 15 16

// Risset's arpeggio, f1, short duration
//   st idur ifreq iamp  ifdelta irise idecay iwf
i 10 0  7    96    .0641 .03     .02   .5     1

// Risset's arpeggio, f1, longer duration
//   st idur ifreq iamp  ifdelta irise idecay iwf
i 10 10 27   96    .0641 .03     .02   .5     1

// Risset's arpeggio, f2, G2 partials 1-16
//        st      idur    ifreq   iamp    ifdelta  irise   idecay   iwf

// Risset's arpeggio, f3, G2 partials 4-6
//        st      idur    ifreq   iamp    ifdelta  irise   idecay   iwf

// Risset's arpeggio, f4, G2 partials 8-16, with 14 omitted
//        st      idur    ifreq   iamp    ifdelta  irise   idecay   iwf

e
</CsScore>
</CsoundSynthesizer>
