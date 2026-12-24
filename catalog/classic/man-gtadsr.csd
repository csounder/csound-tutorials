<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-gtadsr.csd: An Envelope with a Gate
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
gkamp     =         p4
gkfr      =         p5
gkgate    =         1
gkatt     =         p6
gkdec     =         p7
gksus     =         p8
gkrel     =         p9
          endin

          instr     2
a1        oscili    gkamp, gkfr
a2        gtadsr    a1, gkatt, gkdec, gksus, gkrel, gkgate
          outall    a2*.85
gkgate    =         0  ;
          endin
</CsInstruments>
<CsScore>
i 1 0   1 1 440 0.1  0.1 0.5 0.1
i 1 1.2 1 1 660 0.01 0.1 0.2 0.3
i 1 2.5 1 1 550 0.01 0.1 0.7 1
i 2 0   5
</CsScore>
</CsoundSynthesizer>
