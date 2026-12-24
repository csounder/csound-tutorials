<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-5prepiano.csd: Prepared Piano
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; ;          fund NS detune stiffness decay loss (bndry) (hammer) scan prep
aa, ab    prepiano  60, 3, 10, p4, 3, 0.002, 2, 2, 1, 5000, -0.01, p5, p6, 0, 0.1, 1, 2
          outs      (aa*.2)*3.3, (ab*.2)*3.3

          endin
</CsInstruments>
<CsScore>
f 1 0 8 2 1 0.6 10 100 0.001  ; 1 rattle
f 2 0 8 2 1 0.7 50 500 1000  ; 1 rubber
i 1 0.0 1   1  0.09 20
i 1 1   .   -1 0.09 40  ; 1 -> skip initialisation
i 1 2   .   -1 0.09 60
i 1 3   .   -1 0.09 80
i 1 4   1.8 -1 0.09 100
e
</CsScore>
</CsoundSynthesizer>
