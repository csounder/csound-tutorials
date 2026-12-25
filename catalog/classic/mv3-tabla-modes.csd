<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-tabla-modes.csd: A Drum Loop Plays the Tabla
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.10.5_Dahina tabla.csd

          instr     1
; input con file audio
aecc, aecc2 diskin2   "drums_loop.aif", 1, 0, 1

; risonatore
; Dahina tabla modal ratios [1, 2.89, 4.95, 6.99, 8.01, 9.02]
; p5 = pitch base
; p6 = damping
amode1    mode      aecc, cpspch(p5)*1, p6
amode2    mode      aecc, cpspch(p5)*2.89, p6
amode3    mode      aecc, cpspch(p5)*4.95, p6
amode4    mode      aecc, cpspch(p5)*6.99, p6
amode5    mode      aecc, cpspch(p5)*8.01, p6
amode6    mode      aecc, cpspch(p5)*9.02, p6

aresonator sum       amode1, amode2, amode3, amode4, amode5, amode6

aout      balance   aresonator, aecc

          outs      (aout*p4)*.76, (aout*p4)*.76

          endin
</CsInstruments>
<CsScore>
i 1 0 2 1 8.01 100
s
i 1 0 2 1 8.04 100
s
i 1 0 4 1 9.04 100
s
</CsScore>
</CsoundSynthesizer>
