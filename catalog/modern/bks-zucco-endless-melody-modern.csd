<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-endless-melody-modern.csd: Endless Melody
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab200@global:i = ftgen(200, 0, 16, -2, 7.00, 7.05, 7.06, 7.10, 8.02, 8.00, 8.05, 8.06, 8.10, 9.02, 9.00, 9.05, 9.06, 9.10, 10.02, 10.00)

// Esempio Cap.3.23_Melodia_infinita

gifn@global:i = ftgen(1, 0, 1024, 10, 1)
gifn = ftgen(2, 0, 1024, 10, 1, 1)
gifn = ftgen(3, 0, 1024, 10, 1, 0, 1)
gifn = ftgen(4, 0, 1024, 10, 1, 0, 0, 1)
gifn = ftgen(5, 0, 1024, 10, 1, 0, 0, 0, 1)

instr 1

  ndx:i = 1
  ncr:i = 1
  attack:i = 0
loop:
  dur:i = rnd(1)
  attack = attack + dur
  event_i "i", 2, attack, dur
  loop_lt ndx, ncr, 1000, loop

endin

instr 2

  iscale:i = 200                             // tabella con note in pitch
  melody:k = rnd(15)                         // sceglie una nota dalla tabella
  kpitch:k = table:k(melody + 1, iscale)     // legge la funzione con le note
  amp:k = rnd(1)                             // genera valori random per l'ampiezza
  ifn:i = rnd(4)                             // sceglie una forma d'onda diversa ad ogni evento
  a1:a = poscil:a(0.1 + amp, cpspch(kpitch), ifn + 1) // oscillatore
  env:a = line:a(0.7, p3, 0)                 // inviluppo per l'ampiezza

  rndpan:k = rnd(1)                          // valori random per pan
  aL:a, aR:a pan2 a1, rndpan                 // random pan
  outs (aL * env) * 0.89, (aR * env) * 0.89  // uscita stereo con inviluppo

endin
</CsInstruments>
<CsScore>
i 1 0 60
</CsScore>
</CsoundSynthesizer>
