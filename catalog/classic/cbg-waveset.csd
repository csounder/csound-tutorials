<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-waveset.csd: Waveset: Repeating Single Cycles
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

; Author: Iain McCurdy (2012)

          instr     1
krep      init      1                                           ; Repeats, 1 to 100
kmult     init      1                                           ; Mult, 1 to 100
klevel    init      0.7                                         ; Level, 0 to 1
kreset    init      0                                           ; Reset
kthresh   init      1                                           ; Threshold, 0 to 1
krate     init      0                                           ; Rate, 0 to 5
ktrigger  trigger   kreset, 0.5, 0                              ;
kmetro    metro     krate, 0.99
kfreeze   init      0                                           ; Freeze
; asigL, asigR    diskin2    "Songpan.wav",1,0,1            ;USE SOUND FILE FOR TESTING
asigL     diskin2   "fox.wav", 1, 0, 1                          ; the live input
asigR     =         asigL
krms      rms       (asigL+asigR)*0.5
kDynTrig  trigger   krms, kthresh, 0

          if (ktrigger+kmetro+kDynTrig)>0 then
          reinit    UPDATE
          endif
UPDATE:
aL        waveset   asigL, (krep*kmult)+(kfreeze*1000000000), 5*60*sr ; PASS THE AUDIO SIGNAL THROUGH waveset OPCODE. Input duration is defined in samples - in this example the expression given equats to a 5 minute buffer
aR        waveset   asigR, (krep*kmult)+(kfreeze*1000000000), 5*60*sr ; PASS THE AUDIO SIGNAL THROUGH waveset OPCODE. Input duration is defined in samples - in this example the expression given equats to a 5 minute buffer
          rireturn
          outs      aL*klevel, aR*klevel                        ; WAVESET OUTPUT ARE SENT TO THE SPEAKERS
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
