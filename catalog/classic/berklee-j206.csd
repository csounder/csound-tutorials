<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-j206.csd: Study 2.6: Odd and Even
; Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         p3
iamp      =         p4
ipch      =         cpspch(p5)

kenv1     expseg    1, idur * .25, 6, idur * .5, 6, idur * .25, 1
kosc1     oscil     .5, kenv1, 1, -1
kosc2     =         kosc1 * -1
kosc1     =         kosc1 + .5
kosc2     =         kosc2 + .5
aosc1     oscil     .854, ipch, 2, -1
aosc2     oscil     .854, ipch, 3, -1
amix      =         aosc1 * kosc1 + aosc2 * kosc2
          outall    amix
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8192 10 1 0 1 0 1 0 1 0
f 3 0 8192 10 0 1 0 1 0 1 0 1

i 1 0 1 10000 7.04
i 1 + . .     6.11
i 1 + 2 .     6.04
i 1 + 1 .     7.06
i 1 + . .     7.01
i 1 + 2 .     6.06
i 1 + 2 .     7.04
</CsScore>
</CsoundSynthesizer>
