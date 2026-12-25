<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-fof2-voices-modern.csd: A Vowel from Three Notes
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.9.8_fof2

gifn@global:i = ftgen(1, 0, 16384, 11, 1)
gshape@global:i = ftgen(10, 0, 8192, 19, 0.5, 0.5, 270, 0.5)

instr 1

  amp:k = p4   // ampiezza

  // formanti
  form1:k = line:k(p6, p3, p7)

  // larghezza di banda delle formanti
  bn1:k = line:k(p8, p3, p9)

  fund:k = p5  // frequenza fondamentale
  oct:k = 0    // indice di ottavizzazione
  // 0.003,0.02,0.007 valori consigliati per la sintesi vocale
  ris:k = 0.003
  kdur:k = 0.02
  dec:k = 0.007
  olaps:i = 1000 // massimo numero di fof
  fna:i = 1    // funzione sinusoide
  fnb:i = 10   // funzione attack,decay
  idur:i = p3  // durata di fof

  // vibrato con componente random
  vib:k = jitter(4, 0.5, 20)
  kphs:k = 0   // No phase modulation (constant kphs)

  gliss:k = line:k(0, p3, 0.8)

  // inviluppo
  kadsr:k = adsr:k(0.3, 1, 0.4, 0.2)

  a1:a = fof2(amp * kadsr, fund + vib, form1, oct, bn1, ris, kdur, dec, olaps, fna, fnb, idur, kphs, gliss)

  outs a1, a1

endin
</CsInstruments>
<CsScore>
// p4 = ampiezza
// p5 = frequenza base
// p6,p7 = glissando tra formanti
// p8,p8 = larghezza di banda delle formanti

i 1 0 4 .8 60 650 400 80 70
s
i 1 0 4 .8 120 650 400 80 70
s
i 1 0 4 .8 240 650 400 80 70
s
i 1 0 4 .8 480 650 400 80 70
s
</CsScore>
</CsoundSynthesizer>
