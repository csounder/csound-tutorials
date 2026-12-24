<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-additive-tables-modern.csd: Eight Partials that Jump
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab3@global:i = ftgen(3, 0, -7, -2, .9, .8, .7, .6, .5, .4, .3, .2)  // ampiezze parziali
Tab2@global:i = ftgen(2, 0, -7, -2, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7)  // parziali
Tab4@global:i = ftgen(4, 0, -7, -2, 1, 2, 3, 4, 5, 6, 7, 8)
Tab5@global:i = ftgen(5, 0, -7, -2, 1, 1.2, 1.4, 1.6, 1.8, 2, 2.4, 2.6)
Tab6@global:i = ftgen(6, 0, -7, -2, 1, 2, 4, 5, 7, 8, 10, 11)
Tab7@global:i = ftgen(7, 0, -7, -2, 1, 1.3, 1.5, 1.7, 1.9, 2.11, 3.13, 4.15)

// Esempio Cap.6.2_simple_additive_table_B

instr 1

  amp:i = p4
  basefreq:i = p5                        // frequenza base
  amptab:i = p6                          // tabella ampiezze
  partial:i = p7                         // tabella parziali

  k1:k = randomh:k(1, 7, 4)              // indice della tabella letto in modo casuale
  k2:k = randomh:k(1, 7, 5)              // simile ad un arpeggio di armonici con rate indipendente
  k3:k = randomh:k(1, 7, 6)
  k4:k = randomh:k(1, 7, 1)
  k5:k = randomh:k(1, 7, 0.5)
  k6:k = randomh:k(1, 7, 0.6)
  k7:k = randomh:k(1, 7, 0.7)

  // tabella delle parziali
  freqtable1:k = table:k(k1, partial)
  freqtable2:k = table:k(k2, partial)
  freqtable3:k = table:k(k3, partial)
  freqtable4:k = table:k(k4, partial)
  freqtable5:k = table:k(k5, partial)
  freqtable6:k = table:k(k6, partial)
  freqtable7:k = table:k(k7, partial)

  // tabella ampiezze
  amptable1:i = table:i(1, amptab)
  amptable2:i = table:i(2, amptab)
  amptable3:i = table:i(3, amptab)
  amptable4:i = table:i(4, amptab)
  amptable5:i = table:i(5, amptab)
  amptable6:i = table:i(6, amptab)
  amptable7:i = table:i(7, amptab)

  // otto oscillatori
  a1:a = poscil:a(amp * 2, basefreq, 1)  // frequenza fondamentale
  a2:a = poscil:a(amp * amptable1, basefreq * freqtable1, 1)
  a3:a = poscil:a(amp * amptable2, basefreq * freqtable2, 1)
  a4:a = poscil:a(amp * amptable3, basefreq * freqtable3, 1)
  a5:a = poscil:a(amp * amptable4, basefreq * freqtable4, 1)
  a6:a = poscil:a(amp * amptable5, basefreq * freqtable5, 1)
  a7:a = poscil:a(amp * amptable6, basefreq * freqtable6, 1)
  a8:a = poscil:a(amp * amptable7, basefreq * freqtable7, 1)

  aout:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8) // somma degli oscillatori
  aout = aout / 8
  env:k = mxadsr:k(1, 0.5, 0.8, 0.2)

  outs aout * env, aout * env            // uscita con inviluppo

endin
</CsInstruments>
<CsScore>
i 1 0 10 .6 440 3 2
s
i 1 0 10 .6 440 3 4
s
i 1 0 10 .6 440 3 5
s
i 1 0 10 .6 440 3 6
s
i 1 0 10 .6 440 3 7
s
</CsScore>
</CsoundSynthesizer>
