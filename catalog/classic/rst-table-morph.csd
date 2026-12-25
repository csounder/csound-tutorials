<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-table-morph.csd: Morph through Six Waves
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giTab13   ftgen     13, 0, 1024, 10, 1

giTab14   ftgen     14, 0, 1024, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1

giTab15   ftgen     15, 0, 1024, 10, 1, .2, .3, .4, .5, .6

giTab16   ftgen     16, 0, 1024, 10, 0, 0, 1, 0, 10, 1, 2, 12

giTab17   ftgen     17, 0, 1024, 10, 1, .5, .333, .25, .1, .05, .02, .01, .001

giTab18   ftgen     18, 0, 1024, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, .44, .5, 1

          instr     1

kndx      linseg    0, p3/2, 15, p3/2, 0
          ftmorf    kndx, 1, 2
asig      oscili    .8, 440, 2
          outs      asig, asig

          endin
</CsInstruments>
<CsScore>
f 1 0 16 -2 3 13 4 14 5 15 6 16 7 17 8 18 9 17 10 16

f 2 0 1024 10 1  ; contents of f2 dont matter

f 3 0 1024 10 1
f 4 0 1024 10 0 1
f 5 0 1024 10 0 0 1
f 6 0 1024 10 0 0 0 1
f 7 0 1024 10 0 0 0 0 1
f 8 0 1024 10 0 0 0 0 0 1
f 9 0 1024 10 0 0 0 0 0 0 1
f 10 0 1024 10 0 0 0 0 0 0 1

i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
