<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-random-scale-modern.csd: Random Melody from a Scale
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 32, -2, 6.07, 6.09, 6.11, 7.00, 7.02, 7.04, 7.06, 7.07, 7.09, 7.11, 8.00, 8.02, 8.04, 8.06, 8.07, 8.09, 8.11, 9.00, 9.02, 9.04, 9.06, 10.07, 10.09, 10.11, 11.00, 11.02, 11.04, 11.06)

// Esempio Cap.3.16_random melody2

instr 1

  function:i = 2
  rndmelody:k = randomh:k(1, 22, 8)
  kpitch:k = table:k(rndmelody, function)
  a1:a = poscil:a(0.6, cpspch(kpitch), 1)

  outall a1

endin
</CsInstruments>
<CsScore>
// major

i 1 0 20
</CsScore>
</CsoundSynthesizer>
