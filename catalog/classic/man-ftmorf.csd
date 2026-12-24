<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-ftmorf.csd: Morph a Table
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kndx      line      0, p3, 7
          ftmorf    kndx, 1, 2
asig      oscili    .8, 440, 2
          outs      asig, asig

          endin
</CsInstruments>
<CsScore>
f 1 0 8 -2 3 4 5 6 7 8 9 10
f 2 0 1024 10 1  ; contents of f2 dont matter
f 3 0 1024 10 1
f 4 0 1024 10 0 1
f 5 0 1024 10 0 0 1
f 6 0 1024 10 0 0 0 1
f 7 0 1024 10 0 0 0 0 1
f 8 0 1024 10 0 0 0 0 0 1
f 9 0 1024 10 0 0 0 0 0 0 1
f 10 0 1024 10 1 1 1 1 1 1 1

i 1 0 15
e
</CsScore>
</CsoundSynthesizer>
