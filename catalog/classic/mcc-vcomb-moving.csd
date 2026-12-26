<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-vcomb-moving.csd: vcomb: A Comb That Moves
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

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
gkingain  init      0.228                                ; Live gain, 0 to 1
klpt      init      0.628                                ; Loop time, 0 to 1
gklpt     tablei    klpt, giExp1, 1

krvt      init      0.714                                ; Reverb time, 0 to 1
gkrvt     tablei    krvt, giExp2, 1

gkamp     init      0.628                                ; Amplitude, 0 to 1
gkinput   init      0                                    ; Input
          endif
          endin

          instr     1                                    ; PLAYS FILE AND OUTPUTS GLOBAL VARIABLES
          if gkinput==0 then                             ; IF FILE INPUT IS SELECTED...
Sfile     =         "808loop.wav"                        ; _Browse1
gasigL, gasigR FilePlay2 Sfile, 1, 0, 1                  ; GENERATE 2 AUDIO SIGNALS FROM A SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                                           ; OTHERWISE
asigL     diskin2   "fox.wav", 1, 0, 1                   ; the live input
asigR     =         asigL
gasigL    =         asigL * gkingain                     ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * gkingain                     ; SCALE USING 'Input Gain' SLIDER
          endif                                          ; END OF CONDITIONAL BRANCHING
          endin

          instr     2
; OUTPUT OPCODE | INPUT | REVERB_TIME | LOOP_TIME_(DELAY_TIME) | MAXIMUM_LOOP_TIME
aresL     vcomb     gasigL, gkrvt, gklpt, .1
aresR     vcomb     gasigR, gkrvt, gklpt, .1
          outs      aresL * gkamp, aresR * gkamp         ; SEND vcomb OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE GUI SLIDER VARIABLE gkamp
          clear     gasigL, gasigR                       ; CLEAR GLOBAL AUDIO VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 36  ; GUI
i 2  0.0 36  ; REVERB INSTRUMENT PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
i 1  0   12
</CsScore>
</CsoundSynthesizer>
