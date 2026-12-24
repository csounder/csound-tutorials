<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-doppler.csd: Doppler Effect with an LFO
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

; AMPLITUDE SCALING CURVE
giampcurve ftgen     0, 0, 131072, 5, 0.01, 131072*0.5, 1, 131072*0.5, 0.01

          instr     1
gkinput   init      4                                ; input
gkRoomSize init      40                              ; RoomSize, 0.1 to 100
gkspeed   init      0.08                             ; speed, 0 to 10
gkdepth   init      0.5                              ; depth, 0 to 0.5
gkfiltercutoff init      6                           ; filtercutoff, 1 to 20

gkampscale init      0.98                            ; ampscale, 0 to 1
gkPanDep  init      0.4                              ; PanDep, 0 to 0.5
kmix      init      1                                ; mix, 0 to 1
gkOutAmp  init      0.5                              ; OutAmp, 0 to 1
gkmicrophone init      0.5                           ; microphone, 0 to 1
gkshape   init      1                                ; shape

; INPUT
aL        diskin2   "fox.wav", 1, 0, 1               ; the live input
aR        =         aL
          if gkinput=1 then
asig      =         aL
          elseif gkinput=2 then
asig      =         aR
          elseif gkinput=3 then
asig      =         (aL+aR)*0.677
          else
; INPUT TONE=============================================(for testing)
asig      vco2      0.5, 300                         ; GENERATE TONE
asig      tone      asig, 1200                       ; LOW PASS FILTER TO SOFTEN THE TONE
          endif

; LFO(modulates source position)
ktrig     changed   gkshape                          ; IF I-RATE VARIABLE SLIDER IS CHANGED GENERATE A '1'
          if ktrig=1 then                            ; IF TRIGGER IS '1'...
          reinit    RESTART_LFO                      ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif                                      ; END OF THIS CONDITIONAL BRANCH
RESTART_LFO:                                         ; LABEL CALLED 'UPDATE'
          if i(gkshape)=3 then                       ; IF 'RANDOM' SHAPE IS SELECTED...
gksource  rspline   0.5-gkdepth, 0.5+gkdepth, gkspeed, gkspeed*2
          elseif i(gkshape)=4 then                   ; IF 'MANUAL' SHAPE IS SELECTED...
gksource  =         0.5                              ; source, 0 to 1
          else
gksource  lfo       gkdepth, gkspeed, i(gkshape)-1   ; LFO
gksource  =         gksource + 0.5                   ; OFFSET INTO THE POSITIVE DOMAIN
          endif
          rireturn
          chnset    gksource, "source"

kporttime linseg    0, 0.001, 0.1                    ; RAMPING UP PORTAMENTO TIME VARIABLE

; DOPPLER
ispeedofsound init      340.29                       ; SPEED OF SOUND DEFINED
          if gkshape==4 then
ksource   portk     gksource, kporttime              ; SMOOTH SOURCE POSITION MOVEMENT
          else
ksource   =         gksource
          endif
kmicrophone portk     gkmicrophone, kporttime        ; SMOOTH MICROPHOPNE POSITION MOVEMENT
ktrig     changed   gkfiltercutoff                   ; IF I-RATE VARIABLE SLIDER IS CHANGED GENERATE A '1'
          if ktrig=1 then                            ; IF TRIGGER IS '1'...
          reinit    UPDATE                           ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif                                      ; END OF THIS CONDITIONAL BRANCH
UPDATE:                                              ; LABEL CALLED 'UPDATE'
kdisp     limit     ksource-(kmicrophone-0.5), 0, 1  ; CALCULATE DISPLACEMENT (DISTANCE) BETWEEN SOURCE AND MICROPHONE AND LIMIT VALUE TO LIE BETWEEN ZERO AND 1
kamp      table     kdisp, giampcurve, 1             ; READ AMPLITUDE SCALING VALUE FROM TABLE
kamp      ntrpol    1, kamp, gkampscale              ; CALCULATE AMOUNT OF AMPLITUDE SCALING DESIRED BY THE USER FROM THE ON SCREEN SLIDER
aout      doppler   asig*kamp, ksource*gkRoomSize, kmicrophone*gkRoomSize, ispeedofsound, i(gkfiltercutoff) ; APPLY DOPPLER EFFECT
          rireturn                                   ; RETURN FROM REINITIALISATION PASS
kpan      =         (gksource<gkmicrophone?0.5+gkPanDep : 0.5-gkPanDep) ; CALCULATE PAN VALUE ACCORDING TO SOURCE AND MIC POSITION
kpan      portk     kpan, kporttime                  ; APPLY PORTAMENTO SMOOTHING TO PAN POSITION VALUE
aL        ntrpol    asig, aout*sqrt(kpan)*gkOutAmp, kmix ; DRY/WET MIX LEFT CHANNEL
aR        ntrpol    asig, aout*sqrt(1-kpan)*gkOutAmp, kmix ; DRY/WET MIX RIGHT CHANNEL
          outs      aL*3.9, aR*3.9                   ; SEND AUDIO TO OUTPUTS AND APPLY PANNING
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; DUMMY SCORE EVENT - PERMITS REAL-TIME PERFORMANCE FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
