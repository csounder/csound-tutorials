<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-organ-modern.csd: Organ, Left and Right
// Berklee College of Music student. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  vrate:k = linseg:k(0.005, p3 / 4, 0.005, p3 / 2, 1, p3 / 4, 0.005)
  vdpth:k = linseg:k(0.005, p3 / 4, 0.005, p3 / 2, 1, p3 / 4, 0.005)
  vib:k = oscil:k(p5 * vdpth, p6 * vrate, 1)
  kport:k = phasor:k(1 / p3)
  env:k = expseg:k(1, p3 / 2, 0.5, p3 / 2, 1)
  rngmod:a = foscil(ampdbfs(p7), p8, p9, p10, p11, 1)
  sig:a = oscil:a(rngmod * env, cpsoct(p4 + vib + (p12 * kport)), 1)
  if p13 == 1 kgoto left
  kgoto right
left:
  outs1 sig
  kgoto end
right:
  outs2 sig
end:
endin
</CsInstruments>
<CsScore>
i 1 0 .1 14.0 .2 0 -8 200 .5 1.5 2 0 1
i 1 + .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 1 .  6.0  .2 0 -8 200 .5 1.5 2 0 1

i 1 1 .1 14.0 .2 0 -8 200 .5 1.5 2 0 2
i 1 + .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 . .  <    .  . .  .   .  .   . . .
i 1 2 .  6.0  .2 0 -8 200 .5 1.5 2 0 2

e
</CsScore>
</CsoundSynthesizer>
