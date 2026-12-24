<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-pinkston.csd: String by Pinkston
; Russell Pinkston. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; pinkston.orc
          instr     1
icps      =         cpspch(p5)
asig      init      0                   ; INITIALIZE DELAY LINE
kcount    init      1/icps*kr           ; INITIALIZE LOOP COUNTER
adel      delayr    1/icps              ; DELAY OF 1/cps SECONDS
asig      tone      adel, sr/2          ; LOW-PASS FILTER THE OUTPUT
          if (kcount < 0) kgoto resume  ; SKIP AFTER DELAY LINE IS FILLED
kloop:                                  ; FILL DELAY WITH WHITE NOISE
asig      rand      p4, -1
kcount    =         kcount - 1
resume:
          delayw    asig                ; DELAY WRITE IN
          if (kcount >= 0) kgoto kloop
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
; pinkston.sco
i 1 0 2 .61 6.00
i 1 2 2 .61 7.00
i 1 4 2 .61 8.00
i 1 6 2 .61 9.00
e
</CsScore>
</CsoundSynthesizer>
