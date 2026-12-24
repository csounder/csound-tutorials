<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-mid-side.csd: Middle and Side
; Stefano Cucchi. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; By Stefano Cucchi 2021

          instr     2                   ; MID_SIDE encoding from a STEREO file
aLEFT     diskin2   "fox.wav", 1, 0, 1  ; the live input
aRIGHT    diskin2   "fox.wav", 1, 0, 1  ; the live input
aMID      =         aLEFT + aRIGHT      ; The MID is the MONO part of the signal
aSIDE     =         aLEFT - aRIGHT      ; The SIDE is the difference between LEFT and RIGHT
          outs      aMID*.18, aSIDE*.18
          endin
</CsInstruments>
<CsScore>
i 2 0 7
</CsScore>
</CsoundSynthesizer>
