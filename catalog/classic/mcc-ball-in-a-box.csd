<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-ball-in-a-box.csd: Ball in a Box
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2015)

          instr     1                ; read widgets
gkrx      init      5                ; Rx, 0.1 to 20
gkry      init      6                ; Ry, 0.1 to 20
gkrz      init      4                ; Rz, 0.1 to 20
gksrcx    init      0.131            ; Source: X, 0 to 1
gksrcy    init      0.243            ; Source: Y, 0 to 1
gksrcz    init      0.717            ; Source: Z, 0 to 1
gkdiff    init      1                ; Diffusion, 0.01 to 1
gkdecay   init      0.3              ; Decay, 0.01 to 1
gkrdistance init      0.3            ; Distance, 0.001 to 9
gkhydecay init      0.1              ; High frequency decay, 0.001 to 1
gkdirect  init      0.5              ; Direct, 0 to 1
gkearly_diff init      0.8           ; Early diffusion, 0 to 1
gkrcvx    init      7.331            ; Receiver: X, -10 to 10
gkrcvy    init      -3.973           ; Receiver: Y, -10 to 10
gkrcvz    init      6.791            ; Receiver: Z, -10 to 10
gkmix     init      0.5              ; Mix, 0 to 1
gklevel   init      0.5              ; Level, 0 to 1
          endin

          instr     2                ; REVERB
aL        diskin2   "fox.wav", 1, 0, 1 ; the live input
aR        =         aL
kSwitch   changed   gkrx, gkry, gkrz, gksrcx, gksrcy, gksrcz, gkdiff, gkdecay, gkrdistance, gkhydecay, gkdirect, \
                      gkearly_diff, gkrcvx, gkrcvy, \
                      gkrcvz ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then          ; IF kSwitch=1 THEN
          reinit    UPDATE           ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                      ; END OF CONDITIONAL BRANCHING
UPDATE:                              ; A LABEL
irx       init      i(gkrx)          ; CREATE I-RATE VARIABLES FROM K-RATE VARIABLES
iry       init      i(gkry)          ; CREATE I-RATE VARIABLES FROM K-RATE VARIABLES
irz       init      i(gkrz)          ; CREATE I-RATE VARIABLES FROM K-RATE VARIABLES
ksrcx     init      i(gksrcx) * irx  ; THE ACTUAL LOCATION OF THE SOURCE SOUND IS DEFINED RELATIVE TO THE SIZE OF THE ROOM
ksrcy     init      i(gksrcy) * iry  ; THE ACTUAL LOCATION OF THE SOURCE SOUND IS DEFINED RELATIVE TO THE SIZE OF THE ROOM
ksrcz     init      i(gksrcz) * irz  ; THE ACTUAL LOCATION OF THE SOURCE SOUND IS DEFINED RELATIVE TO THE SIZE OF THE ROOM
idiff     init      i(gkdiff)        ; CREATE I-RATE VARIABLES FROM K-RATE VARIABLES
giBaboVals ftgen     1, 0, 8, -2, i(gkdecay), i(gkhydecay), i(gkrcvx), i(gkrcvy), i(gkrcvz), i(gkrdistance), i(gkdirect), i(gkearly_diff)
aRvbL, aRvbR babo      aL + aR, ksrcx, ksrcy, ksrcz, irx, iry, irz, idiff, giBaboVals ; BABO REVERBERATOR
          rireturn                   ; RETURN TO PERFORMANCE TIME PASSES
          outs      (((aRvbL*gkmix)+(aL*(1-gkmix)))*gklevel)*3.4, (((aRvbR*gkmix)+(aR*(1-gkmix)))*gklevel)*3.4
          endin
</CsInstruments>
<CsScore>
i 1 0   36
i 2 0.1 36  ; REVERB INSTRUMENT PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
