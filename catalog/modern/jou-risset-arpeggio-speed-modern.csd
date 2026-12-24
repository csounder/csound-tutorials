<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-risset-arpeggio-speed-modern.csd: Risset's Arpeggio at Different Speeds
// Reginald Bain. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab98@global:i = ftgen(98, 0, 4096, 10, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1)  // B5-A5-G5
Tab99@global:i = ftgen(99, 0, 4096, 10, 0, 0, 0, 1, 1, 1)  // D5-B4-G4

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

  outall (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9) / 9

endin
</CsInstruments>
<CsScore>
// HARMONIC PARTIAL NUMBERS
//              1  2  3  4  5  6  7  8  9  10

// Risset's arpeggio, rate control using ideltaf

// B5-A5-G5

//   st idur ifreq iamp ideltaf irise idecay iwf
i 10 0  9    96    .856 .01     .02   .5     98
i 10 10 .    .     .    .02     .     .      .
i 10 20 .    .     .    .03     .     .      .
i 10 30 .    .     .    .05     .     .      .
s

// D5-B4-G4

//   st idur ifreq iamp ideltaf irise idecay iwf
i 10 0  1    96    .856 .01     .02   .5     99
s

e
</CsScore>
</CsoundSynthesizer>
