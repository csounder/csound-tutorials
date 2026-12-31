<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-state-variable-modern.csd: Four Filters Dissolve into Each Other
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Esempio Cap.6.9_statevar-dissolvenze

instr 1

  a1:a = rand:a(1)

  cutoff:k = 1000
  kQ:k = 0.9
  osamps:i = 20      // oversampling del processamento
  // ,aumenta la componente acuta di Q
  ahp:a, alp:a, abp:a, abr:a statevar a1, cutoff, kQ, osamps

  k1:k = line:k(0, p3, 1)
  k2:k = linseg:k(1, p3 / 2, 0, p3 / 2, 1)

  out1:a = ahp * k1  // uscita moltiplicata per 0 e 1
  out2:a = alp * k2
  out3:a = abp * (1 - k1)
  out4:a = abr * (1 - k2)

  right:a = sum:a(out1, out2)
  left:a = sum:a(out3, out4)

  clip1:a = clip(right, 0, 0.9)
  clip2:a = clip(left, 0, 0.9)

  outs clip1*0.26, clip2*0.26  // uscita stereo

endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
