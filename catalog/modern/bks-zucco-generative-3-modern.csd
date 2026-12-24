<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-generative-3-modern.csd: Generative Study 3: Two Lines Cross
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 10, 9, 8, 7, 6, 5, 4, 3)

// Esempio Cap.3.22_Generative3

instr 1                  // strumento di controllo per instr 2,instr 3

  ndx:i = 1              // (indx = indx + incr,se indx < inumber si attiva il loop)
  ncr:i = 1
  number:i = 200         // numero di iterazioni
  nstrument1:i = 2       // numero strumento (p1)
  nstrument2:i = 3       // numero strumento (p1)
  amp:i = 0.6            // ampiezza oscillatore
  freq1:i = 1000         // frequenza1
  freq2:i = 20           // frequenza2
  idelay:i = 0           // attacco (p2)
  dur:i = 0.1            // durata evento (p3)

sequence:                // inizia il processo di loop

  freq1 = freq1 - 5      // genera una scala discendente (incremento = 5)
  freq2 = freq2 + 5      // genera una scala ascendente (incremento = 5)
  idelay = idelay + 0.1  // intervallo tra ogni evento
  event_i "i", nstrument1, idelay, dur, amp, freq1 // genera due scale con attacco diverso
  event_i "i", nstrument2, idelay + 0.1, dur, amp, freq2
  loop_lt ndx, ncr, number, sequence // genera sequenza

endin

instr 2                  // generatore controllato da instr 1
  a1:a = poscil:a(p4 / 2, p5, 1)
  env:k = linseg:k(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  outall a1 * env
endin

instr 3                  // generatore controllato da instr 1
  a1:a = pluck(p4 / 2, p5, p5 * 2, 0, 1)
  env:k = linseg:k(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  outall a1 * env
endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
