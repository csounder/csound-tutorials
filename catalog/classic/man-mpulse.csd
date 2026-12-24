<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-mpulse.csd: Impulses
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkfreq    init      0.1

          instr     1
kamp      =         .916

a1        mpulse    kamp, gkfreq
          outall    a1
          endin

          instr     2
; Assign the value of p4 to gkfreq
gkfreq    init      p4
          endin
</CsInstruments>
<CsScore>
; Play Instrument #1 for one second.
i 1 0 11
i 2 2 1  0.05
i 2 4 1  0.01
i 2 6 1  0.005
; only last notes are audible
i 2 8  1 0.003
i 2 10 1 0.002

e
</CsScore>
</CsoundSynthesizer>
