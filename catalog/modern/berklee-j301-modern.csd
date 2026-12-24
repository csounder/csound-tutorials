<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j301-modern.csd: Study 3.1: Glide and Tie
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2, 2, 1, -1)

instr 1
  dur:i = p3
  amp:i = p4
  pamp:i = p5
  pch:i = cpspch(p6)
  ppch:i = cpspch(p7)
  time:i = p8

  env1:k = linseg:k(pamp, time, amp, dur - time, amp)
  env2:k = linseg:k(ppch, time, pch, dur - time, pch)

  osc1:a = oscil:a(env1, env2, 1, -1)
  outall osc1

endin
</CsInstruments>
<CsScore>
i 1 0 1 .854 0   7.04 7.04 1
i 1 + . .    pp4 7.11 pp6  .1

i 1 + .1666 . pp4 8.04 pp6 .05
i 1 + .     . pp4 8.01 pp6 .
i 1 + .     . pp4 7.09 pp6 .

i 1 + . . pp4 8.04 pp6 .05
i 1 + . . pp4 8.01 pp6 .
i 1 + . . pp4 7.09 pp6 .

i 1 + . . pp4 8.02 pp6 .
i 1 + . . pp4 7.11 pp6 .
i 1 + . . pp4 7.07 pp6 .

i 1 + 1  . pp4 8.07 pp6 .05
i 1 + .5 . pp4 8.06 pp6 .
i 1 + .  . pp4 8.04 pp6 .
</CsScore>
</CsoundSynthesizer>
