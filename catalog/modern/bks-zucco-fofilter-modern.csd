<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-fofilter-modern.csd: Formant Filter on a Buzz
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 11, 1)

// Esempio Cap.6.11_fofilter(nogui).csd

instr 1
  // additiva di parziali cosinusoidali

  cps:k = 110                  // frequenza
  knh:k = 80                   // numero di armoniche
  klh:k = 1                    // armonica piË bassa
  mul:k = randomi:k(0, 1, 10)  // incrementa l'ampiezza delle parziali

  vib:k = lfo:k(2, 5)

  sig:a = gbuzz(0.6, cps + vib, knh, klh, mul, 1)

  // fofilter
  freq:k = randomi:k(60, 2000, 1)
  ris:k = 0.007
  dec:k = 0.04
  filt:a = fofilter(sig, freq, ris, dec)

  aout:a = clip(filt, 0, 0.9)  // limiter

  outall aout

endin
</CsInstruments>
<CsScore>
// a cosine wave

i 1 0 10
</CsScore>
</CsoundSynthesizer>
