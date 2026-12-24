<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-portk-modern.csd: Portk
// Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1)

// by Stefano Cucchi 2020

instr 1

  Freq:k = randomh:k(400, 1300, 4, 2, 550)  // random frequency to oscillators.

  htim:k = linseg:k(0.001, p3 * 0.3, 0.001, p3 * 0.7, 0.125) // portamento-function: start with NO portamento - then portamento.
  kPort:k = portk(Freq, htim)               // pitch with portamento.

  sigL:a = oscili:a(0.4, Freq, 1)           // channel left - NO portamento.
  sigR:a = oscili:a(0.4, kPort, 2)          // channel right - PORTAMENTO.

  outch 1, sigL                             // channel left
  outch 2, sigR                             // channel right

endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
