<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-handbell-modern.csd: Small Handbell
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab100@global:i = ftgen(100, 0, 16384, 10, 1)

// Esempio Cap.6.5_Additive_opcode

gsmall_handbell@global:i = ftgen(1, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, 2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, 4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, 5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, 7.3188262195122, 7.5551829268293)

opcode Additive(amp:i, freq:i, nstrument:i, number:i, itab:i):void

  num:i = 1
  ratios:i = 0
loop:
  ratios = ratios + 1
  event_i "i", nstrument, 0, p3, amp / number, freq, ratios - 1, itab
  loop_lt num, 1, number + 1, loop

endop

opcode Additive_midi(amp:i, freq:i, nstrument:i, number:i, dur:i):void

  amp = 1 * p5 / 127
  freq = cpsmidinn(p4)
  num:i = 1
  ratios:i = 0
loop:
  ratios = ratios + 1

  event_i "i", nstrument, 0, dur, amp / number, freq, ratios - 1
  // schedkwhen 1,0,1,instrument,0, idur,iamp,ifreq,iratios

  loop_lt num, 1, number + 1, loop

endop

// Additive  iamp,ifreq,instrument,ipartials,itab

instr 1                       // genera parziali per strumento 2

  itab:i = p7                 // tabella con le parziali
  ipartials:i = p6            // numero di armoniche da generare
  nstrument:i = 2             // controlla instr 2

  Additive p4, p5, nstrument, ipartials, itab

endin

instr 2                       // generatore di sintesi additiva

  itable:i = table:i(p6, p7)  // tabella con parziali
  a1:a = poscil:a(p4, p5 * itable, 100) // instr 1 genera un banco di oscillatori

  // inviluppo globale con metodo random
  atk:i = linrand:i(1)
  dec:i = linrand:i(1)
  sus:i = linrand:i(1)
  rel:i = linrand:i(1)

  env:k = adsr:k(atk, dec, sus, rel)
  outs (a1 * env) * 4.1, (a1 * env) * 4.1

endin
</CsInstruments>
<CsScore>
// p4 = amp
// p5 = frequenza base
// p6 = numero di armoniche da generare
// p7 = tabella con le parziali

i 1 0 10 .5 120 22 1
s
</CsScore>
</CsoundSynthesizer>
