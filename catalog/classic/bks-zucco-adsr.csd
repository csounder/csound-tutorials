<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-adsr.csd: ADSR on a Pulse Wave
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.7_adsr

          instr     1

iattac    =         p6                         ; attack
idec      =         p7                         ; decay
isust     =         p8                         ; sustain
irel      =         p9                         ; release

kadsr     adsr      iattac, idec, isust, irel
kamp      =         p4                         ; ampiezza
kpitch    =         cpspch(p5)                 ; pitch
a1        vco2      kamp*kadsr, kpitch, 0, .9  ; vco

          outall    a1*.61
          endin
</CsInstruments>
<CsScore>
i 1 0 2 .6 8.00 1  .4  .06 .0001
i 1 0 2 .6 7.00 1  .4  .06 .0001
i 1 3 2 .6 8.03 .1 .9  .02 .0001
i 1 3 2 .6 7.03 .1 .9  .02 .0001
i 1 6 2 .6 8.06 1  .01 .1  .0001
i 1 6 2 .6 7.06 1  .01 .1  .0001
</CsScore>
</CsoundSynthesizer>
