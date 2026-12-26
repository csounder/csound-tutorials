<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-statevar-four.csd: Four Filters at Once
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp19000 ftgen     0, 0, 129, -25, 0, 20.0, 128, 19000.0  ; TABLE FOR EXP SLIDER

          opcode    FilePlay2, aa, Skoo                     ; Credit to Joachim Heintz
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

          instr     1                                       ; GUI
ktrig     metro     10
          if (ktrig == 1) then

Sfile_new strcpy    ""                                      ; INIT TO EMPTY STRING

kcf       init      0.464                                   ; Filter cutoff, 0 to 1
gkcf      tablei    kcf, giExp19000, 1

gkq       init      7080.65                                 ; Resonance
gkhpamp   init      0                                       ; High pass amplitude
gklpamp   init      1                                       ; Low pass amplitude, 0 to 1
gkbpamp   init      0                                       ; Band pass amplitude
gkbramp   init      0                                       ; Band reject amplitude, 0 to 1

gkosamps  init      3                                       ; Oversampling, 1 to 50
gkstor    init      0                                       ; Initialisation

gSfile    =         "Seashore.wav"                          ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   gSfile
gkfile    strcmpk   Sfile_new, Sfile_old
          endif
          endin

          instr     2
kporttime linseg    0, 0.001, 0.005, 1, 0.005               ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kcf       portk     gkcf, kporttime                         ; SMOOTH MOVEMENT OF SLIDER VARIABLE

kNew_file changed   gkfile                                  ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kNew_file=1 then                               ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    NEW_FILE                                ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
NEW_FILE:
; OUTPUTS  OPCODE FILE  | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asigL, asigR FilePlay2 gSfile, 1, 0, 1                      ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE
          rireturn                                          ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES

kSwitch   changed   gkstor, gkosamps                        ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                 ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                   ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
ahpL, alpL, abpL, abrL statevar  asigL, kcf, gkq, i(gkosamps), i(gkstor) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
ahpR, alpR, abpR, abrR statevar  asigR, kcf, gkq, i(gkosamps), i(gkstor) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
          rireturn                                          ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES

; SUM THE FOUR OUTPUTS OF STATEVAR BUT APPLY SLIDER AMPLITUDE CONTROLS AT THE SAME TIME
amixL     sum       ahpL * gkhpamp, alpL * gklpamp, abpL * gkbpamp, abrL * gkbramp
amixR     sum       ahpR * gkhpamp, alpR * gklpamp, abpR * gkbpamp, abrR * gkbramp
          outs      amixL*.11, amixR*.11                    ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 36  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
