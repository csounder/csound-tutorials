<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-groovy-modern.csd: Groovy
// Susanne Hein. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .5)
Tab2@global:i = ftgen(2, 0, 1024, -7, 1, 500, 1, 6, 2, 500, 2, 6, 1)

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: susanne hein
// instrument: groovy.orc

instr 1
  safenv:k = linseg:k(0, 0.05, p5 * 0.122, p3 - 0.5, p5 * 0.122, 0.45, 0)
  cps:k = randi:k(p4 * 0.2, 4, 0.1111)
  cps = cps + p4
  ndex:k = randi:k(2.0, 5, 0.2343)
  ndex = ndex + 2.1
  kspeed:k = randi:k(1.181 / 2, 1.0, 0.45252)
  kspeed = 1.181 + kspeed
  mod:k = oscil:k(1, kspeed, 2)
  afm:a = foscil(safenv, cps, 1, mod, ndex, 1)
  rev:a = alpass(afm, 0.5, 0.02)
  outall rev
endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: SUSANNE HEIN
// SCORE FOR: GROOVY.ORC
i 1 0 10 440      1
i 1 0 10 554.3654 1
i 1 0 10 659.2552 1
i 1 0 10 739.9890 1
e
</CsScore>
</CsoundSynthesizer>
