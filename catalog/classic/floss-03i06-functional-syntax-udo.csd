<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-03i06-functional-syntax-udo.csd: Four Modes in a Function
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    FourModes, a, akk[]
; kFQ[] contains four frequency-quality pairs
aIn, kBasFreq, kFQ[] xin
aOut1     mode      aIn, kBasFreq*kFQ[0], kFQ[1]
aOut2     mode      aIn, kBasFreq*kFQ[2], kFQ[3]
aOut3     mode      aIn, kBasFreq*kFQ[4], kFQ[5]
aOut4     mode      aIn, kBasFreq*kFQ[6], kFQ[7]
          xout      (aOut1+aOut2+aOut3+aOut4) / 4
          endop

          instr     1
kArr[]    fillarray 1, 2000, 2.8, 2000, 5.2, 2000, 8.2, 2000
aImp      mpulse    .3, 1
          outall    (FourModes(aImp, 200, kArr))*3.4
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
