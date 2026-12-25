<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-tibetan-bowl-modern.csd: Tibetan Bowl from Its Modes
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.10.7_Modalsynth

gtibetan_bowl@global:i = ftgen(9, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99)

opcode Modalsynth(freq:i, damp:i, nstrument:i, number:i, itab:i):void

  num:i = 1
  ratios:i = 0
loop:
  ratios = ratios + 1
  event_i "i", nstrument, 0, p3, freq, damp, ratios - 1, itab
  loop_lt num, 1, number + 1, loop

endop

// Modalsynth  ifreq,idamp,instrument,inumber,itab

instr 1

  freq:i = p4                         // modal ratios
  damp:i = p5                         // Q del risonatore
  nstrument:i = 2                     // controlla lo strumento 2
  number:i = p6                       // numero di frequenze modali da generare
  itab:i = p7                         // tabella con modal ratios
  Modalsynth freq, damp, nstrument, number, itab

endin

instr 2                               // generatore di risonatore

  itable:i = table:i(p6, p7)          // tabella con modal ratios
  a1:a, a2:a diskin2 "drums_loop.aif", 1, 0, 1 // segnale in ingresso
  reso:a = mode(a1, p4 * itable, p5)  // risonatore
  aout:a = balance(reso, a1)          // controlla il livello tra i due segnali
  outs (aout * 0.2) * 0.85, (aout * 0.2) * 0.85

endin
</CsInstruments>
<CsScore>
// p4 = frequenza base
// p5 = damp
// p6 = numero di modal ratios
// p7 = tabella

i 1 0 4 250 100 7 9
s
i 1 0 4 450 10 7 9
s
i 1 0 4 150 100 7 9
s
i 1 0 4 650 50 7 9
s
</CsScore>
</CsoundSynthesizer>
