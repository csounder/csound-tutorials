<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-filcompare.csd: Old Filters and Butterworth Filters
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a1        rand      .305
a2        butterlp  a1, 500
          outall    a2
          endin

          instr     2
a1        rand      .305
a2        tone      a1, 500
          outall    a2
          endin

          instr     3
a1        rand      .305
a2        butterhp  a1, 1000
          outall    a2
          endin

          instr     4
a1        rand      .305
a2        atone     a1, 1000
          outall    a2
          endin

          instr     5
a1        rand      .305
a2        butterbp  a1, 1000, 100
          outall    a2
          endin

          instr     6
a1        rand      .305
a2        reson     a1, 1000, 100
a3        balance   a2, a1
          outall    a3/2
          endin

          instr     7
a1        rand      .305
a2        butterbr  a1, 1000, 100
          outall    a2
          endin

          instr     8
a1        rand      .305
a2        areson    a1, 1000, 100
a3        balance   a2, a1
          outall    a3/2
          endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 1 1
i 3 2 1
i 4 3 1
i 5 4 1
i 6 5 1
i 7 6 1
i 8 7 1
</CsScore>
</CsoundSynthesizer>
