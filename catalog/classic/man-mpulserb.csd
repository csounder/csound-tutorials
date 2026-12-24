<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-mpulserb.csd: Impulses, a Study by Dr. B
; Richard Boulanger. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

gkfreq    init      0.1

          instr     1
kamp      =         .854
k1        expon     1/p4, p3, 1/p5
a1        mpulse    kamp, k1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; Play Instrument #1 for one second.
i 1 0 4 5 1
s
i 1 0 4 100 10
s
i 1 0 4 10000 1
e
</CsScore>
</CsoundSynthesizer>
