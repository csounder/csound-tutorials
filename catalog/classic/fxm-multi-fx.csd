<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-multi-fx.csd: A Whole Rack of Effects
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giOnOffStatus ftgen     0, 0, 32, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; TABLE THAT STORES THE ON/OFF STATUS OF EACH EFFECT 0=OFF 1=ON
gisine    ftgen     0, 0, 4096, 10, 1
giWet     ftgen     0, 0, 1024, -7, 0, 512, 1, 512, 1  ; RESCALING FUNCTION FOR WET LEVEL CONTROL
giDry     ftgen     0, 0, 1024, -7, 1, 512, 1, 512, 0  ; RESCALING FUNCTION FOR DRY LEVEL CONTROL

          opcode    FilePlay2, aa, Skoo                ; Credit to Joachim Heintz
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

          instr     1                                  ; TRIGGERED BY EFFECT ON/OFF SWITCHES - AMENDS ON/OFF STATUS TABLE ACCORDINGLY AND STARTS THE DESIRED EFFECT
iStatus   table     p4, giOnOffStatus                  ; CURRENT STATUS
iStatus   =         abs(iStatus - 1)                   ; NEW STATUS - SWAPS BETWEEN ZERO AND 1
          tablew    iStatus, p4, giOnOffStatus         ; WRITE NEW STATUS
          if iStatus=1 then                            ; IF EFFECT IS NOW ON...
          event_i   "i", p4 + 10, 0, -1                ; TURN ON THE RELELVANT EFFECT. EFFECT NUMBER DERIVED FROM p4 OF BUTTON
          endif                                        ; END OF THIS CONDITIONAL BRANCH
          endin

          instr     2                                  ; INPUT (ALWAYS ON)
gaSigL    diskin2   "fox.wav", 1, 0, 1                 ; the live input
gaSigR    =         gaSigL
          endin

; THE EFFECTS...
          instr     10                                 ; VOLUME
; GUI
; Use VOLUMELED widget controller for effect ON/OFF light
; Use VOLUMEOnOff widget button to Start/Stop effect (event i 1 0 0.01 0)

kUpdate   metro     10
          if (kUpdate == 1) then
k1VOLUME  init      0                                  ; Volume, 0 to 1

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH
gaSigL    =         gaSigL*k1VOLUME                    ; SCALE LEFT CHANNEL AMPLITUDE USING VOLUME CONTROL KNOB
gaSigR    =         gaSigR*k1VOLUME                    ; SCALE RIGHT CHANNEL AMPLITUDE USING VOLUME CONTROL KNOB
          endin

          instr     11                                 ; FILEPLAY
; GUI
; Use FILEPLAYLED widget controller for effect ON/OFF light
; Use FILEPLAYOnOff widget button to Start/Stop effect (event i 1 0 0.01 1)

kUpdate   metro     10
          if (kUpdate == 1) then
k1FILEPLAY init      0.38                              ; File, 0 to 1
k2FILEPLAY init      0.18                              ; Live, 0 to 1

Sfile_new strcpy    ""                                 ; INIT TO EMPTY STRING
gSfile    =         "ClassicalGuitar.wav"              ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   gSfile
kfile     strcmpk   Sfile_new, Sfile_old

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

kNew_file changed   kfile                              ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kNew_file=1 then                          ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    NEW_FILE                           ; BEGIN A REINITIALISATION PASS FROM LABEL 'NEW_FILE'
          endif
NEW_FILE:
; OUTPUTS  OPCODE FILE  | SPEED|INSKIP|LOOPING (0=OFF 1=ON)
aFileL, aFileR FilePlay2 gSfile, 1, 0, 1               ; READ A FILE FROM DISK

gaSigL    sum       aFileL*k1FILEPLAY, gaSigL*k2FILEPLAY ; MIX FILE PLAYER AUDIO WITH LIVE AUDIO ACCORDING TO THE SETTING OF KNOB 1 & 2 (LEFT CHANNEL)
gaSigR    sum       aFileR*k1FILEPLAY, gaSigR*k2FILEPLAY ; MIX FILE PLAYER AUDIO WITH LIVE AUDIO ACCORDING TO THE SETTING OF KNOB 1 & 2 (LEFT CHANNEL)
          endin

          instr     12                                 ; COMPRESSOR
; GUI
; Use COMPRESSORLED widget controller for effect ON/OFF light
; Use COMPRESSOROnOff widget button to Start/Stop effect (event i 1 0 0.01 2)

iExp1     ftgentmp  0, 0, 129, -25, 0, 1.0, 128, 100.0 ; TABLE FOR EXP SLIDER
iExp2     ftgentmp  0, 0, 129, -25, 0, 1.0, 128, 20.0  ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1COMPRESSOR init      0.02                            ; Compressor: Threshold, 0 to 0.05
k2COMPRESSOR =         0.44                            ; Compressor: Ratio, 0 to 1
k2COMPRESSOR tablei    k2COMPRESSOR, iExp1, 1

k3COMPRESSOR init      0.1869                          ; Compressor: Attack, 0.01 to 0.3
k4COMPRESSOR =         0.12                            ; Compressor: Post gain, 0 to 1
k4COMPRESSOR tablei    k4COMPRESSOR, iExp2, 1

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

ktrigger  changed   k2COMPRESSOR, k3COMPRESSOR         ; RATIO AND ATTACK TIME ARE I-RATE SO RE-INITIALIZATION IS REQUIRED IN ORDER FOR THEM TO TAKE EFFECT
          if ktrigger=1 then                           ; IF A REINITIALIZATIO TRIGGER HAS BEEN RECEIVED...
          reinit    UPDATE                             ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE'
          endif                                        ; END OF THIS CONDITIONAL BRANCH

