<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-bubble-modern.csd: Bubbles
// Susanne Hein. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0.15, 0.8, 0.3, 0.7, 0.6, 0.6, 0.8, 0.5, 1, 0.25)

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: susanne hein
// instrument: bubble.orc

instr 1
  igain:i = p5 * 10000
  eds:i = (p3 - 0.005) / 7.0
  env:a = linseg:a(0, 0.005, igain * 0.6, eds, igain, eds, igain * 0.6, eds, igain * 0.2, eds, igain * 0.35, eds, igain * 0.2, eds, igain * 0.05, eds, 0.0)
  mod:a = oscil:a(0.2, p4, 1)
  afr:a = p4 + mod
  sig:a = oscil:a(env, afr, 1)
  outall sig / 9000
endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: SUSANNE HEIN
// SCORE FOR: BUBBLE.ORC
t 0 120
i 1 0.0      0.5      733.172974 .184
i 1 1        0.5      442.878448 .792
i 1 1.5      0.5      642.013550 .795
i 1 2.602468 0.497723 510.203766 .0512
i 1 3.101191 0.40910  348.716339 .603
i 1 3.43101  0.48590  561.195801 .0492
i 1 4        0.433    251.866043 .797
i 1 4.5      0.6      579.712219 .627
i 1 5        0.54905  981.037170 .0408
i 1 5.5      0.46609  502.211914 .306
i 1 6        0.51485  115.129730 .804
e
</CsScore>
</CsoundSynthesizer>
