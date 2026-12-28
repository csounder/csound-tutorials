<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mathews-pg106.csd: Page 106: Chords by Hand
; Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         p4
ipch      =         int( cpspch( p5 ) )

a2        oscil     iamp, ipch, 2
          outall    a2 * 8

          endin
</CsInstruments>
<CsScore>
f 2 0 512 -7 0 50 .999 155 .999 101 -.999 155 -.999 50 0  ; GEN7

t 0 120
i 1 0 4   .00153 7.05
i 1 0 .8  .00153 8.11
i 1 1 1.6 .00153 8.02
i 1 3 1.1 .00153 9.00

i 1 4 4   .00153 7.07
i 1 4 1.1 .00153 9.02
i 1 5 1.6 .00153 8.05
i 1 7 .8  .00153 8.11

i 1 8  4   .00458 7.09
i 1 8  .5  .00458 9.02
i 1 9  .5  .00458 8.07
i 1 10 1.1 .00458 8.09
i 1 11 1.1 .00458 8.11

s
t 0 100
i 1 0 4 .0153 9.00
i 1 0 4 .0153 8.04
i 1 0 4 .0153 8.00
i 1 0 4 .0153 7.07
</CsScore>
</CsoundSynthesizer>
