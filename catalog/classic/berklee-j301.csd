<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j301.csd: Study 3.1: Glide and Tie
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         p3
iamp      =         p4
ipamp     =         p5
ipch      =         cpspch(p6)
ippch     =         cpspch(p7)
itime     =         p8

kenv1     linseg    ipamp, itime, iamp, idur - itime, iamp
kenv2     linseg    ippch, itime, ipch, idur - itime, ipch

aosc1     oscil     kenv1, kenv2, 1, -1
          outall    aosc1

          endin
</CsInstruments>
<CsScore>
f 1 0 2 2 1 -1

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
