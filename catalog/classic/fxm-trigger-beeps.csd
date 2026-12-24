<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-trigger-beeps.csd: Every Loud Word Starts a Beep
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999                ; the end
          event_i   "e", 0, 36
          endin

          instr     Analyze_and_trigger
; get input channel 1
aMic      diskin2   "fox.wav", 1, 0, 1  ; the live input
; get rms
kRms      rms       aMic
iThreshold init      -54.9
gkTrig    metro     10
kPeak     max_k     aMic, gkTrig, 1
kThresh   =         ampdb(iThreshold)   ; set this value based on input
; look for thresh crossing and trigger beep
kPause    init      0                   ; sec
kPreviousRms init      0
          if kRms > kThresh && kPreviousRms <= kThresh && kPause <= 0 then
          event     "i", "Beep", 0, .1
kPause    =         0.1                 ; reset pause
          endif
kPause    -=        ksmps/sr            ; count backwards
          endin

          schedule  "Analyze_and_trigger", 0, 999

          instr     Beep
aBeep     poscil    0.2, random:i(400, 800)
aEnv      linen     aBeep, 0, p3, p3
aL, aR    pan2      aEnv, random:i(0, 1)
          outs      aL*4.3, aR*4.3
          endin
</CsInstruments>
<CsScore>
i 1999 0 36  ; stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
