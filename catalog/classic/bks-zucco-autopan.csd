<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-autopan.csd: Autopan
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.11_autopan

          instr     1

a1        rand      .6
k1        oscil     .5, p4, 1  ; p4 controlla la velocitâ¡ di rotazione
kpanl     =         k1
kpanr     =         1-k1
          outs ((a1*kpanl)*.73)*0.389, ((a1*kpanr)*.73)*0.389

          endin

          instr     2
; random pan
a1        rand      .6
kpan      randi     1, 1, -1   ; valori random tra 0 e 1 con interpolazione
al, ar    pan2      a1, kpan, 2
          outs      (al*.73)*0.389, (ar*.73)*0.389

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 1 0 4 3
s
i 1 0 4 .5
s
i 2 0 20
</CsScore>
</CsoundSynthesizer>
