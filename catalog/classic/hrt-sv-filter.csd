<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-sv-filter.csd: State Variable Filter
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TABLES FOR EXP SLIDER
giExp500  ftgen     0, 0, 129, -25, 0, 1.0, 128, 500.0
giExp20000 ftgen     0, 0, 129, -25, 0, 20.0, 128, 20000.0

          opcode    FilePlay2, aa, Skoo                         ; Credit to Joachim Heintz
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

          instr     1                                           ; GUI
ktrig     metro     10
          if (ktrig == 1) then

Sfile_new strcpy    ""                                          ; INIT TO EMPTY STRING

kcf       init      0.27                                        ; Filter cutoff, 0 to 1
gkcf      tablei    kcf, giExp20000, 1

kq        init      0.552                                       ; Q, 0 to 1
gkq       tablei    kq, giExp500, 1

gkLowGain init      0.764                                       ; Filter output gains: Low, 0 to 1
gkHighGain init      0.93                                       ; High
gkBandGain init      0.274                                      ; Filter output gains: Band, 0 to 1
gkGlobalGain init      0.27                                     ; Global amplitude rescale, 0 to 1

gkscl     init      0                                           ; Scaling

gSfile    =         "Seashore.wav"                              ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   gSfile
gkfile    strcmpk   Sfile_new, Sfile_old
          endif
          endin

          instr     2
kporttime linseg    0, 0.001, 0.005, 1, 0.005                   ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kcf       portk     gkcf, kporttime                             ; SMOOTH MOVEMENT OF SLIDER VARIABLE

kNew_file changed   gkfile                                      ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kNew_file=1 then                                   ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    NEW_FILE                                    ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
NEW_FILE:
; OUTPUTS  OPCODE FILE  | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asigL, asigR FilePlay2 gSfile, 1, 0, 1                          ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE
          rireturn                                              ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES

kSwitch   changed   gkscl                                       ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                     ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                       ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
alowL, ahighL, abandL svfilter  asigL, kcf, gkq, i(gkscl)       ; FILTER EACH CHANNEL SEPARATELY USING svfilter
alowR, ahighR, abandR svfilter  asigR, kcf, gkq, i(gkscl)       ; FILTER EACH CHANNEL SEPARATELY USING svfilter
          rireturn                                              ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
aOutL     sum       alowL * gkLowGain, ahighL * gkHighGain, abandL * gkBandGain ; CREATE A MIX FOR THE LEFT AND RIGHT OUTPUT SIGNALS
aOutR     sum       alowR * gkLowGain, ahighR * gkHighGain, abandR * gkBandGain ; CREATE A MIX FOR THE LEFT AND RIGHT OUTPUT SIGNALS
          outs      (aOutL * gkGlobalGain)*2.7, (aOutR * gkGlobalGain)*2.7 ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER DERIVED VARIABLE gkGlobalGain
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 36  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
