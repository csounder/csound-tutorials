<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-singing-a-modern.csd: A Tenor Sings A
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 19, 0.5, 0.5, 270, 0.5)

// Esempio Cap.9.8_vocal synthesis

instr 1

  amp:k = p4                                     // ampiezza

  // formanti tenore "a"
  form1:k = 650
  form2:k = 1080
  form3:k = 2650
  form4:k = 2900
  form5:k = 3250

  // larghezza di banda delle formanti tenore
  bn1:k = 80
  bn2:k = 90
  bn3:k = 120
  bn4:k = 130
  bn5:k = 140

  fund:k = linseg:k(p5, p3 / 2, p6, p3 / 2, p5)  // frequenza fondamentale

  oct:k = 0
  // 0.003,0.02,0.007 valori consigliati per la sintesi vocale
  ris:k = 0.003
  kdur:k = 0.02
  dec:k = 0.007
  olaps:i = 100
  fna:i = 1                                      // funzione sinusoide
  fnb:i = 2                                      // funzione attack,decay
  idur:i = p3                                    // durata di fof

  // vibrato con componente random
  kjitter:k = jitter(8, 1, 3)
  vib:k = lfo:k(2, kjitter)

  k1:k = madsr:k(1, 0, 1, 0.01)                  // inviluppo d'ampiezza

  a1:a = fof(amp * k1, fund + vib, form1, oct, bn1, ris, kdur, dec, olaps, fna, fnb, idur)
  a2:a = fof(amp * k1, fund + vib, form2, oct, bn2, ris, kdur, dec, olaps, fna, fnb, idur)
  a3:a = fof(amp * k1, fund + vib, form3, oct, bn3, ris, kdur, dec, olaps, fna, fnb, idur)
  a4:a = fof(amp * k1, fund + vib, form4, oct, bn4, ris, kdur, dec, olaps, fna, fnb, idur)
  a5:a = fof(amp * k1, fund + vib, form5, oct, bn5, ris, kdur, dec, olaps, fna, fnb, idur)

  aout:a = a1 + a2 + a3 + a4 + a5

  env:k = linseg:k(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0) // declick

  outs ((aout) * env) * 0.81, ((aout) * env) * 0.81

endin
</CsInstruments>
<CsScore>
i 1 0 .5 .3 100 300
s
i 1 0 .6 .3 300 200
s
i 1 0 .7 .3 300 80
s
i 1 0 .9 .3 80 200
s
i 1 0 1.5 .3 200 200
s
i 1 0 3 .3 100 100
s
</CsScore>
</CsoundSynthesizer>