UPDATE:                                                ; LABEL
aCompL    dam       gaSigL, k1COMPRESSOR, 1/i(k2COMPRESSOR), 1, i(k3COMPRESSOR), 0.1 ; COMPRESSOR (LEFT CHANNEL)
aCompR    dam       gaSigR, k1COMPRESSOR, 1/i(k2COMPRESSOR), 1, i(k3COMPRESSOR), 0.1 ; COMPRESSOR (RIGHT CHANNEL)
          rireturn                                     ; RETURN FROM INTIALIZATION PASS
gaSigL    =         aCompL*k4COMPRESSOR                ; REDEFINE GLOBAL AUDIO SIGNAL WITH COMPRESSOR OUTPUT AUDIO (LEFT CHANNEL)
gaSigR    =         aCompR*k4COMPRESSOR                ; REDEFINE GLOBAL AUDIO SIGNAL WITH COMPRESSOR OUTPUT AUDIO (RIGHT CHANNEL)
          endin

          instr     13                                 ; ENVFOLLOWER
; GUI
; Use ENVFOLLOWERLED widget controller for effect ON/OFF light
; Use ENVFOLLOWEROnOff widget button to Start/Stop effect (event i 1 0 0.01 3)

iExp1     ftgentmp  0, 0, 129, -25, 0, 100.0, 128, 10000.0 ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1ENVFOLLOWER init      0.79                           ; Envelope follower: Sensitivity, 0 to 1
k2ENVFOLLOWER =         0.67                           ; Envelope follower: Frequency, 0 to 1
k2ENVFOLLOWER tablei    k2ENVFOLLOWER, iExp1, 1
k3ENVFOLLOWER init      0.722                          ; Envelope follower: Resonance, 0 to 0.95

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

aFollowL  follow2   gaSigL, 0.01, 0.05                 ; AMPLITUDE FOLLOWING AUDIO SIGNAL (LEFT CHANNEL)
aFollowR  follow2   gaSigR, 0.01, 0.05                 ; AMPLITUDE FOLLOWING AUDIO SIGNAL (RIGHT CHANNEL)
kFollowL  downsamp  aFollowL                           ; DOWNSAMPLE TO K-RATE (LEFT CHANNEL)
kFollowR  downsamp  aFollowR                           ; DOWNSAMPLE TO K-RATE (RIGHT CHANNEL)
kFrqL     =         k2ENVFOLLOWER + (cpsoct(kFollowL*k1ENVFOLLOWER*150)) ; CREATE A LEFT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY KNOB 2 AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY KNOB 3
kFrqR     =         k2ENVFOLLOWER + (cpsoct(kFollowR*k1ENVFOLLOWER*150)) ; CREATE A RIGHT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY KNOB 2 AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY KNOB 3
kFrqL     port      kFrqL, 0.05                        ; SMOOTH CONTROL SIGNAL USING PORTAMENTO (LEFT CHANNEL)
kFrqR     port      kFrqR, 0.05                        ; SMOOTH CONTROL SIGNAL USING PORTAMENTO (RIGHT CHANNEL)
kFrqL     limit     kFrqL, 20, 18000                   ; LIMIT FREQUENCY RANGE TO PREVENT OUT OF RANGE FREQUENCIES (LEFT CHANNEL)
kFrqR     limit     kFrqR, 20, 18000                   ; LIMIT FREQUENCY RANGE TO PREVENT OUT OF RANGE FREQUENCIES (RIGHT CHANNEL)

gaSigL    moogladder gaSigL, kFrqL, k3ENVFOLLOWER      ; REDEFINE GLOBAL AUDIO SIGNAL AS FILTERED VERSION OF ITSELF (LEFT CHANNEL)
gaSigR    moogladder gaSigR, kFrqR, k3ENVFOLLOWER      ; REDEFINE GLOBAL AUDIO SIGNAL AS FILTERED VERSION OF ITSELF (RIGHT CHANNEL)
          endin

          instr     14                                 ; DISTORTION
; GUI
; Use DISTORTIONLED widget controller for effect ON/OFF light
; Use DISTORTIONOnOff widget button to Start/Stop effect (event i 1 0 0.01 4)

iExp1     ftgentmp  0, 0, 129, -25, 0, 0.01, 128, 0.4  ; TABLE FOR EXP SLIDER
iExp2     ftgentmp  0, 0, 129, -25, 0, 20.0, 128, 20000.0 ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1DISTORTION init      0.504                           ; Distortion: Level, 0 to 0.8
k2DISTORTION =         0.59                            ; Distortion: Drive, 0 to 1
k2DISTORTION tablei    k2DISTORTION, iExp1, 1
k3DISTORTION =         0.77                            ; Distortion: Tone, 0 to 1
k3DISTORTION tablei    k3DISTORTION, iExp2, 1

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

kpregain  =         (k2DISTORTION*100)                 ; DEFINE PREGAIN FROM KNOB 2
kpostgain =         0.5 * (((1-k2DISTORTION) * 0.4) + 0.6) ; DEFINE POSTGAIN FROM KNOB 2
kshape1   =         0                                  ; SHAPE 1 PARAMETER
kshape2   =         0                                  ; SHAPE 2 PARAMETER

