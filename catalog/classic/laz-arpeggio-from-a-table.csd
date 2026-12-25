<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-arpeggio-from-a-table.csd: Arpeggio from a Table
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; An arpeggiator instrument

isize     =         16384
ifn       ftgen     1, 0, isize, 7, 0, isize*0.1, 1, isize*0.8, 1, isize*0.1, 0
ifn       ftgen     2, 0, 4, -2, 1, 1.25, 1.5, 2

          instr     1
kenv      oscili    p4, 1/p3, 1
kpitch    table     phasor:k(p6), 2, 1
asig      oscili    kenv, p5*kpitch
          outall    asig
          endin
</CsInstruments>
<CsScore>
i 1 0  10 .5 440 1
i 1 10 6  .5 330 2
e
</CsScore>
</CsoundSynthesizer>
