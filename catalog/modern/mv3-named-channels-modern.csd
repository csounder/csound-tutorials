<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-named-channels-modern.csd: Send a Guitar to Another Instrument
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.12.10_chnset

instr 1

  a1:a = diskin2:a("guitar.wav", 1, 0, 1)
  chnset a1, "guitar"           // uscita del segnale a1

endin

instr 2

  input:a = chnget:a("guitar")  // segnale a1 entra in ainput
  k1:k = randomi:k(100, 2000, 1)
  a1:a = butterbp(input, k1, 1000)
  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0 8
i 2 0 8
</CsScore>
</CsoundSynthesizer>
