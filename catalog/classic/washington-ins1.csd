<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; washington-ins1.csd: FOF at 670 Hz
; Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ifreq     =         p4

          instr     1
a3        linseg    0, p3*.3, .153, p3*.2, .191, p3*.5, .458
a33       expseg    668, p3*.8, 672, p3*.2, 667
a333      linseg    20, p3*.2, p6, p3*.8, 20

a1        fof       a3*p7, a33, a333, 0, 0, .1, .12, .009, 100, 4, 2, p3, 0, 1

          outs      a1*.05, a1*.05

          endin
</CsInstruments>
<CsScore>
f 2 0 1024 19 .5 .5 270 .5
f 4 0 512 7 0 50 .25 50 .75 350 .75 62 0

i 1 0 25 0 0 490 1
</CsScore>
</CsoundSynthesizer>
