<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-reinit-comb.csd: Change What Cannot Change
; Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     100

kRevTime  init      .1                  ; Reverb time, 0 to 10
kLoopTime init      .5                  ; Loop time, 0 to 0.5
kLoopUpdated changed   kLoopTime

; grab our input signal
aIn       diskin2   "fox.wav", 1, 0, 1  ; the live input

; specify were re-init will start from
beginReInit:
iLoop     =         i(kLoopTime)
aComb     comb      aIn, kRevTime, iLoop+0.001
          outs      aComb*.85, aComb*.85

          if(kLoopUpdated==1) then
          reinit    beginReInit
          endif
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
i 100 0 36
</CsScore>
</CsoundSynthesizer>
