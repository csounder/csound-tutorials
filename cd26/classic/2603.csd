<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2603.csd: Karplus-Strong, Built by Hand
; Eduardo Reck Miranda. From The Csound Book, CD-ROM chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; A KARPLUS-STRONG STRING BY RUSSELL PINKSTON
icps      =         cpspch(p5)
asig      init      0
kcount    init      1/icps*kr         ; INITIALIZE LOOP COUNTER
adel      delayr    1/icps            ; DELAY OF 1/ICPS SECONDS
asig      tone      adel,sr/2         ; LOW-PASS FILTER THE OUTPUT
          if        kcount < 0 kgoto fill ; SKIP AFTER DELAY LINE IS FILLED
kloop:                                ; FILL DELAY WITH WHITE NOISE
asig      rand      p4,-1
kcount    =         kcount - 1
fill:
          delayw    asig              ; DELAY WRITE IN
          if        kcount >= 0 kgoto kloop
          outall    asig
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur  amp   pch
i 1    0     2    0.61  6.00
i 1    2     2    0.61  7.00
i 1    4     2    0.61  8.00
i 1    6     2    0.61  9.00
</CsScore>
</CsoundSynthesizer>
