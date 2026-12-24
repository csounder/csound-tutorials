<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-clicks-modern.csd: Clicks on Two Resonators
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// Esempio Cap.10.4_mode.csd

instr 1
  // eccitatore ad impulsi
  krnd:k = randomi:k(0.01, 0.2, 1000)
  ecc:a = mpulse(3, krnd)

  // risonatore
  // p5 = damping
  imode:i = 3  // inizia la fase di inizializzazione con un valore casuale
  freq1:k = randomh:k(500, 8000, 2, imode)
  freq2:k = randomh:k(100, 7000, 3, imode)
  mode1:a = mode(ecc, freq1, p5)
  mode2:a = mode(ecc, freq2, p5)
  amode:a = mode1 + mode2

  // uscita
  aout:a = balance(amode, ecc)
  aout = aout * p4

  // random pan
  kpan:k = randi:k(1, 1, -1)
  al:a, ar:a pan2 aout, kpan, 2

  outs al / 78019, ar / 78019
endin
</CsInstruments>
<CsScore>
i 1 0 20 15000 1000
s
</CsScore>
</CsoundSynthesizer>
