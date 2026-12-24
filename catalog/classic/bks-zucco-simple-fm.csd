<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-simple-fm.csd: Simple FM with a Growing Index
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.7.2_Simple Fm(oscil)

          instr     1

icps      =         p5                      ; frequenza osc portante
kindx     linseg    0, p3/2, p7, p3/2, 0    ; inviluppo indice di modulazione
amodulator poscil    kindx*p6, p6, 1        ; oscillatore modulante
acar      poscil    p4, icps+amodulator, 1  ; oscillatore portante modulato
aenv      adsr      0.5, 0, 1, 0.5          ; inviluppo per il segnale in uscita
          outall    acar*aenv

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
; p4 = amp
; p5 = freq car
; p6 = freq mod
; p7 = indice di modulazione

i 1 0  4 .6 140 200 1
i 1 5  4 .6 140 200 10
i 1 10 4 .6 140 200 20
i 1 15 4 .6 140 200 40
i 1 20 4 .6 140 200 80
i 1 25 4 .6 140 200 120
</CsScore>
</CsoundSynthesizer>
