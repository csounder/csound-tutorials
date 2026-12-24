<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-bassline-modern.csd: Bass Line
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.3.5_Bassline

instr 1

  freq:k = p4                                         // velocitâ¡ loop
  trig:k = 0
  amp:k = 0.7
  sig:k = loopseg(freq, trig, 0, 0, 1, amp, 1, 0)     // inviluppo ampiezza
  note:k = lpshold(freq, trig, 1, cpspch(6.01), 1, cpspch(7.00), 1, cpspch(6.02), 1, cpspch(9.00), 1, cpspch(6.01), 1, cpspch(7.02), 1, cpspch(9.00), 1, cpspch(6.01), 1, cpspch(6.02), 1)
  a1:a = vco2(sig, note)                              // vco sawtooth
  kmoog:k = linseg:k(100, p3 / 2, 9000, p3 / 2, 100)  // frequenza controllo filtro moog
  filt:a = moogladder(a1, kmoog, 0.6)                 // emulazione filtro moog
  outall filt * 2.3                                   // uscita vco filtrato

endin
</CsInstruments>
<CsScore>
i 1 0 20 .8
</CsScore>
</CsoundSynthesizer>