aDistL    distort1  gaSigL*32000, kpregain, kpostgain, kshape1, kshape2 ; CREATE DISTORTION SIGNAL
aDistR    distort1  gaSigR*32000, kpregain, kpostgain, kshape1, kshape2 ; CREATE DISTORTION SIGNAL
aDistL    butlp     aDistL/32000, k3DISTORTION         ; LOWPASS FILTER DISTORTED SIGNAL (LEFT CHANNEL)
aDistR    butlp     aDistR/32000, k3DISTORTION         ; LOWPASS FILTER DISTORTED SIGNAL (RIGHT CHANNEL)
gaSigL    =         aDistL*k1DISTORTION                ; REDEFINE GLOBAL AUDIO SIGNAL WITH DISTORTION OUTPUT AUDIO. AMPLITUDE SCALED BY KNOB 1. (LEFT CHANNEL)
gaSigR    =         aDistR*k1DISTORTION                ; REDEFINE GLOBAL AUDIO SIGNAL WITH DISTORTION OUTPUT AUDIO. AMPLITUDE SCALED BY KNOB 1. (RIGHT CHANNEL)
          endin

          instr     15                                 ; REVERSE
; GUI
; Use REVERSELED widget controller for effect ON/OFF light
; Use REVERSEOnOff widget button to Start/Stop effect (event i 1 0 0.01 5)

kUpdate   metro     10
          if (kUpdate == 1) then
k1REVERSE init      0.453                              ; Reverse time, 0.3 to 2

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

ktrig     changed   k1REVERSE
          if ktrig=1 then
          reinit    UPDATE
          endif

UPDATE:
itime     =         i(k1REVERSE)
aptr      phasor    2/itime
aptr      =         aptr*itime
ienv      ftgentmp  0, 0, 1024, 7, 0, (1024*0.01), 1, (1024*0.98), 1, (0.01*1024), 0
aenv      poscil    1, 2/itime, ienv
abuffer   delayr    itime
atapL     deltap3   aptr
          delayw    gaSigL
abuffer   delayr    itime
atapR     deltap3   aptr
          delayw    gaSigR
          rireturn
gaSigL    =         atapL*aenv
gaSigR    =         atapR*aenv
          endin

          instr     16                                 ; PITCH_SHIFTER
; GUI
; Use PITCH_SHIFTERLED widget controller for effect ON/OFF light
; Use PITCH_SHIFTEROnOff widget button to Start/Stop effect (event i 1 0 0.01 6)

kUpdate   metro     10
          if (kUpdate == 1) then
k1PITCH_SHIFTER init      0.82                         ; Pitch shifter: Mix, 0 to 1
k2PITCH_SHIFTER init      -1.2                         ; Pitch shifter: Pitch, -12 to 12
k3PITCH_SHIFTER init      -0.00166666                  ; Pitch shifter: Fine, -0.083333 to 0.083333
k4PITCH_SHIFTER init      0.47                         ; Pitch shifter: Feedback, 0 to 1

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

kWet      table     k1PITCH_SHIFTER, giWet, 1          ; RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
kDry      table     k1PITCH_SHIFTER, giDry, 1          ; RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
aOutL     init      0                                  ; INITIALIZE aOutL FOR FIRST PERFORMANCE TIME PASS
aOutR     init      0                                  ; INITIALIZE aOutR FOR FIRST PERFORMANCE TIME PASS
kscal     =         octave((int(k2PITCH_SHIFTER)/12)+k3PITCH_SHIFTER) ; DERIVE PITCH SCALING RATIO. NOTE THAT THE 'COARSE' PITCH DIAL BECOMES STEPPED IN SEMITONE INTERVALS

fsig1L    pvsanal   gaSigL+(aOutL*k4PITCH_SHIFTER), 1024, 256, 1024, 0 ; PHASE VOCODE ANALYSE LEFT CHANNEL
fsig1R    pvsanal   gaSigL+(aOutR*k4PITCH_SHIFTER), 1024, 256, 2048, 0 ; PHASE VOCODE ANALYSE RIGHT CHANNEL
fsig2L    pvscale   fsig1L, kscal                      ; RESCALE PITCH (LEFT CHANNEL)
fsig2R    pvscale   fsig1R, kscal                      ; RESCALE PITCH (RIGHT CHANNEL)

aOutL     pvsynth   fsig2L                             ; RESYNTHESIZE FROM FSIG (LEFT CHANNEL)
aOutR     pvsynth   fsig2R                             ; RESYNTHESIZE FROM FSIG (RIGHT CHANNEL)

gaSigL    sum       gaSigL*kDry, aOutL*kWet            ; REDEFINE GLOBAL AUDIO SIGNAL FROM MIX OF DRY AND WET SIGNALS (LEFT CHANNEL)
gaSigR    sum       gaSigR*kDry, aOutR*kWet            ; REDEFINE GLOBAL AUDIO SIGNAL FROM MIX OF DRY AND WET SIGNALS (RIGHT CHANNEL)
          endin

          instr     17                                 ; FREQSHIFTER
; GUI
; Use FREQSHIFTERLED widget controller for effect ON/OFF light
; Use FREQSHIFTEROnOff widget button to Start/Stop effect (event i 1 0 0.01 7)

kUpdate   metro     10
          if (kUpdate == 1) then
k1FREQSHIFTER init      1                              ; Frequency shifter: Mix, 0 to 1
k2FREQSHIFTER init      400                            ; Frequency shifter: Frequency, -1000 to 1000
k3FREQSHIFTER init      -0.08                          ; Frequency shifter: Mult, -1 to 1
k4FREQSHIFTER init      0.3675                         ; Frequency shifter: Feedback, 0 to 0.75

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

kWet      table     k1FREQSHIFTER, giWet, 1            ; RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
kDry      table     k1FREQSHIFTER, giDry, 1            ; RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giDry
aOutL     init      0
aOutR     init      0
aInL      =         gaSigL + (aOutL * k4FREQSHIFTER)   ; ADD FEEDBACK SIGNAL TO INPUT (AMOUNT OF FEEDBACK CONTROLLED BY 'Feedback Gain' SLIDER)
aInR      =         gaSigR + (aOutR * k4FREQSHIFTER)   ; ADD FEEDBACK SIGNAL TO INPUT (AMOUNT OF FEEDBACK CONTROLLED BY 'Feedback Gain' SLIDER)

