<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-glissando-modern.csd: Up an Octave and Back
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 1)

// Esempio Cap.3.3_glissando

instr 1

  amp:k = linseg:k(0, p3 / 2, 0.5, p3 / 2, 0)
  freq:k = linseg:k(220, p3 / 2, 440, p3 / 2, 220)
  a1:a = oscili:a(amp, freq, 1)

  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0 8
</CsScore>
</CsoundSynthesizer>
