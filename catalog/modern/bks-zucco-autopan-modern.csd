<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-autopan-modern.csd: Autopan
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Esempio Cap.3.11_autopan

instr 1

  a1:a = rand:a(0.6)
  k1:k = oscil:k(0.5, p4, 1)  // p4 controlla la velocitâ¡ di rotazione
  panl:k = k1
  panr:k = 1 - k1
  outs ((a1 * panl) * 0.73)*0.389, ((a1 * panr) * 0.73)*0.389

endin

instr 2
  // random pan
  a1:a = rand:a(0.6)
  kpan:k = randi:k(1, 1, -1)  // valori random tra 0 e 1 con interpolazione
  al:a, ar:a pan2 a1, kpan, 2
  outs (al * 0.73)*0.389, (ar * 0.73)*0.389

endin
</CsInstruments>
<CsScore>
i 1 0 4 3
s
i 1 0 4 .5
s
i 2 0 20
</CsScore>
</CsoundSynthesizer>