arealL, aimagL hilbert   aInL                          ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
arealR, aimagR hilbert   aInR                          ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER

kporttime linseg    0, 0.001, 0.02
kfshift   portk     k2FREQSHIFTER*k3FREQSHIFTER, kporttime
; QUADRATURE OSCILLATORS. I.E. 90 OUT OF PHASE WITH RESPECT TO EACH OTHER
; OUTUTS OPCODE AMPLITUDE | FREQ. | FUNCTION_TABLE | INITIAL_PHASE (OPTIONAL;DEFAULTS TO ZERO)
asinL     oscili    1, kfshift, gisine, 0
asinR     oscili    1, kfshift, gisine, 0
acosL     oscili    1, kfshift, gisine, .25
acosR     oscili    1, kfshift, gisine, .25

; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1L    =         arealL * acosL
amod1R    =         arealR * acosR
amod2L    =         aimagL * asinL
amod2R    =         aimagR * asinR

; UPSHIFTING OUTPUT
aOutL     =         (amod1L - amod2L)
aOutR     =         (amod1R - amod2R)

gaSigL    sum       aOutL*kWet, gaSigL*kDry
gaSigR    sum       aOutR*kWet, gaSigR*kDry
          endin

          instr     18                                 ; RINGMODULATOR
; GUI
; Use RINGMODULATORLED widget controller for effect ON/OFF light
; Use RINGMODULATOROnOff widget button to Start/Stop effect (event i 1 0 0.01 8)

kUpdate   metro     10
          if (kUpdate == 1) then
k1RINGMODULATOR init      0.51                         ; Ring modulator: Mix, 0 to 1
k2RINGMODULATOR init      1806.4                       ; Ring modulator: Frequency, 10 to 5000
k3RINGMODULATOR init      0.36                         ; Ring modulator: Envelope, 0 to 1

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

kWet      table     k1RINGMODULATOR, giWet, 1          ; RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
kDry      table     k1RINGMODULATOR, giDry, 1          ; RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
kporttime linseg    0, 0.001, 0.02                     ; PORTAMENTO VARIABLE
kModFrq   portk     k2RINGMODULATOR, kporttime         ; SMOOTH VARIABLE CHANGES
kRMSL     rms       gaSigL                             ; FOLLOW THE RMS VALUE OF THE LEFT CHANNEL
kRMSR     rms       gaSigR                             ; FOLLOW THE RMS VALUE OF THE RIGHT CHANNEL
kModFrqL  =         kModFrq + (cpsoct(kRMSL*k3RINGMODULATOR*100)) ; CREATE A LEFT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY KNOB 2 AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY KNOB 3
kModFrqR  =         kModFrq + (cpsoct(kRMSR*k3RINGMODULATOR*100)) ; CREATE A RIGHT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY KNOB 2 AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY KNOB 3

aModL     poscil    1, kModFrqL, gisine                ; CREATE RING MODULATING SIGNAL (LEFT CHANNEL)
aModR     poscil    1, kModFrqR, gisine                ; CREATE RING MODULATING SIGNAL (RIGHT CHANNEL)
gaSigL    sum       gaSigL*kDry, gaSigL*aModL*kWet     ; MIX DRY AND WET SIGNALS (LEFT CHANNEL)
gaSigR    sum       gaSigR*kDry, gaSigR*aModR*kWet     ; MIX DRY AND WET SIGNALS (RIGHT CHANNEL)
          endin

          instr     19                                 ; PHASER
; GUI
; Use PHASERLED widget controller for effect ON/OFF light
; Use PHASEROnOff widget button to Start/Stop effect (event i 1 0 0.01 9)

iExp1     ftgentmp  0, 0, 129, -25, 0, 0.01, 128, 14.0 ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1PHASER  =         0.33                               ; Phaser: Rate, 0 to 1
k1PHASER  tablei    k1PHASER, iExp1, 1
k2PHASER  init      5.52                               ; Phaser: Depth, 0 to 8
k3PHASER  init      6.9                                ; Phaser: Frequency, 6 to 11
k4PHASER  init      0.702                              ; Phaser: Feedback, 0 to 0.9

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

klfo      lfo       k2PHASER*0.5, k1PHASER, 1          ; LFO FOR THE PHASER (TRIANGULAR SHAPE)
gaSigL    phaser1   gaSigL, cpsoct((klfo+(k2PHASER*0.5)+k3PHASER)), 8, k4PHASER ; PHASER1 IS APPLIED TO THE LEFT CHANNEL
gaSigR    phaser1   gaSigR, cpsoct((klfo+(k2PHASER*0.5)+k3PHASER)), 8, k4PHASER ; PHASER1 IS APPLIED TO THE RIGHT CHANNEL
          endin

          instr     20                                 ; LoFi
; GUI
; Use LoFiLED widget controller for effect ON/OFF light
; Use LoFiOnOff widget button to Start/Stop effect (event i 1 0 0.01 10)

iExp1     ftgentmp  0, 0, 129, -25, 0, 1.0, 128, 256.0 ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1LoFi    init      0.32                               ; Low fi: Bits, 0 to 1
k2LoFi    =         0.73                               ; Low fi: Fold, 0 to 1
k2LoFi    tablei    k2LoFi, iExp1, 1

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

