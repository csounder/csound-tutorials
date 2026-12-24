<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-1shaker.csd: Shaker
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Instrument #1
          instr     1
kfreq     line      p4, p3, 440
a1        shaker    10000, kfreq, 8, 0.999, 100, 0
          outall    a1/32768
          endin
</CsInstruments>
<CsScore>
i 1 0 1 440
i 1 + 1 4000

e
</CsScore>
</CsoundSynthesizer>
