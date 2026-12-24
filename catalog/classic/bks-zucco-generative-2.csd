<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-generative-2.csd: Generative Study 2: Percussion in Canon
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.21_Generative2

          instr     1

krndtime  linseg    .1, p3/4, 4, p3/4, .2, p3/4, 10, p3/4, .1
krnddur   random    .02, .1   ; durata random di ogni evento
ktrig1    metro     krndtime  ; intervallo tra un evento e il successivo
kdur      =         krnddur   ; durata di ogni evento (p3 nella score)
kwhen     =         0         ; attacco (p2 nella score)
          schedkwhennamed ktrig1, 0, 100, "percussion1", kwhen, kdur
          schedkwhennamed ktrig1, 0, 100, "percussion2", kwhen+4, kdur
          schedkwhennamed ktrig1, 0, 100, "percussion3", kwhen+8, kdur
          schedkwhennamed ktrig1, 0, 100, "percussion4", kwhen+12, kdur
          schedkwhennamed ktrig1, 0, 100, "percussion5", kwhen+24, kdur
          schedkwhennamed ktrig1, 0, 100, "water", kwhen+32, kdur

          endin

          instr     percussion1
a1        guiro     .5, .01
          outs      a1*.37, (a1*0)*.37
          endin

          instr     percussion2
a1        cabasa    .5, .07
          outs      (a1*0)*.37, a1*.37
          endin

          instr     percussion3
a1        sleighbells .5, .01
          outs      a1*.37, (a1*0)*.37
          endin

          instr     percussion4
a1        tambourine .5, .01
          outs      (a1*0)*.37, a1*.37
          endin

          instr     percussion5
a1        stix      .5, .1
          outs      (a1*0)*.37, a1*.37
          endin

          instr     water
a1        dripwater .5, .09, 10, .9
; random pan
kpan      =         birnd(1)
al, ar    pan2      a1, kpan, 2
          outs      al*.37, ar*.37
          endin
</CsInstruments>
<CsScore>
i 1 0 60
</CsScore>
</CsoundSynthesizer>