kvalues   pow       2, ((1-k1LoFi)*15)+1               ; RAISES 2 TO THE POWER OF kbitdepth. THE OUTPUT VALUE REPRESENTS THE NUMBER OF POSSIBLE VALUES AT THAT PARTICULAR BIT DEPTH
k16bit    pow       2, 16                              ; RAISES 2 TO THE POWER OF 16

gaSigL    =         (int((gaSigL*32768*kvalues)/k16bit)/32768)*(k16bit/kvalues) ; BIT DEPTH REDUCE AUDIO SIGNAL (LEFT CHANNEL)
gaSigR    =         (int((gaSigR*32768*kvalues)/k16bit)/32768)*(k16bit/kvalues) ; BIT DEPTH REDUCE AUDIO SIGNAL (RIGHT CHANNEL)
gaSigL    fold      gaSigL, k2LoFi                     ; APPLY SAMPLING RATE FOLDOVER (LEFT CHANNEL)
gaSigR    fold      gaSigR, k2LoFi                     ; APPLY SAMPLING RATE FOLDOVER (RIGHT CHANNEL)
          endin

          instr     21                                 ; FILTER
; GUI
; Use FILTERLED widget controller for effect ON/OFF light
; Use FILTEROnOff widget button to Start/Stop effect (event i 1 0 0.01 11)

iExp1     ftgentmp  0, 0, 129, -25, 0, 20.0, 128, 20000.0 ; TABLE FOR EXP SLIDER
iExp2     ftgentmp  0, 0, 129, -25, 0, 1.0, 128, 20.0  ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1FILTER  =         0.49                               ; Filter: Highpass, 0 to 1
k1FILTER  tablei    k1FILTER, iExp1, 1
k2FILTER  =         0.69                               ; Filter: Lowpass, 0 to 1
k2FILTER  tablei    k2FILTER, iExp1, 1
k3FILTER  =         0.46                               ; Filter: Gain, 0 to 1
k3FILTER  tablei    k3FILTER, iExp2, 1

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

kporttime linseg    0, 0.001, 0.02                     ; RAMPING UP PORTAMENTO TIME VARIABLE
kHPF      portk     k1FILTER, kporttime                ; APPLY PORTAMENTO TO HIGH-PASS FILTER CUTOFF VARIABLE
kLPF      portk     k2FILTER, kporttime                ; APPLY PORTAMENTO TO HIGH-PASS FILTER CUTOFF VARIABLE

aFiltL    buthp     gaSigL, kHPF                       ; HIGH-PASS FILTER GLOBAL AUDIO SIGNAL (LEFT CHANNEL)
aFiltR    buthp     gaSigR, kHPF                       ; HIGH-PASS FILTER GLOBAL AUDIO SIGNAL (RIGHT CHANNEL)
aFiltL    buthp     aFiltL, kHPF                       ; HIGH-PASS FILTER AUDIO SIGNAL FROM PREVIOUS FILTER (LEFT CHANNEL)
aFiltR    buthp     aFiltR, kHPF                       ; HIGH-PASS FILTER AUDIO SIGNAL FROM PREVIOUS FILTER (RIGHT CHANNEL)
aFiltL    butlp     aFiltL, kLPF                       ; LOW-PASS FILTER GLOBAL AUDIO SIGNAL (LEFT CHANNEL)
aFiltR    butlp     aFiltR, kLPF                       ; LOW-PASS FILTER GLOBAL AUDIO SIGNAL (RIGHT CHANNEL)
aFiltL    butlp     aFiltL, kLPF                       ; LOW-PASS FILTER AUDIO SIGNAL FROM PREVIOUS FILTER (LEFT CHANNEL)
aFiltR    butlp     aFiltR, kLPF                       ; LOW-PASS FILTER AUDIO SIGNAL FROM PREVIOUS FILTER (RIGHT CHANNEL)
gaSigL    =         aFiltL*k3FILTER                    ; REDEFINE GLOBAL AUDIO LEFT CHANNEL SIGNAL WITH OUTPUT FROM LAST FILTER. RESCALE WITH GAIN CONTROL (LEFT CHANNEL)
gaSigR    =         aFiltR*k3FILTER                    ; REDEFINE GLOBAL AUDIO RIGHT CHANNEL SIGNAL WITH OUTPUT FROM LAST FILTER. RESCALE WITH GAIN CONTROL (RIGHT CHANNEL)
          endin

          instr     22                                 ; PANTREM
; GUI
; Use PANTREMLED widget controller for effect ON/OFF light
; Use PANTREMOnOff widget button to Start/Stop effect (event i 1 0 0.01 12)

iExp1     ftgentmp  0, 0, 129, -25, 0, 0.1, 128, 50.0  ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1PANTREM =         0.1                                ; Pan and tremolo: Rate, 0 to 1
k1PANTREM tablei    k1PANTREM, iExp1, 1
k2PANTREM init      0.82                               ; Pan and tremolo: Depth, 0 to 1
k3PANTREM init      0                                  ; Pan tremolo, 0 to 1: Pan | Trem
k4PANTREM init      0                                  ; Pan and tremolo: Wave, 0 to 2: Sine | Tri | Sq

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

ktrig     changed   k4PANTREM                          ; IF LFO WAVEFORM TYPE IS CHANGED GENERATE A MOMENTARY '1' (BANG)
          if ktrig=1 then                              ; IF A 'BANG' HAS BEEN GENERATED IN THE ABOVE LINE
          reinit    UPDATE                             ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE' SO THAT LFO WAVEFORM TYPE CAN BE UPDATED
          endif                                        ; END OF THIS CONDITIONAL BRANCH

UPDATE:                                                ; LABEL CALLED UPDATE
klfo      lfo       k2PANTREM, k1PANTREM, i(k4PANTREM) ; CREATE AN LFO
          rireturn                                     ; RETURN FROM REINITIALIZATION PASS
