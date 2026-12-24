<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-waveguides-modern.csd: Struck Plates and Tubes
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 32, -2, 6.07, 6.09, 6.11, 7.00, 7.02, 7.04, 7.06, 7.07, 7.09, 7.11, 8.00, 8.02, 8.04, 8.06, 8.07, 8.09, 8.11, 9.00, 9.02, 9.04, 9.06, 10.07, 10.09, 10.11, 11.00, 11.02, 11.04, 11.06)

// Esempio Cap.10.3_wguide1,wguide2,streson.csd

// impulso con risonatore di piastra percossa
instr 1
  krnd:k = randomi:k(0.009, 0.1, 2000)
  sig:a = mpulse(3, krnd)
  freq1:k = randomi:k(60, 500, 0.1)
  freq2:k = randomi:k(60, 500, 0.2)
  cut1:k = randomi:k(1000, 20000, 0.3)
  cut2:k = randomi:k(1000, 20000, 0.4)
  feed1:k = 0.2                       // la somma dei valori di feedback non deve superare il valore = .5
  feed2:k = 0.2
  awg:a = wguide2(sig, freq1, freq2, cut1, cut2, feed1, feed2)
  outs awg * 0.2, awg * 0.2

endin

// rumore bianco con risonatore di piastra percossa
instr 2
  sig:a = rand:a(0.1)
  freq1:k = randomi:k(60, 10000, 1)
  freq2:k = randomi:k(60, 10000, 2)
  cut1:k = randomi:k(60, 20000, 3)
  cut2:k = randomi:k(60, 20000, 4)
  feed1:k = 0.2
  feed2:k = 0.2
  awg:a = wguide2(sig, freq1, freq2, cut1, cut2, feed1, feed2)
  outs awg * 0.2, awg * 0.2

endin

// impulso con waveguide composto da delay line e filtro passa-basso
instr 3
  krnd:k = randomi:k(0.001, 0.1, 2000)
  sig:a = mpulse(3, krnd)
  freq:k = randomi:k(60, 400, 3)
  cut:k = randomi:k(1000, 10000, 4)
  feed:k = 0.5
  awg:a = wguide1(sig, freq, cut, feed)
  outs awg * 0.2, awg * 0.2

endin

// rumore bianco con waveguide composto da delay line e filtro passa-basso
instr 4
  sig:a = rand:a(0.1)
  freq:k = randomi:k(100, 1000, 3)
  cut:k = randomi:k(1000, 10000, 4)
  feed:k = 0.5
  awg:a = wguide1(sig, freq, cut, feed)
  outs awg * 0.2, awg * 0.2

endin

// impulso con risonatore di corda pizzicata
instr 5

  krnd:k = randomi:k(0.009, 0.1, 1000)
  sig:a = mpulse(3, krnd)

  // pitch del risonatore generato da una tabella con scala definita
  // kmelody legge la tabella(f2) in modo casuale generando una melodia
  iscale:i = 2
  melody:k = randomi:k(1, 22, 1)
  kpitch:k = table:k(melody, iscale)  // tabella con scala diatonica

  fdbgain:i = 0.9
  str1:a = streson(sig, cpspch(kpitch), fdbgain)
  str2:a = streson(sig, cpspch(kpitch) * 1.4, fdbgain)
  env:a = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  outs (str1 * env) * 0.2, (str2 * env) * 0.2

endin

// file audio con risonatore di corda pizzicata
// il risultato Ã simile a sonoritâ¡ ottenute con l'effetto flanger o un filtro comb
instr 6

  iscale:i = 2
  melody:k = randomi:k(1, 22, 3)
  kpitch:k = table:k(melody, iscale)
  sig1:a, sig2:a diskin2 "drums_loop.aif", 1, 0, 1
  fdbgain:i = 0.9
  str1:a = streson(sig1, cpspch(kpitch) * 0.9, fdbgain)
  str2:a = streson(sig2, cpspch(kpitch) * 2, fdbgain)
  env:a = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  outs (str1 * env) * 0.2, (str2 * env) * 0.2

endin
</CsInstruments>
<CsScore>
i 1 0 10
s
i 2 0 10
s
i 3 0 10
s
i 4 0 10
s
i 5 0 10
s
i 6 0 10
s
</CsScore>
</CsoundSynthesizer>
