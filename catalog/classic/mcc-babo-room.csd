<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-babo-room.csd: babo: The Shape of the Room
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    FilePlay2, aa, Skoo  ; Credit to Joachim Heintz
; gives stereo output regardless your soundfile is mono or stereo
Sfil, kspeed, iskip, iloop xin
ichn      filenchnls Sfil
          if ichn == 1 then
aL        diskin2   Sfil, kspeed, iskip, iloop
aR        =         aL
          else
aL, aR    diskin2   Sfil, kspeed, iskip, iloop
          endif
          xout      aL, aR
          endop

          instr     10                   ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkingain  init      0.092                ; LiveGain, 0 to 1
gkmix     init      0.5                  ; Dry/wet mix, 0 to 1
gkrx      init      5                    ; Room size: X, 0.1 to 20
gkry      init      6                    ; Room size: Y, 0.1 to 20
gkrz      init      4                    ; Room size: Z, 0.1 to 20
gksrcx    init      0.5                  ; Source location: X, 0 to 1
gksrcy    init      0.5                  ; Source location: Y, 0 to 1
gksrcz    init      0.5                  ; Source location: Z, 0 to 1
gkdiff    init      1                    ; High frequency diffusion, 0 to 1

gkinput   init      0                    ; Input
          endif
          endin

          instr     1                    ; PLAYS FILE AND OUTPUTS GLOBAL VARIABLES

          if gkinput==0 then             ; IF FILE INPUT IS SELECTED...
Sfile     =         "808loop.wav"        ; _Browse1
gasigL, gasigR FilePlay2 Sfile, 1, 0, 1  ; GENERATE 2 AUDIO SIGNALS FROM A SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                           ; OTHERWISE
asigL     diskin2   "fox.wav", 1, 0, 1   ; the live input
asigR     =         asigL
gasigL    =         asigL * gkingain     ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * gkingain     ; SCALE USING 'Input Gain' SLIDER
          endif                          ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                    ; REVERB - ALWAYS ON
kSwitch   changed   gkrx, gkry, gkrz, gksrcx, gksrcy, gksrcz, gkdiff ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then              ; IF kSwitch=1 THEN
          reinit    UPDATE               ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                          ; END OF CONDITIONAL BRANCHING
UPDATE:                                  ; A LABEL
irx       init      i(gkrx)              ; CREATE I-RATE VARIABLES FROM K-RATE VARIABLES
iry       init      i(gkry)              ; CREATE I-RATE VARIABLES FROM K-RATE VARIABLES
irz       init      i(gkrz)              ; CREATE I-RATE VARIABLES FROM K-RATE VARIABLES
ksrcx     init      i(gksrcx) * irx      ; THE ACTUAL LOCATION OF THE SOURCE SOUND IS DEFINED RELATIVE TO THE SIZE OF THE ROOM
ksrcy     init      i(gksrcy) * iry      ; THE ACTUAL LOCATION OF THE SOURCE SOUND IS DEFINED RELATIVE TO THE SIZE OF THE ROOM
ksrcz     init      i(gksrcz) * irz      ; THE ACTUAL LOCATION OF THE SOURCE SOUND IS DEFINED RELATIVE TO THE SIZE OF THE ROOM
idiff     init      i(gkdiff)            ; CREATE I-RATE VARIABLES FROM K-RATE VARIABLES

aRvbL, aRvbR babo      (gasigL + gasigR) * .3, ksrcx, ksrcy, ksrcz, irx, iry, irz, idiff
          rireturn                       ; RETURN TO PERFORMANCE TIME PASSES
          outs      (aRvbL * gkmix) + (gasigL * (1 - gkmix)), (aRvbR * gkmix) + (gasigR * (1 - gkmix)) ; CREATE THE WET DRY MIX AT THE OUTPUTS
          clear     gasigL, gasigR       ; CLEAR GLOBAL AUDIO VARIABLES
          endin

          instr     11                   ; INIT

          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 36  ; GUI
i 2  0.5 36  ; REVERB INSTRUMENT PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
i 11 0.0 0.1  ; INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
