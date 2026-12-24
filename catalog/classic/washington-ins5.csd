<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; washington-ins5.csd: Falling Octaves
; Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ifreq     =         p4

          instr     5
a3        linseg    0, p3*.3, 1.73, p3*.7, .148
a33       expseg    661, p3*.8, 665, p3*.2, 660
a333      linseg    20, p3*.5, 820, p3*.5, 20

k1        linseg    10, p3*.5, 8, p3*.5, 0

a1        fof       a3, a33, a333, k1, 40, .003, .02, .007, 25, 4, 2, p3, 0, 1

          outs      a1*.5, a1*.5

          endin
</CsInstruments>
<CsScore>
f 2 0 1024 19 .5 .5 270 .5
f 4 0 512 7 0 50 .25 50 .75 350 .75 62 0

i 5 0 16
</CsScore>
</CsoundSynthesizer>
