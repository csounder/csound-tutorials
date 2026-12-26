<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pareq.csd: Parametric Equalizer
; Iain McCurdy. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp20000 ftgen     0, 0, 129, -25, 0, 20.0, 128, 20000.0  ; TABLES FOR EXP SLIDER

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

kc        init      0.854                                   ; Cutoff frequency, 0 to 1
gkc       tablei    kc, giExp20000, 1

gkv       init      3.04                                    ; Parametric_Gain
gkq       init      14.8295                                 ; Q, 0.707 to 20
gkamp     init      0.224                                   ; Output amplitude, 0 to 4

gkskip    init      0                                       ; Initialisation
gkmode    init      2                                       ; Mode

gSfile    =         "Seashore.wav"                          ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   gSfile
gkfile    strcmpk   Sfile_new, Sfile_old
          endif
          endin

          instr     2
kporttime linseg    0, 0.001, 0.005, 1, 0.005               ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kc        portk     gkc, kporttime                          ; SMOOTH MOVEMENT OF SLIDER VARIABLE

kNew_file changed   gkfile                                  ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kNew_file=1 then                               ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    NEW_FILE                                ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
NEW_FILE:
; OUTPUTS  OPCODE FILE  | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asigL, asigR FilePlay2 gSfile, 1, 0, 1                      ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE
          rireturn                                          ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES

kSwitch   changed   gkmode, gkskip                          ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                 ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                   ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
aresL     pareq     asigL, kc, gkv, gkq, i(gkmode), i(gkskip) ; FILTER EACH CHANNEL SEPARATELY
aresR     pareq     asigR, kc, gkv, gkq, i(gkmode), i(gkskip) ; FILTER EACH CHANNEL SEPARATELY
          rireturn                                          ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      aresL*gkamp, aresR*gkamp                ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 30  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
