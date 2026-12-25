<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-grain2-row.csd: From Tone to Dust with grain2
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.9.2_grain2.csd

gisine    ftgen     1, 0, 8192, 10, 1, .6, .3
ihanning  ftgen     2, 0, 8192, -20, 2  ; Hanning
ibarlett  ftgen     3, 0, 8192, -20, 3  ; Bartlett (Triangle)

          instr     1

kcps      =         p5                  ; grain freq
kfmd      =         p6                  ; variazione random in Hz.
kgdur     =         p7                  ; durata dei grani in secondi
iovrlp    =         1                   ; numero di grani sovrapposti
kfn       =         1                   ; grain waveform
iwfn      =         1                   ; inviluppo a1

a1        grain2    kcps, kfmd, kgdur, iovrlp, kfn, iwfn

; random pan
kpan      jspline   1, 2, 10
aL, aR    pan2      a1, kpan

adeclick  linseg    0, 0.01, 1, p3-0.05, 1, 0.04, 0, 1, 0

          outs      ((aL*adeclick)*p4)*8.5, ((aR*adeclick)*p4)*8.5

          endin
</CsInstruments>
<CsScore>
i 1 0 5 .1 220 1 1
s
i 1 0 5 .1 220 20 .5
s
i 1 0 5 .1 220 40 .1
s
i 1 0 5 .1 220 60 .08
s
</CsScore>
</CsoundSynthesizer>
