<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-eight-sines-modern.csd: Eight Sine Waves
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Esempio Cap.6.1_simple additive

instr 1

  amp:i = p4                                      // ampiezza
  basefreq:i = p5                                 // frequenza base

  // otto oscillatori
  a1:a = poscil:a(amp * 2, basefreq, 1)           // frequenza fondamentale
  a2:a = poscil:a(amp * 0.9, basefreq * 1.2, 1)
  a3:a = poscil:a(amp * 0.8, basefreq * 1.4, 1)
  a4:a = poscil:a(amp * 0.7, basefreq * 1.6, 1)
  a5:a = poscil:a(amp * 0.6, basefreq * 1.8, 1)
  a6:a = poscil:a(amp * 0.5, basefreq * 2, 1)
  a7:a = poscil:a(amp * 0.4, basefreq * 2.2, 1)
  a8:a = poscil:a(amp * 0.3, basefreq * 2.4, 1)

  aout:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8)  // somma degli oscillatori
  aout = aout / 8
  env:k = mxadsr:k(1, 0.5, 0.8, 0.8)

  outs aout * env, aout * env                     // uscita con inviluppo

endin
</CsInstruments>
<CsScore>
i 1 0 10 .6 220
</CsScore>
</CsoundSynthesizer>
