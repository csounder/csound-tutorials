<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-grid-quantise.csd: Quantise to a Grid
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Quantise, k, kkk
kVal, kQVal, kQOffset xin
          if kQVal!=0 then
kVal      =         (round((kVal - kQOffset)/kQVal) * kQVal) + kQOffset
          endif
          xout      kVal
          endop

          instr     1
kInVal    line      8, p3, 10                ; a function 0 to 1 across the duration of the note
kQVal     =         p4                       ; quantise value
kQOffset  =         p5                       ; quantise offset
kOutVal   Quantise  kInVal, kQVal, kQOffset  ; apply UDO
aSig      poscil    0.1*0dbfs, cpsoct(kOutVal)
          outs      aSig*8.5, aSig*8.5
          endin
</CsInstruments>
<CsScore>
; p4 = quantise value (grid pitch)
; p5 = quantise offset
;          p4     p5
i 1 0  10 0.083333 0
i 1 12 10 0.25     0
e
</CsScore>
</CsoundSynthesizer>
