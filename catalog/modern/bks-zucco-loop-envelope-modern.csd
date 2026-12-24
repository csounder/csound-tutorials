<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-loop-envelope-modern.csd: An Envelope that Repeats
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 0, 1, 0, 1, 0, 1)

// Esempio Cap.3.4_loopseg

instr 1

  freq:k = p4     // velocitï¿½ loop
  trig:k = 0      // attiva loopseg
  time0:i = 0     // definisce segmenti
  value0:k = 0
  time1:i = 1
  value1:k = 0.5  // ampiezza
  time2:i = 1
  value2:k = 0

  sig:k = loopseg(freq, trig, time0, value0, time1, value1, time2, value2)

  a1:a = oscil:a(sig, 220, 1)

  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0  4  2
i 1 5  5  .2
i 1 11 10 8
</CsScore>
</CsoundSynthesizer>
