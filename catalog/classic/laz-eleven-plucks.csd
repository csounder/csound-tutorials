<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-eleven-plucks.csd: Eleven Plucks, Slower and Lower
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    LinVals, i, iiii
iFirst, iLast, iNumSteps, iThisStep xin
          xout      iFirst-(iFirst-iLast)/iNumSteps*iThisStep
          endop

          instr     1
iCnt, iStart init      0
          until iCnt > 10 do
iOct      =         LinVals(9, 8, 10, iCnt)
          schedule  2, iStart, 1.5, iOct
iCnt      +=        1
iStart    +=        LinVals(1/4, 1, 10, iCnt+0.5)
          od
          endin

          instr     2
          outall    (mode(mpulse(1, p3), cpsoct(p4), random:i(50, 100))*.5*linseg:k(1, p3-.05, 1, .05, 0))*3.4
          endin
</CsInstruments>
<CsScore>
i 1 0 0
i 1 8 0
e 16
</CsScore>
</CsoundSynthesizer>
