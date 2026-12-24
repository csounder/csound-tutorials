<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-organ.csd: Organ, Left and Right
; Berklee College of Music student. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
kvrate    linseg    .005, p3/4, .005, p3/2, 1, p3/4, .005
kvdpth    linseg    .005, p3/4, .005, p3/2, 1, p3/4, .005
kvib      oscil     p5*kvdpth, p6*kvrate, 1
kport     phasor    1/p3
kenv      expseg    1, p3/2, .5, p3/2, 1
arngmod   foscil    ampdbfs(p7), p8, p9, p10, p11, 1
asig      oscil     arngmod*kenv, cpsoct(p4+kvib+(p12*kport)), 1
          if p13 == 1 kgoto left
          kgoto right
left:
          outs1     asig
          kgoto end
right:
          outs2     asig
end:
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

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
