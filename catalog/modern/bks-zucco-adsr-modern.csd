<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-adsr-modern.csd: ADSR on a Pulse Wave
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.3.7_adsr

instr 1

  attac:i = p6           // attack
  dec:i = p7             // decay
  sust:i = p8            // sustain
  rel:i = p9             // release

  kadsr:k = adsr:k(attac, dec, sust, rel)
  amp:k = p4             // ampiezza
  kpitch:k = cpspch(p5)  // pitch
  a1:a = vco2(amp * kadsr, kpitch, 0, 0.9) // vco

  outall a1 * 0.61
endin
</CsInstruments>
<CsScore>
i 1 0 2 .6 8.00 1  .4  .06 .0001
i 1 0 2 .6 7.00 1  .4  .06 .0001
i 1 3 2 .6 8.03 .1 .9  .02 .0001
i 1 3 2 .6 7.03 .1 .9  .02 .0001
i 1 6 2 .6 8.06 1  .01 .1  .0001
i 1 6 2 .6 7.06 1  .01 .1  .0001
</CsScore>
</CsoundSynthesizer>
