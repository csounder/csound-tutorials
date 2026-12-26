<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-sc-mccurdy.csd: A Tunnel or a Room
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp1    ftgen     0, 0, 129, -25, 0, 20.0, 128, 20000.0 ; TABLE FOR EXP SLIDER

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
gkingain  init      0.13                 ; Live gain, 0 to 1
gkfblvl   init      0.7                  ; Feedback level, 0 to 1
kfco      init      0.89965              ; Cut frequency, 0 to 1
gkfco     tablei    kfco, giExp1, 1

gkpitchm  init      1                    ; Modulation, 0 to 20
gkmix     init      0.5                  ; Mix, 0 to 1
gkamp     init      0.6                  ; Amplitude, 0 to 1
gkskip    init      0                    ; Initial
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

          instr     2
          denorm    gasigL, gasigR       ; DENORMALIZE BOTH CHANNELS OF AUDIO SIGNAL
kSwitch   changed   gkpitchm, gkskip     ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then              ; IF kSwitch=1 THEN
          reinit    UPDATE               ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                          ; END OF CONDITIONAL BRANCHING

UPDATE:                                  ; A LABEL
arvbL, arvbR reverbsc  gasigL, gasigR, gkfblvl, gkfco, sr, i(gkpitchm), i(gkskip)
          rireturn                       ; RETURN TO PERFORMANCE TIME PASSES
amixL     ntrpol    gasigL, arvbL, gkmix ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
amixR     ntrpol    gasigR, arvbR, gkmix ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
          outs      (amixL * gkamp)*2.3, (amixR * gkamp)*2.3
          clear     gasigL, gasigR       ; CLEAR GLOBAL AUDIO VARIABLES
          endin

          instr     11                   ; INIT

          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 30  ; GUI
i 2  0.0 30  ; REVERB INSTRUMENT PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
i 11 0.0 0.1  ; INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
