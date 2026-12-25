<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-bowed-event.csd: A Bow that Fades
; Shengzheng Zhang. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

itmp      ftgen     1, 0, 1024, 10, 1

gkele1    init      0

          instr     4

ktrig     metro     1
          if (ktrig != 1) goto even

          event     "i", 5, 0, 3

even:
ktrig     =         0
gkele1    =         7.11
          endin

          instr     5

kamp      expon     1, p3, 0.01
kele1     =         gkele1
kele1     =         cpspch(kele1)
; a1 vco2 10000*kamp, kele1
a1        wgbow     1.34*kamp, kele1, kamp*5, 0.127236, 8, 0.01*kamp, 1, 110

          outs      a1, a1

          endin
</CsInstruments>
<CsScore>
i 4 0 5
</CsScore>
</CsoundSynthesizer>
