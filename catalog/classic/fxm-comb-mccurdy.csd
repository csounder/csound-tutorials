<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-comb-mccurdy.csd: A Comb You Can Sweep
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp1    ftgen     0, 0, 129, -25, 0, 0.0001, 128, 0.1  ; TABLE FOR EXP SLIDER
giExp2    ftgen     0, 0, 129, -25, 0, 0.0001, 128, 10.0 ; TABLE FOR EXP SLIDER

          opcode    FilePlay2, aa, Skoo                  ; Credit to Joachim Heintz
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

          instr     10                                   ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkingain  init      0.04                                 ; Live gain, 0 to 1
klpt      init      0.45                                 ; Loop time, 0 to 1
gklpt     tablei    klpt, giExp1, 1

krvt      init      0.66                                 ; Reverb time, 0 to 1
gkrvt     tablei    krvt, giExp2, 1

gkamp     init      0.7                                  ; Amplitude, 0 to 1
gkinput   init      0                                    ; Input
          endif
          endin

          instr     1                                    ; PLAYS FILE AND OUTPUTS GLOBAL VARIABLES

          if gkinput==0 then                             ; IF FILE INPUT IS SELECTED...
Sfile     =         "Seashore.wav"                       ; _Browse1
gasigL, gasigR FilePlay2 Sfile, 1, 0, 1                  ; GENERATE 2 AUDIO SIGNALS FROM A SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                                           ; OTHERWISE
asigL     diskin2   "fox.wav", 1, 0, 1                   ; the live input
asigR     =         asigL
gasigL    =         asigL * gkingain                     ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * gkingain                     ; SCALE USING 'Input Gain' SLIDER
          endif                                          ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                                    ; REVERB - ALWAYS ON
kSwitch   changed   gklpt                                ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                              ; IF kSwitch=1 THEN
          reinit    UPDATE                               ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                                          ; END OF CONDITIONAL BRANCHING
UPDATE:                                                  ; A LABEL
; OUTPUT OPCODE | INPUT | REVERB_TIME | LOOP_TIME_(DELAY_TIME)
aresL     comb      gasigL, gkrvt, i(gklpt)
aresR     comb      gasigR, gkrvt, i(gklpt)
          rireturn                                       ; RETURN TO PERFORMANCE TIME PASSES
          outs      (aresL * gkamp)*.56, (aresR * gkamp)*.56 ; SEND comb OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE GUI SLIDER VARIABLE gkamp
          clear     gasigL, gasigR                       ; CLEAR GLOBAL AUDIO VARIABLES
          endin

          instr     11                                   ; INIT

          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 30  ; GUI
i 2  0.5 30  ; REVERB INSTRUMENT PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
i 11 0.0 0.1  ; INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
