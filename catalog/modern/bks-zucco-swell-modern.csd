<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-swell-modern.csd: A Tone that Comes and Goes
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 1)

// Esempio Cap3.2
instr 1
  amp:k = linseg:k(0, p3 / 2, 0.5, p3 / 2, 0)  // inviluppo di ampiezza
  a1:a = oscil:a(amp, 440, 1)                  // il parametro ampiezza prende come argomento l'inviluppo kamp
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 8
</CsScore>
</CsoundSynthesizer>
