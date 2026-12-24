<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-simple-fm-modern.csd: Simple FM with a Growing Index
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Esempio Cap.7.2_Simple Fm(oscil)

instr 1

  cps:i = p5                                   // frequenza osc portante
  indx:k = linseg:k(0, p3 / 2, p7, p3 / 2, 0)  // inviluppo indice di modulazione
  modulator:a = poscil:a(indx * p6, p6, 1)     // oscillatore modulante
  car:a = poscil:a(p4, cps + modulator, 1)     // oscillatore portante modulato
  env:a = adsr:a(0.5, 0, 1, 0.5)               // inviluppo per il segnale in uscita
  outall car * env

endin
</CsInstruments>
<CsScore>
// p4 = amp
// p5 = freq car
// p6 = freq mod
// p7 = indice di modulazione

i 1 0  4 .6 140 200 1
i 1 5  4 .6 140 200 10
i 1 10 4 .6 140 200 20
i 1 15 4 .6 140 200 40
i 1 20 4 .6 140 200 80
i 1 25 4 .6 140 200 120
</CsScore>
</CsoundSynthesizer>
