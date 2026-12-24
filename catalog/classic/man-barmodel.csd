<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-barmodel.csd: Struck Metal Bar
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Instrument #1.
          instr     1
aq        barmodel  1, 1, p4, 0.001, 0.23, 5, p5, p6, p7
          outall    aq
          endin
</CsInstruments>
<CsScore>
i 1 0.0 0.5 3  0.2 500  0.05
i 1 0.5 0.5 -3 0.3 1000 0.05
i 1 1.0 0.5 -3 0.4 1000 0.1
i 1 1.5 4.0 -3 0.5 800  0.05
e
; barmodel
</CsScore>
</CsoundSynthesizer>
