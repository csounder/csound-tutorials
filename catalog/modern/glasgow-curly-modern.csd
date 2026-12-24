<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-curly-modern.csd: Curly
// Neal Wade. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: neal wade
// instrument: curly.orc
// p3 = duration
// p4 = amplitude
// p5 = carrier frequency (fc)
// p6 = fm/fc
// p7 = maximum modulation index
// p8 = reverb mix

grev@global:a init 0

instr 1
  denv:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)
  fmenv:k = expon:k(1, p3, 5)
  ifm:i = p5 * p6
  id:i = ifm * p7
  mod:k = oscili:k(id * denv, fmenv * ifm, 1)
  freq:k = line:k(1, p3, 10)
  a1:a = oscili:a(p4, freq * (p5 + mod), 1)
  outall a1 / 2
  grev = grev + a1 * p8
endin

instr 2
  a1:a = reverb(grev, p4)
  outall a1 / 2
  grev = 0
endin
</CsInstruments>
<CsScore>
// Centre for Music Technology - Glasgow University
// Software Synthesis and Composition Systems
// Tutor: Dr Miranda
// Student Name: Neal Wade
// Score for: curly.orc
// pfields:
// p4 = amplitude
// p5 = carrier (fc)
// p6 = fm/fc ratio
// p7 = maximum modulation index
// p8 = reverb mix

i 1 0 6 1.46 150 5 1 .02
// pfields for reverb:
// p4 = amplitude scaler

i 2 0 7 1
e
</CsScore>
</CsoundSynthesizer>
