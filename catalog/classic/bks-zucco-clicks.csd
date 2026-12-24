<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-clicks.csd: Clicks on Two Resonators
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.10.4_mode.csd

          instr     1
; eccitatore ad impulsi
krnd      randomi   .01, .2, 1000
aecc      mpulse    3, krnd

; risonatore
; p5 = damping
imode     =         3  ; inizia la fase di inizializzazione con un valore casuale
kfreq1    randomh   500, 8000, 2, imode
kfreq2    randomh   100, 7000, 3, imode
amode1    mode      aecc, kfreq1, p5
amode2    mode      aecc, kfreq2, p5
amode     =         amode1+amode2

; uscita
aout      balance   amode, aecc
aout      =         aout*p4

; random pan
kpan      randi     1, 1, -1
al, ar    pan2      aout, kpan, 2

          outs      al/78019, ar/78019
          endin
</CsInstruments>
<CsScore>
i 1 0 20 15000 1000
s
</CsScore>
</CsoundSynthesizer>
