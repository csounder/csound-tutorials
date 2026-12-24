<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-phase-modulation-modern.csd: Phase Modulation with Feedback
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Esempio Cap.7.5_phase_modulation

instr 1

  car:i = p5                                              // freq carrier
  amp:i = p4                                              // ampiezza
  modfreq:k = linseg:k(p6 / 2, p3 / 2, p6, p3 / 2, p6 / 2) // freq modulazione
  index:k = linseg:k(0, p3 / 2, p7, p3 / 2, 0)            // indice di modulazione
  feedback:k = p8                                         // feedback
  mod:a = oscili:a(index, modfreq, 1)                     // oscillatore modulante
  phase:a = phasor:a(car)                                 // generatore di frequenza per tablei
  carrier:a init 0                                        // inizializzo il carrier per il feedback
  carrier = tablei:a(phase + mod + (carrier * feedback), 1, 1, 0, 1) // car+mod+feedbk
  env:k = adsr:k(0.01, 0.9, 1, 0.6)                       // inviluppo d'ampiezza
  outall (carrier * amp) * env                            // uscita audio

endin
</CsInstruments>
<CsScore>
// p4 = ampiezza
// p5 = carrier
// p6 = modulation
// p7 = indice di modulazione
// p8 = feedback

i 1 0 4 .6 440 100 2 0
s
i 1 0 4 .6 440 440 6 .1
s
</CsScore>
</CsoundSynthesizer>
