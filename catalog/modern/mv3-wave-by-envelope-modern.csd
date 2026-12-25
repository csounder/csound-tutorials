<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-wave-by-envelope-modern.csd: An Envelope for the Waveform
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 1, 1, 1)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1, 0, .9, 0, .8, 0, .7)
Tab4@global:i = ftgen(4, 0, 4096, 10, 1, 1, .9, 1, .8, 1, .7, .6)

// Esempio Cap.3.3b_linseg_oscilikt.csd

instr 1

  func:k = linseg:k(1, p3 / 2, 4, p3 / 2, 1)
  amp:i = 0.6
  env:k = line:k(1, p3, 0)

  suono:a = oscilikt:a(amp * env, 220, func)

  outall suono

endin
</CsInstruments>
<CsScore>
i 1 0 4
</CsScore>
</CsoundSynthesizer>