klfo      =         (klfo*0.5)+0.5                     ; RESCALE AND OFFSET LFO SO IT STAY WITHIN THE RANGE 0 - 1 ABOUT THE VALUE 0.5
          if k4PANTREM=2 then                          ; IF SQUARE WAVE MODULATION HAS BEEN CHOSEN...
klfo      portk     klfo, 0.001                        ; SMOOTH THE WAVE A TINY BIT TO PREVENT CLICKS
          endif                                        ; END OF THIS CONDITIONAL BRANCH
          if k3PANTREM=0 then                          ; PAN IF PANNING MODE IS CHOSEN FROM BUTTON BANK...
alfo      interp    klfo                               ; INTERPOLATE K-RATE LFO AND CREATE A-RATE VARIABLE
gaSigL    =         gaSigL*sqrt(alfo)                  ; REDEFINE GLOBAL AUDIO LEFT CHANNEL SIGNAL WITH AUTO-PANNING
gaSigR    =         gaSigR*(1-sqrt(alfo))              ; REDEFINE GLOBAL AUDIO RIGHT CHANNEL SIGNAL WITH AUTO-PANNING
          elseif k3PANTREM=1 then                      ; TREM IF TREMELO MODE IS CHOSEN FROM BUTTON BANK...
klfo      =         klfo+(0.5-(k2PANTREM*0.5))         ; MODIFY LFO AT ZERO DEPTH VALUE IS 1 AND AT MAX DEPTH CENTRE OF MODULATION IS 0.5
alfo      interp    klfo                               ; INTERPOLATE K-RATE LFO AND CREATE A-RATE VARIABLE
gaSigL    =         gaSigL*(alfo^2)                    ; REDEFINE GLOBAL AUDIO LEFT CHANNEL SIGNAL WITH TREMELO
gaSigR    =         gaSigR*(alfo^2)                    ; REDEFINE GLOBAL AUDIO RIGHT CHANNEL SIGNAL WITH TREMELO
          endif                                        ; END OF THIS CONDITIONAL BRANCH
          endin

          instr     23                                 ; CHORUS
; GUI
; Use CHORUSLED widget controller for effect ON/OFF light
; Use CHORUSOnOff widget button to Start/Stop effect (event i 1 0 0.01 13)

kUpdate   metro     10
          if (kUpdate == 1) then
k1CHORUS  init      2.59063                            ; Chorus: Rate, 0.001 to 7
k2CHORUS  init      5.1                                ; Chorus: Depth, 0 to 10
k3CHORUS  init      0.315                              ; Chorus: Width, 0 to 0.5

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

ilfoshape ftgentmp  0, 0, 131072, 19, 1, 0.5, 0, 0.5   ; POSITIVE DOMAIN INLY SINE WAVE
kporttime linseg    0, 0.001, 0.02                     ; RAMPING UP PORTAMENTO VARIABLE
kChoDepth portk     k2CHORUS*0.001, kporttime          ; SMOOTH VARIABLE CHANGES WITH PORTK
aChoDepth interp    kChoDepth                          ; INTERPOLATE TO CREATE A-RATE VERSION OF K-RATE VARIABLE
amodL     osciliktp k1CHORUS, ilfoshape, 0             ; LEFT CHANNEL LFO
amodR     osciliktp k1CHORUS, ilfoshape, k3CHORUS      ; THE PHASE OF THE RIGHT CHANNEL LFO IS ADJUSTABLE
amodL     =         (amodL*aChoDepth)+.01              ; RESCALE AND OFFSET LFO (LEFT CHANNEL)
amodR     =         (amodR*aChoDepth)+.01              ; RESCALE AND OFFSET LFO (RIGHT CHANNEL)
aChoL     vdelay    gaSigL, amodL*1000, 1.2*1000       ; CREATE VARYING DELAYED / CHORUSED SIGNAL (LEFT CHANNEL)
aChoR     vdelay    gaSigR, amodR*1000, 1.2*1000       ; CREATE VARYING DELAYED / CHORUSED SIGNAL (RIGHT CHANNEL)
gaSigL    sum       aChoL*0.6, gaSigL*0.6              ; MIX DRY AND WET SIGNAL (LEFT CHANNEL)
gaSigR    sum       aChoR*0.6, gaSigR*0.6              ; MIX DRY AND WET SIGNAL (RIGHT CHANNEL)
          endin

          instr     24                                 ; FLANGER
; GUI
; Use FLANGERLED widget controller for effect ON/OFF light
; Use FLANGEROnOff widget button to Start/Stop effect (event i 1 0 0.01 14)

iExp1     ftgentmp  0, 0, 129, -25, 0, 0.001, 128, 7.0 ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1FLANGER =         0.52                               ; Flanger: Rate, 0 to 1
k1FLANGER tablei    k1FLANGER, iExp1, 1
k2FLANGER init      7.7                                ; Flanger: Depth, 0 to 10
k3FLANGER init      0.991                              ; Flanger: Delay, 0.1 to 10
k4FLANGER init      0.693                              ; Flanger: Feedback, 0 to 0.99

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

