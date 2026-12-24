<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; washington-ins3.csd: Two Pitches, One Formant
; Hoffman. From The Csound Catalog: University of Washington, students of Richard Karpen. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3
a3        linseg    0, p3*.3, .598, p3*.7, .0513
a33       expseg    650, p3*.8, 670, p3*.2, 650
a34       expseg    280, p3*.8, 270, p3*.2, 280
a333      linseg    20, p3*.5, 820, p3*.5, 20

a1        fof       a3, a33, a333, 0, 40, .003, .02, .007, 25, 4, 2, p3, 0, 1
a11       fof       a3, a34, a333, 0, 40, .003, .02, .007, 25, 4, 2, p3, 0, 1

          outs      a1*.2+a11*.2, a1*.2+a11*.2

          endin
</CsInstruments>
<CsScore>
f 2 0 1024 19 .5 .5 270 .5
f 4 0 512 7 0 50 .25 50 .75 350 .75 62 0

i 3 0 16
</CsScore>
</CsoundSynthesizer>
