<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-stretch-compared.csd: Three Time Stretchers Compared
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; we load a sound file into a buffer
giFox     ftgen     0, 0, 0, 1, "fox.wav", 0, 0, 1

          instr     ts_pvstanal

; we use the opcode pvstanal to read the sound in the buffer
kTimescale =         0.1   ; ten times slower
kOnsetDetect =         0   ; try 1 instead
iFFTsize  =         2048
iHopRatio =         4      ; try 8 instead
iHopsize  =         iFFTsize/iHopRatio
iDbThresh =         1
fSound    pvstanal  kTimescale, 1, 1, giFox, kOnsetDetect, 1, 0, iFFTsize, iHopsize, iDbThresh

; then we go simply back to time domain
aOut      pvsynth   fSound

; output
          outs      aOut, aOut

          endin

          instr     ts_mincer

; i have to create a time pointer for 10 times slower
aTimePointer line      0, 10, 1

; the mincer opcode
kLock     =         0      ; try 1
iFFTsize  =         2048   ; try 1024 and 512
iDecimator =         4     ; try 8
aOut      mincer    aTimePointer, 1, 1, giFox, kLock, iFFTsize, iDecimator

; output
          outs      aOut, aOut

          endin

          instr     ts_paulstretch

iWinSizeSec =         0.2  ; try 0.1 instead
aOut      paulstretch 10, iWinSizeSec, giFox
          outs      aOut, aOut

          endin
</CsInstruments>
<CsScore>
i "ts_pvstanal"    0  14
i "ts_mincer"      15 14
i "ts_paulstretch" 30 14
</CsScore>
</CsoundSynthesizer>
