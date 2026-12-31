<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-hilbert-shift.csd: Frequency Shift Up and Down
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     1, 0, 131072, 10, 1
giExp10000 ftgen     0, 0, 129, -25, 0, 1.0, 128, 10000.0 ; TABLE FOR EXP SLIDER

          opcode    FilePlay2, aa, Skoo       ; Credit to Joachim Heintz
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

          instr     1                         ; GUI
          setksmps  1

Sfile_new strcpy    ""                        ; INIT TO EMPTY STRING

ktrig     metro     10
          if (ktrig == 1) then
gkfshift  init      400                       ; Frequency shift, -2000 to 2000
gkfshiftmlt init      0.368                   ; Frequency shift multiplier, -1 to 1
gkingain  init      0                         ; Source: Input gain, 0 to 1
kVCOfrq   init      0.604                     ; Source: Saw frequency, 0 to 1
gkVCOfrq  tablei    kVCOfrq, giExp10000, 1

gkUpShiftGain init      0.664                 ; Up shift gain, 0 to 1
gkDownShiftGain init      0.586               ; Down Shift_Gain
gkFB_Gain init      0.63                      ; Mixer: Feedback gain, 0 to 1
gkdwmix   init      1                         ; Mixer: Dry wet mix, 0 to 1
gkoutgain init      0.582                     ; Mixer: Output gain, 0 to 1

kfshift   =         gkfshift * gkfshiftmlt    ; FREQUENCY VALUE IS DERIVED FROM PRODUCT OF 'Frequency Shift' AND 'Frequency Shift Multiplier' SLIDER
ktrig1    changed   kfshift
          if ktrig1 ==1 then

          endif

gksoundfile init      1                       ; Source: Input, 0 to 2: Live Input | File Input | Saw Gen

gSfile    =         "808loopMono.wav"         ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   gSfile
gkfile    strcmpk   Sfile_new, Sfile_old
          endif
          endin

          instr     2                         ; HILBERT FILTERING INSTRUMENT
          setksmps  1
amix      init      0                         ; INITIALISE amix SIGNAL (NEEDED FOR FEEDBACK SIGNAL ON INITIAL PASS)

kfshift   =         gkfshift * gkfshiftmlt    ; FREQUENCY VALUE IS DERIVED FROM PRODUCT OF 'Frequency Shift' AND 'Frequency Shift Multiplier' SLIDER

kporttime linseg    0, 0.001, 0.05, 1, 0.05   ; PORTAMENTO FUNCTION RISES FROM ZERO
kVCOfrq   portk     gkVCOfrq, kporttime       ; PORTAMENTO APPLIED TO VARIABLE
kfshift   portk     kfshift, kporttime        ; PORTAMENTO APPLIED TO VARIABLE

; SOURCE SOUND IS SELECTED
          if gksoundfile==0 then              ; IF BUTTON-BANK VALUE IS 0...
ain       diskin2   "fox.wav", 1, 0, 1        ; the live input
ain       =         ain * gkingain            ; LIVE INPUT MULTIPLIED BY INPUT GAIN SLIDER VALUE
          elseif gksoundfile==1 then          ; IF BUTTON-BANK VALUE IS 1...
kNew_file changed   gkfile                    ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kNew_file==1 then                ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    NEW_FILE                  ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
NEW_FILE:
; OUTPUTS   OPCODE FILE  | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
ain, asigR FilePlay2 gSfile, 1, 0, 1          ; ain IS SAMPLE FILE
          rireturn                            ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          else
ain       vco       .061, kVCOfrq, 1, 0.5, gisine ; ain IS SAW WAVEFORM SAMPLE
          endif                               ; END OF CONDITIONAL BRANCHING

ain       =         ain + (amix * gkFB_Gain)  ; ADD FEEDBACK SIGNAL TO INPUT (AMOUNT OF FEEDBACK CONTROLLED BY 'Feedback Gain' SLIDER)
areal, aimag hilbert   ain                    ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER

; QUADRATURE OSCILLATORS. I.E. 90 OUT OF PHASE WITH RESPECT TO EACH OTHER
; OUTUTS OPCODE AMPLITUDE | FREQ. | FUNCTION_TABLE | INITIAL_PHASE (OPTIONAL;DEFAULTS TO ZERO)
asin      oscili    1, kfshift, gisine, 0
acos      oscili    1, kfshift, gisine, .25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
aupshift  =         (amod1 - amod2)
; DOWNSHIFTING OUTPUT
adownshift =         (amod1 + amod2)
; CREATE A MIX OF THE UPSHIFTING OUTPUT SIGNAL AND THE DOWNSHIFTING OUTPUT SIGNAL. MIX IS CONTROLLED BY FLTK SLIDERS 'Up-Shift Gain' AND 'Down-Shift Gain'
amix      sum       aupshift * gkUpShiftGain, adownshift * gkDownShiftGain
; CREATE A DRY/WET MIX
amix      ntrpol    ain, amix, gkdwmix        ; DRY/WET MIX IS CREATED
          outs      (amix * gkoutgain)*0.513, (amix * gkoutgain)*0.513 ; SEND AUDIO TO OUTPUT AND SCALE USING THE FLTK SLIDER DERIVED VARIABLE gKoutgain
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 36  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
