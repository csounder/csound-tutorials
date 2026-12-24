<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-table.csd: Table Studies
; MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kamp      linseg    0, p3*.1, .61, p3*.9, 0
kpch      table     p4, 2    ; INDEX AN 8-NOTE PITCH TABLE VIA NOTE LIST
a1        oscil     kamp, cpspch(kpch), 1
          outall    a1
          endin

          instr     2
kamp      linseg    0, p3*.1, .61, p3*.9, 0
k1        phasor    1        ; CYCLE ONCE PER SECOND
kpch      table     k1*8, 2  ; THROUGH AN 8-NOTE PITCH TABLE (F2)
a1        oscil     kamp, cpspch(kpch), 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; TABLE STUDIES 12/16/89

f 1 0 512 10 1
f 2 0 8 -2 8.00 8.02 8.04 8.05 8.07 8.09 8.11 9.00

; #1 DIRECT INDEXING FROM THE NOTE LIST
; p4=table index

i 1 0 .25 7
i . + .   6
i . + .   5
i . + .   4
i . + .   3
i . + .   2
i . + .   1
i . + .   0
s

; #2 DYNAMIC INDEX OF TABLE VIA PHASOR
; THE CPS OF PHASOR IS 1 CYCLE PER SECOND
; Thus, duration determines the number of times the scale is repeated

i 2 0   1
i . 1.5 2
i . 4   4
e
</CsScore>
</CsoundSynthesizer>
