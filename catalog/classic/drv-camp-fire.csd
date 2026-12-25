<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-camp-fire.csd: Camp Fire
; Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Rory Walsh 2017, based something Eric
; Grehan showed me in class. I basically
; swapped his use of the noise opcode
; for the dust2 opcode, which I think
; gives a better crackle.

          instr     CRACKLE
a1        dust2     1, 10
          outs      (a1*1)*.85, (a1*1)*.85
          endin

          instr     HISS
aNoise1   noise     .8, 0
aFlt      butterhp  aNoise1, 2000
          outs      (aFlt*0.04)*.85, (aFlt*0.04)*.85
          endin

          instr     FLAMES
a1        noise     1, 0
a2        tone      a1, 100+jitter:k(10, 1, 3)
          outs      (a2*.1)*.85, (a2*.1)*.85
          endin
</CsInstruments>
<CsScore>
i "CRACKLE" 0 16
i "HISS"    2 14
i "FLAMES"  4 12
e
</CsScore>
</CsoundSynthesizer>
