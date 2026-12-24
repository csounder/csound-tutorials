<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-gen-11-modern.csd: Four Cosine Spectra
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 11, 10, 1)
Tab2@global:i = ftgen(2, 0, 16384, 11, 10, 5)
Tab3@global:i = ftgen(3, 0, 16384, 11, 20, 1)
Tab4@global:i = ftgen(4, 0, 16384, 11, 40, 10)

// Esempio Cap.3.26_Gen11

instr 1  // gen11
  amp:i = 0.6
  wave:i = p4
  env:k = adsr:k(0.6, 0.3, 1, 0)
  a1:a = poscil:a(amp * env, 220, wave)
  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0 5 1
s
i 1 0 5 2
s
i 1 0 5 3
s
i 1 0 5 4
s
</CsScore>
</CsoundSynthesizer>
