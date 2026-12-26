<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-two-reverbs.csd: Freeverb or Reverbsc
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

          instr     1
kscType   init      1                  ; Reverbsc
kfreeType init      0                  ; Freeverb
ktype     =         (kscType==1?0 : 1)
kfblvl    init      0.8                ; Size, 0 to 1
kfco      =         0.6                ; Damping, 0 to 1
kpitchm   init      1                  ; Pitch modulation, 0 to 20
kmix      init      1                  ; Mix, 0 to 1
kamp      init      1                  ; Level, 0 to 1

          if changed(ktype)==1||timeinstk()==1 then
Smsg      sprintfk  "visible(%d)", 1-ktype
          chnset    Smsg, "pitchmID"
          endif

ainL      diskin2   "fox.wav", 1, 0, 1 ; the live input
ainR      =         ainL
          denorm    ainL, ainR         ; DENORMALIZE BOTH CHANNELS OF AUDIO SIGNAL
          if ktype==0 then
kfco      expcurve  kfco, 4            ; CREATE A MAPPING CURVE TO GIVE A NON LINEAR RESPONSE
kfco      scale     kfco, 20000, 20    ; RESCALE 0 - 1 TO 20 TO 20000
kSwitch   changed   kpitchm            ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then            ; IF kSwitch=1 THEN
          reinit    UPDATE             ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                        ; END OF CONDITIONAL BRANCHING
UPDATE:                                ; A LABEL
arvbL, arvbR reverbsc  ainL, ainR, kfblvl, kfco, sr, i(kpitchm)
          rireturn                     ; RETURN TO PERFORMANCE TIME PASSES
          else
arvbL, arvbR freeverb  ainL, ainR, kfblvl, 1-kfco
          endif
amixL     ntrpol    ainL, arvbL, kmix  ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
amixR     ntrpol    ainR, arvbR, kmix  ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
          outs      amixL * kamp, amixR * kamp
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
