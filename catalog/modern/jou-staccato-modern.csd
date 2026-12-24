<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-staccato-modern.csd: Expression: Staccato
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  // expseg to create staccato
  env:k = expseg:k(1, p3 * 0.20, 0.001, p3 * 0.80, 0.001)
  cps:k = cpspch(p4)
  sig:a = oscili:a(1, cps, 1)
  outs (sig * env) * 0.85, (sig * env) * 0.85
endin
</CsInstruments>
<CsScore>
// sine

i 1 0 2 8.00
i 1 + 2 8.02
i 1 + 2 8.03
i 1 + 2 8.05
e
</CsScore>
</CsoundSynthesizer>
