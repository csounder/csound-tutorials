<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-delay-modern.csd: Two Delay Lines
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.12.1_simple_delay

instr 1

  a1:a = pluck(0.6, 440, 440, 0, 1)                       // segnale ingresso

  // prima linea di ritardo
  buf1:a delayr 1                                         // buffer memoria
  del1:a = deltapi(p4)                                    // punto da cui prelevare il segnale
  feed1:a = p6 * del1 + a1                                // numero di ripetizioni
  delayw feed1                                            // scrive il segnale in ritardo

  // seconda linea di ritardo
  buf2:a delayr 1
  del2:a = deltapi(p5)
  feed2:a = p6 * del2 + a1
  delayw feed2

  // uscita audio stereo
  declick:k = linseg:k(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)

  outs (a1 + del1 * 0.5) * declick, (a1 + del2 * 0.5) * declick // suono originale+delay

endin
</CsInstruments>
<CsScore>
// p4,p5 = valori di ritardo (left,right)
// p6 = feedback (0 = no feedback)

i 1 0 4 .1 .2 0
s
i 1 0 4 .2 .4 .1
s
i 1 0 4 .3 .5 1
s
i 1 0 4 .1 .2 .9
s
</CsScore>
</CsoundSynthesizer>
