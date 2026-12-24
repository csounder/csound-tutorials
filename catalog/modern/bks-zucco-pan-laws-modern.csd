<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-pan-laws-modern.csd: Noise from Left to Right
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.3.10_controllare il suono stereo

instr 1

  a1:a = rand:a(0.6)

  outs a1 * p4, a1 * p5

endin

instr 2

  a1:a = rand:a(0.6)
  kpan:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)
  panl:k = kpan
  panr:k = 1 - kpan

  outs a1 * panl, a1 * panr

endin

instr 3

  a1:a = rand:a(0.6)
  kpan:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)
  panl:k = sqrt(kpan)  // esempio di Curtis Roads
  panr:k = sqrt(1 - kpan)

  outs a1 * panl, a1 * panr

endin

instr 4

  sound:a = rand:a(0.6)
  kpan:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)
  a1:a, a2:a pan2 sound, kpan

  outs a1, a2

endin
</CsInstruments>
<CsScore>
i 1 0  2 0 1
i 1 3  2 1 0
i 2 6  6
i 3 14 5
i 4 20 5
</CsScore>
</CsoundSynthesizer>