ilfoshape ftgentmp  0, 0, 131072, 19, 0.5, 1, 180, 1   ; U-SHAPE PARABOLA FOR LFO
kporttime linseg    0, 0.001, 0.1                      ; USE OF AN ENVELOPE VALUE THAT QUICKLY RAMPS UP FROM ZERON TO THE REQUIRED VALUE PREVENTS VARIABLES GLIDING TO THEIR REQUIRED VALUES EACH TIME THE INSTRUMENT IS STARTED
kdlt      portk     k3FLANGER*0.001, kporttime         ; PORTAMENTO IS APPLIED TO A VARIABLE. A NEW VARIABLE 'kdlt' IS CREATED.
adlt      interp    kdlt                               ; A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'
kdep      portk     k2FLANGER*0.001, kporttime         ; PORTAMENTO IS APPLIED TO A VARIABLE. A NEW VARIABLE 'kdlt' IS CREATED.
amod      oscili    kdep, k1FLANGER, ilfoshape         ; OSCILLATOR THAT MAKES USE OF THE POSITIVE DOMAIN ONLY U-SHAPE PARABOLA WITH FUNCTION TABLE NUMBER gilfoshape
adlt      sum       adlt, amod                         ; STATIC DELAY TIME AND MODULATING DELAY TIME ARE SUMMED
adelsigL  flanger   gaSigL, adlt, k4FLANGER, 1.2       ; FLANGER SIGNAL CREATED (LEFT CHANNEL)
adelsigR  flanger   gaSigR, adlt, k4FLANGER, 1.2       ; FLANGER SIGNAL CREATED (RIGHT CHANNEL)
gaSigL    sum       gaSigL*0.5, adelsigL*0.5           ; CREATE DRY/WET MIX (LEFT CHANNEL)
gaSigR    sum       gaSigR*0.5, adelsigR*0.5           ; CREATE DRY/WET MIX (RIGHT CHANNEL)
          endin

          instr     25                                 ; DELAY
; GUI
; Use DELAYLED widget controller for effect ON/OFF light
; Use DELAYOnOff widget button to Start/Stop effect (event i 1 0 0.01 15)

iExp1     ftgentmp  0, 0, 129, -25, 0, 0.01, 128, 5.0  ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1DELAY   init      0.79                               ; Delay: Mix, 0 to 1
k2DELAY   =         0.51                               ; Delay: Time, 0 to 1
k2DELAY   tablei    k2DELAY, iExp1, 1
k3DELAY   init      0.47                               ; Delay: Feedback, 0 to 1
k4DELAY   init      4595                               ; Delay: High frequency loss, 500 to 20000

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

kWet      table     k1DELAY, giWet, 1                  ; RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
kDry      table     k1DELAY, giDry, 1                  ; RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
kporttime linseg    0, 0.001, 0.1                      ; RAMPING UP PORTAMENTO TIME
kTime     portk     k2DELAY, kporttime*3               ; APPLY PORTAMENTO SMOOTHING TO DELAY TIME PARAMETER
kTone     portk     k4DELAY, kporttime                 ; APPLY PORTAMENTO SMOOTHING TO TONE PARAMETER
aTime     interp    kTime                              ; INTERPOLATE AND CREAT A-RATE VERSION OF DELAY TIME PARAMETER
aBuffer   delayr    5                                  ; READ FROM (AND INITIALIZE) BUFFER (LEFT CHANNEL)
atapL     deltap3   aTime                              ; TAP DELAY BUFFER (LEFT CHANNEL)
atapL     tone      atapL, kTone                       ; LOW-PASS FILTER DELAY TAP WITHIN DELAY BUFFER (LEFT CHANNEL)
          delayw    gaSigL+(atapL*k3DELAY)             ; WRITE INPUT AUDIO AND FEEDBACK SIGNAL INTO DELAY BUFFER (LEFT CHANNEL)
aBuffer   delayr    5                                  ; READ FROM (AND INITIALIZE) BUFFER (RIGHT CHANNEL)
atapR     deltap3   aTime                              ; TAP DELAY BUFFER (LEFT CHANNEL)
atapR     tone      atapR, kTone                       ; LOW-PASS FILTER DELAY TAP WITHIN DELAY BUFFER (LEFT CHANNEL)
          delayw    gaSigR+(atapR*k3DELAY)             ; WRITE INPUT AUDIO AND FEEDBACK SIGNAL INTO DELAY BUFFER (LEFT CHANNEL)
gaSigL    sum       gaSigL*kDry, atapL*kWet            ; REDEFINE GLOBAL AUDIO SIGNAL FROM MIX OF DRY AND WET SIGNALS (LEFT CHANNEL)
gaSigR    sum       gaSigR*kDry, atapR*kWet            ; REDEFINE GLOBAL AUDIO SIGNAL FROM MIX OF DRY AND WET SIGNALS (RIGHT CHANNEL)
          endin

          instr     26                                 ; REVERB
; GUI
; Use REVERBLED widget controller for effect ON/OFF light
; Use REVERBOnOff widget button to Start/Stop effect (event i 1 0 0.01 16)

iExp1     ftgentmp  0, 0, 129, -25, 0, 20.0, 128, 20000.0 ; TABLE FOR EXP SLIDER

kUpdate   metro     10
          if (kUpdate == 1) then
k1REVERB  init      0.51                               ; Reverb: Mix, 0 to 1
k2REVERB  init      0.6238                             ; Reverb: Size, 0.01 to 1
k3REVERB  =         0.81                               ; Reverb: Tone, 0 to 1
k3REVERB  tablei    k3REVERB, iExp1, 1

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

kWet      table     k1REVERB, giWet, 1                 ; RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet
kDry      table     k1REVERB, giDry, 1                 ; RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE giWet

aRvbL, aRvbR reverbsc  gaSigL, gaSigR, k2REVERB, k3REVERB ; CREATE STEREO REVERB SIGNAL
gaSigL    sum       gaSigL*kDry, aRvbL*kWet            ; REDEFINE GLOBAL AUDIO SIGNAL FROM MIX OF DRY AND WET SIGNALS (LEFT CHANNEL)
gaSigR    sum       gaSigR*kDry, aRvbR*kWet            ; REDEFINE GLOBAL AUDIO SIGNAL FROM MIX OF DRY AND WET SIGNALS (RIGHT CHANNEL)
          endin

          instr     27                                 ; EQUALIZER
