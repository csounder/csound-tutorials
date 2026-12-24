<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-leaves.csd: Bubbling Cauldron
; Eloy Anzola. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; BUBBLING CAULDRON FROM CUBEWATER , VARIATION ON KIM CASCONE'S WATER BY ELOY ANZOLA

          instr     8

igain     =         p4
ifreq     =         p5            ; MUST BE VALUES < OR CLOSE TO 1, CONTROLS PITCH
krt       =         p6            ; THIS IS THE FRQ OF THE RANDH OUTPUT & CLK OSC
ipantab   =         p7

ksh       randh     5000, krt

; a2       oscil     2, 100, 1           ;SINE OSC (F1) CONTROLLED BY S&H
a2        rand      .458

ksh       =         ksh * ifreq   ; * .5

a4        butterhp  a2, ksh       ; ,50 ;FILTER WITH S&H CONTROLING THE FCO
a3        oscil     a4, 1/p3, 13  ; a3 IS THE OUTPUT f13 ADSR

a3        =         a3 * igain

kpan      oscil     1, .14, ipantab

aoutl     =         a3 * (1-kpan)
aoutr     =         a3 * kpan

          outs      aoutl, aoutr

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 13 0 2049 7 0 200 1 200 .5 1200 .5 448 0
f 14 0 2048 7 0 1024 1 1024 0

;   Sta Dur Gain Fqc Krt PanTab
i 8 0   2   .8   4   40  14
</CsScore>
</CsoundSynthesizer>
