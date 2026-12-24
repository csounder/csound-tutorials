<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-waveset-scale.csd: Waveset Time Stretch
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    FilePlay2, aa, Skoo    ; Credit to Joachim Heintz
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

          instr     1                      ; WAVESET
ktrig     metro     10
          if (ktrig == 1) then
kreset    init      0                      ; Reset
krep      init      1                      ; Repeats, 1 to 1000
kgain     init      0.556                  ; Gain, 0 to 2
kinput    init      0                      ; Input

Sfile_new strcpy    ""                     ; INIT TO EMPTY STRING
Sfile     =         "808loopMono.wav"      ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old
          endif

kSwitch   changed   kfile, kinput, kreset  ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)

          if kSwitch == 1 then             ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    REINIT                 ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif

REINIT:
          if kinput=0 then                 ; CHECK STATUS OF kinput (GUI BUTTON)
asig, aR  FilePlay2 Sfile, 1, 0, 1         ; READ IN SOUND FILE FROM DISK
          else
asig      diskin2   "fox.wav", 1, 0, 1     ; the live input
aR        =         asig
          endif                            ; END OF if... BRANCHING

; OUTPUT OPCODE INPUT | REPEATS | INPUT_DURATION (OPTIONAL)
ares      waveset   asig, krep, 5*60*sr    ; PASS THE AUDIO SIGNAL THROUGH waveset OPCODE. Input duration is defined in samples.
; in this example the expression given equats to a 5 minute buffer
          outs      ares * kgain, ares * kgain ; SEND waveset OUTPUT TO THE SPEAKERS
          endin
</CsInstruments>
<CsScore>
i 1 0 12
</CsScore>
</CsoundSynthesizer>
