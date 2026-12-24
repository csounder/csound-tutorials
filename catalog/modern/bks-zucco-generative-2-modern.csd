<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-generative-2-modern.csd: Generative Study 2: Percussion in Canon
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// Esempio Cap.3.21_Generative2

instr 1

  rndtime:k = linseg:k(0.1, p3 / 4, 4, p3 / 4, 0.2, p3 / 4, 10, p3 / 4, 0.1)
  rnddur:k = random:k(0.02, 0.1)  // durata random di ogni evento
  trig1:k = metro(rndtime)        // intervallo tra un evento e il successivo
  dur:k = rnddur                  // durata di ogni evento (p3 nella score)
  when:k = 0                      // attacco (p2 nella score)
  schedkwhennamed trig1, 0, 100, "percussion1", when, dur
  schedkwhennamed trig1, 0, 100, "percussion2", when + 4, dur
  schedkwhennamed trig1, 0, 100, "percussion3", when + 8, dur
  schedkwhennamed trig1, 0, 100, "percussion4", when + 12, dur
  schedkwhennamed trig1, 0, 100, "percussion5", when + 24, dur
  schedkwhennamed trig1, 0, 100, "water", when + 32, dur

endin

instr percussion1
  a1:a = guiro(0.5, 0.01)
  outs a1 * 0.37, (a1 * 0) * 0.37
endin

instr percussion2
  a1:a = cabasa(0.5, 0.07)
  outs (a1 * 0) * 0.37, a1 * 0.37
endin

instr percussion3
  a1:a = sleighbells(0.5, 0.01)
  outs a1 * 0.37, (a1 * 0) * 0.37
endin

instr percussion4
  a1:a = tambourine(0.5, 0.01)
  outs (a1 * 0) * 0.37, a1 * 0.37
endin

instr percussion5
  a1:a = stix(0.5, 0.1)
  outs (a1 * 0) * 0.37, a1 * 0.37
endin

instr water
  a1:a = dripwater(0.5, 0.09, 10, 0.9)
  // random pan
  kpan:k = birnd(1)
  al:a, ar:a pan2 a1, kpan, 2
  outs al * 0.37, ar * 0.37
endin
</CsInstruments>
<CsScore>
i 1 0 60
</CsScore>
</CsoundSynthesizer>
