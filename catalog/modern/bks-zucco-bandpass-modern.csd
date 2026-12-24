<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-bandpass-modern.csd: Three Widths of a Band-Pass
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Esempio Cap.6.8_Bandpass filter(nogui)

instr 1

  klfo:k = poscil:k(3, 5, 1)           // lfo
  a1:a = buzz(1, 110 + klfo, 100, 1)
  a2:a = buzz(1, 220 + klfo, 100, 1)
  asum:a = sum:a(a1, a2)               // somma di due signal buzz
  freq:k = randomi:k(1000, 4000, 1)    // curva random per filtro
  band:k = p4                          // larghezza di banda
  filt:a = butterbp(asum, freq, band)  // filtro passabanda
  aout:a = balance(filt, asum)         // bilanciamento audio dei due segnali
  outall aout * 0.7

endin
</CsInstruments>
<CsScore>
i 1 0 10 10
s
i 1 0 10 100
s
i 1 0 10 1000
s
</CsScore>
</CsoundSynthesizer>
