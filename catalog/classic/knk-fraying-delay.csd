<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-fraying-delay.csd: Delay That Frays
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; delayfray
; ; adapted from Philipp Nuemann's recursive delayArray UDO (June 10, 2023).
          opcode    delayfray, a, akkOpp
          setksmps  1
aDelIn, kDelTime, kFdbk, kfilt, iInstances, iDelBuf xin
kNextDel  =         kDelTime+(kDelTime/iInstances/1.5)
aDelDump  delayr    iDelBuf
aDelTap   deltap    kDelTime
          delayw    aDelIn + (aDelTap * kFdbk)

aDelOut   limit     aDelTap, -1, 1

          if iInstances > 1 then
aDelfilt  clfilt    aDelOut, 263, 1, 6, 1, 4
aDelcopy  ntrpol    aDelOut, aDelfilt, kfilt
aDelOut   +=        delayfray(aDelcopy, kNextDel, kFdbk, kfilt, iInstances-1, iDelBuf)
          endif
aDelOut   limit     aDelOut, -1, 1
          xout      aDelOut
          endop

          instr     1
ktime     init      0.37  ; Delay (s), 0.05 to 1
kfdbk     init      0.4   ; Feedback, 0 to 0.8
kfilt     init      0.5   ; Filter, 0 to 1
ain       diskin2   "fox.wav", 1, 0, 1
awet      delayfray ain, ktime, kfdbk, kfilt, 4, 4
asig      =         ain*.6 + awet*.6
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
