<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-generative-1-modern.csd: Generative Study 1
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab200@global:i = ftgen(200, 0, 32, -2, 6.07, 6.09, 6.11, 7.00, 7.02, 7.04, 7.06, 7.07, 7.09, 7.11, 8.00, 8.02, 8.04, 8.06, 8.07, 8.09, 8.11, 9.00, 9.02, 9.04, 9.06, 10.07, 10.09, 10.11, 11.00, 11.02, 11.04, 11.06)

// Esempio Cap.3.20_Generative1

gifn@global:i = ftgen(1, 0, 1024, 10, 1)
gifn = ftgen(2, 0, 1024, 10, 1, 0, 1)
gifn = ftgen(3, 0, 1024, 10, 1, 0, 0, 1)
gifn = ftgen(4, 0, 1024, 10, 1, 0, 0, 0, 1)
gifn = ftgen(5, 0, 1024, 10, 1, 0, 0, 0, 0, 1)
gifn = ftgen(6, 0, 1024, 10, 1, 0, 1, 0, 0, 0, 1)
gifn = ftgen(7, 0, 1024, 10, 1, 0, 0, 1, 0, 0, 0, 1)
gifn = ftgen(8, 0, 1024, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1)
gifn = ftgen(9, 0, 1024, 10, 1, 0, 0, 0, 0, 1, 0, 0, 1, 1)
gifn = ftgen(10, 0, 1024, 10, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1)
gifn = ftgen(11, 0, 1024, 10, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1)
gifn = ftgen(12, 0, 1024, 10, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1)
gifn = ftgen(13, 0, 1024, 10, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1)
gifn = ftgen(14, 0, 1024, 10, 1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1)
gifn = ftgen(15, 0, 1024, 10, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
gifn = ftgen(16, 0, 1024, 10, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)

instr 1

  rndtime:k = linseg:k(0.1, p3 / 4, 12, p3 / 4, 0.2, p3 / 4, 20, p3 / 4, 0.1) // crea accelerandi e rallentandi
  rnddur:k = random:k(0.1, 2)                             // genera valori casuali per le durate
  trig1:k = metro(rndtime)                                // intervallo di tempo tra un evento e il successivo
  dur:k = rnddur                                          // durata di ogni evento
  when:k = 0                                              // attacco (p2)

  // variante di schedkwhen che permette di indicare il nome dello strumento
  schedkwhennamed trig1, 0, 100, "synth", when, dur
endin

instr synth
  function:i = 200                                        // tabella con scala maggiore in pitch
  rndmelody:k = rnd(21)
  kpitch:k = table:k(rndmelody, function)
  ifn:i = rnd(15)                                         // sceglie un numero di gen in modo casuale
  a1:a = oscili:a(0.1, 1 + cpspch(kpitch), 1 + ifn)       // valori di pitch in tabella
  // random pan
  kpan:k = birnd(1)
  al:a, ar:a pan2 a1, kpan, 2
  env:k = linseg:k(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0) // declick
  outs (al * env) * 0.82, (ar * env) * 0.82
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
