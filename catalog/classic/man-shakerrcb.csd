<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-shakerrcb.csd: Shaker, a Study by Dr. B
; Richard Boulanger. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Instrument #1
          instr     1
kfreq     line      p4, p3, 440
a1        shaker    10000, kfreq, 8, 0.999, 100, 0
          outall    a1/6302
          endin

          instr     2
kfreq     line      p4, p3, 440
kbeans    line      p5, p3, 8
a1        shaker    10000, kfreq, kbeans, 0.98, 2, 0
          outall    a1/6302
          endin
</CsInstruments>
<CsScore>
i 2 0 3 440  10
i 2 + 3 4000 1
e
i 1 0 1 440
i 1 + 1 4000
s
i 1 0 3 440  100
i 1 + 3 4000 1000

e
</CsScore>
</CsoundSynthesizer>