; GUI
; Use EQUALIZERLED widget controller for effect ON/OFF light
; Use EQUALIZEROnOff widget button to Start/Stop effect (event i 1 0 0.01 17)

kUpdate   metro     10
          if (kUpdate == 1) then
k1EQUALIZER init      0.00000000                       ; Equalizer 100, 0 to 1
k2EQUALIZER init      0.00000000                       ; Equalizer 200, 0 to 1
k3EQUALIZER init      0.00000000                       ; Equalizer 400, 0 to 1
k4EQUALIZER init      0.00000000                       ; Equalizer 800, 0 to 1
k5EQUALIZER init      0.00000000                       ; Equalizer 1k6, 0 to 1
k6EQUALIZER init      0.00000000                       ; 3k2, 0 to 1
k7EQUALIZER init      0.00000000                       ; 6k4, 0 to 1
k8EQUALIZER init      0.00000000                       ; Equalizer gain, 0 to 1

          endif

kStatus   table     p1-10, giOnOffStatus               ; READ EFFECT ON/OFF STATUS FROM TABLE
          if kStatus=0 then                            ; IF THIS EFFECT HAS BEEN TURNED OFF

          turnoff                                      ; TURN THIS INSTRUMENT OFF
          endif                                        ; END OF THIS CONDITIONAL BRANCH

iQ        init      1                                  ; Q OF THE FILTERS
iEQcurve  ftgentmp  0, 0, 4096, -16, 1/64, 4096, 7.9, 64 ; AMPLITUDE GAIN CURVE
iGainCurve ftgentmp  0, 0, 4096, -16, 0.5, 4096, 3, 4  ; GLOBAL GAIN CURVE

k1        table     k1EQUALIZER, iEQcurve, 1           ; RESCALE INPUT 1 USING THE CURVE DEFINED ABOVE
k2        table     k2EQUALIZER, iEQcurve, 1           ; RESCALE INPUT 2 USING THE CURVE DEFINED ABOVE
k3        table     k3EQUALIZER, iEQcurve, 1           ; RESCALE INPUT 3 USING THE CURVE DEFINED ABOVE
k4        table     k4EQUALIZER, iEQcurve, 1           ; RESCALE INPUT 4 USING THE CURVE DEFINED ABOVE
k5        table     k5EQUALIZER, iEQcurve, 1           ; RESCALE INPUT 5 USING THE CURVE DEFINED ABOVE
k6        table     k6EQUALIZER, iEQcurve, 1           ; RESCALE INPUT 6 USING THE CURVE DEFINED ABOVE
k7        table     k7EQUALIZER, iEQcurve, 1           ; RESCALE INPUT 7 USING THE CURVE DEFINED ABOVE
k8        table     k8EQUALIZER, iGainCurve, 1         ; RESCALE INPUT 7 USING THE CURVE DEFINED ABOVE

aInL      =         gaSigL*0.15*k8                     ; INPUT SIGNAL (LEFT CHANNEL)
aInR      =         gaSigR*0.15*k8                     ; INPUT SIGNAL (RIGHT CHANNEL)
a1L       pareq     aInL, 100, k1, iQ, 1               ; LOW SHELVING FILTER (LEFT CHANNEL)
a2L       pareq     aInL, 200, k2, iQ, 0               ; PEAKING FILTER (LEFT CHANNEL)
a3L       pareq     aInL, 400, k3, iQ, 0               ; PEAKING FILTER (LEFT CHANNEL)
a4L       pareq     aInL, 800, k4, iQ, 0               ; PEAKING FILTER (LEFT CHANNEL)
a5L       pareq     aInL, 1600, k5, iQ, 0              ; PEAKING FILTER (LEFT CHANNEL)
a6L       pareq     aInL, 3200, k6, iQ, 0              ; PEAKING FILTER (LEFT CHANNEL)
a7L       pareq     aInL, 6400, k7, iQ, 2              ; HIGH SHELVING FILTER (LEFT CHANNEL)
a1R       pareq     aInR, 100, k1, iQ, 1               ; LOW SHELVING FILTER (RIGHT CHANNEL)
a2R       pareq     aInR, 200, k2, iQ, 0               ; PEAKING FILTER (RIGHT CHANNEL)
a3R       pareq     aInR, 400, k3, iQ, 0               ; PEAKING FILTER (RIGHT CHANNEL)
a4R       pareq     aInR, 800, k4, iQ, 0               ; PEAKING FILTER (RIGHT CHANNEL)
a5R       pareq     aInR, 1600, k5, iQ, 0              ; PEAKING FILTER (RIGHT CHANNEL)
a6R       pareq     aInR, 3200, k6, iQ, 0              ; PEAKING FILTER (RIGHT CHANNEL)
a7R       pareq     aInR, 6400, k7, iQ, 2              ; HIGH SHELVING FILTER (RIGHT CHANNEL)

gaSigL    sum       a1L, a2L, a3L, a4L, a5L, a6L, a7L  ; SUM THE FILTER OUTPUTS (LEFT CHANNEL)
gaSigR    sum       a1R, a2R, a3R, a4R, a5R, a6R, a7R  ; SUM THE FILTER OUTPUTS (RIGHT CHANNEL)
          endin

          instr     99                                 ; OUTPUT (ALWAYS ON)
          outs      gaSigL*.85, gaSigR*.85             ; SEND AUDIO FROM THE FINAL ACTIVE EFFECT TO THE OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 2  0 30  ; INPUT
i 99 0 30  ; OUTPUT
</CsScore>
</CsoundSynthesizer>
