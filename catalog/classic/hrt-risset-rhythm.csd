<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-risset-rhythm.csd: A Rhythm That Always Gets Faster
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp1    ftgen     0, 0, 129, -25, 0, 0.25, 128, 4.0 ; TABLE FOR EXP SLIDER

giAmpWindow1 ftgen     11, 0, 131073, 9, 0.5, 1, 0  ; HALF SINE
giAmpWindow2 ftgen     12, 0, 131073, 20, 3, 1      ; BARTLETT (TRIANGLE)
giAmpWindow3 ftgen     13, 0, 131073, 20, 5, 1      ; BLACKMAN-HARRIS

giLongSine ftgen     0, 0, 131073, 9, 1200, 1, 0

          instr     1                               ; GUI
ktrig     metro     10
          if (ktrig == 1) then
; SLIDERS
gkrate    init      0.009                           ; Rate, -0.1 to 0.1
kGSpeed   init      0.5                             ; Global speed, 0 to 1
gkGSpeed  tablei    kGSpeed, giExp1, 1

gk1       init      0.48888889                      ; K1, 0 to 1
gk2       init      0.48888889                      ; K2, 0 to 1
gk3       init      0.48888889                      ; K3, 0 to 1
gk4       init      0.48888889                      ; K4, 0 to 1
gk5       init      0.48888889                      ; K5, 0 to 1
gk6       init      0.48888889                      ; K6, 0 to 1
gk7       init      0.48888889                      ; K7, 0 to 1
gk8       init      0.48888889                      ; K8, 0 to 1

gkOutGain init      0.2                             ; Output gain, 0 to 1

; COUNTERS
gklayers  init      8                               ; No of layers, 2 to 8
ktrig_layer changed   gklayers
          schedkwhen ktrig_layer, 0, 0, 2, 0, .1    ; RESTART INSTRUMENT 2

gkSineOnOff init      0                             ; Sine on off

; MENUS
gkAmpWindow init      0                             ; Amplitude windows, 0 to 2: Half-sine | Bartlett (triangle) | Blackman-Harris

; AUDIO FILE CHANGE / LOAD IN TABLES
Sfile_new strcpy    ""                              ; INIT TO EMPTY STRING
Sfile     =         "MFEM.wav"                      ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old

gkfile_new init      0
          if kfile != 0 then                        ; IF A BANG HAD BEEN GENERATED IN THE LINE ABOVE
gkfile_new =         1                              ; Flag to inform instr 1 that a new file is loaded
          reinit    NEW_FILE                        ; REINITIALIZE FROM LABEL 'NEW_FILE'
          endif
NEW_FILE:
ilen      filelen   Sfile                           ; Find length
isr       filesr    Sfile                           ; Find sample rate
isamps    =         ilen * isr                      ; Total number of samples

isize     init      1
LOOP:
isize     =         isize * 2
          if (isize < isamps) igoto LOOP            ; Loop until isize is greater than number of samples

giloop    ftgen     0, 0, isize, 1, Sfile, 0, 0, 1  ; READ AUDIO FILE CHANNEL 1
          endif
          endin

          instr     2
ilayers   init      i(gklayers)

          if ilayers < 3 then

          endif
          if ilayers < 4 then

          endif
          if ilayers < 5 then

          endif
          if ilayers < 6 then

          endif
          if ilayers < 7 then

          endif
          if ilayers < 8 then

          endif
          endin

          instr     3
kSwitch   changed   gkAmpWindow, gklayers, gkSineOnOff

          if gkfile_new == 1 || kSwitch == 1 then
gkfile_new =         0
          reinit    REINIT
          endif

REINIT:
          if i(gkSineOnOff)==1 then
ifn       =         giLongSine
ilen      =         ftlen(ifn)
          else
ifn       =         giloop
ilen      =         nsamp(ifn)
          endif

iAmpWindow =         i(gkAmpWindow)+11
kSpeedRatio =         sr*gkGSpeed/ilen              ; PLAYBACK SPEED RATIO BASED ON FILE LENGTH AND 'GLOBAL SPEED' SLIDER
ilayers   =         i(gklayers)

kupdate   metro     20

aout      init      0                               ; ACCUMULATING AUDIO VARIABLE INITIALISED

; CREATE FIRST LAYER
kspeed1   phasor    gkrate                          ; PHASOR THAT TRACES AMPLITUDE ENVELOPE
kenv1     tablei    kspeed1, iAmpWindow, 1          ; AMPLITUDE ENVELOPE
          if kupdate == 1 then

          endif
kratio1   =         octave((kspeed1*ilayers)-(ilayers*.5)) ; MOVING PLAYBACK RATIO
aptr1     phasor    kratio1*kSpeedRatio             ; PHASOR THAT TRACES MOVEMENT THROUGH THE SOUND FILE
asig1     tablei    aptr1*ilen, ifn                 ; READ AUDIO FROM TABLE
aout      =         aout + (asig1*kenv1*gk1)        ; ADD AUDIO TO ACCUMULATING AUDIO VARIABLE

; MACRO DEFINED FOR ALL SUBSEQUENT LAYERS

; EXECUTE MACRO MULTIPLE TIMES
kspeed2   phasor    gkrate, (2-1)/ilayers
kenv2     tablei    kspeed2, iAmpWindow, 1
          if kupdate == 1 then

          endif
kratio2   =         octave((kspeed2*ilayers)-(ilayers*.5))
aptr2     phasor    kratio2*kSpeedRatio
asig2     tablei    aptr2*ilen, ifn
aout      =         aout + (asig2*kenv2*gk2)
          if gklayers==2 goto FINISH
kspeed3   phasor    gkrate, (3-1)/ilayers
kenv3     tablei    kspeed3, iAmpWindow, 1
          if kupdate == 1 then

          endif
kratio3   =         octave((kspeed3*ilayers)-(ilayers*.5))
aptr3     phasor    kratio3*kSpeedRatio
asig3     tablei    aptr3*ilen, ifn
aout      =         aout + (asig3*kenv3*gk3)
          if gklayers==3 goto FINISH
kspeed4   phasor    gkrate, (4-1)/ilayers
kenv4     tablei    kspeed4, iAmpWindow, 1
          if kupdate == 1 then

          endif
kratio4   =         octave((kspeed4*ilayers)-(ilayers*.5))
aptr4     phasor    kratio4*kSpeedRatio
asig4     tablei    aptr4*ilen, ifn
aout      =         aout + (asig4*kenv4*gk4)
          if gklayers==4 goto FINISH
kspeed5   phasor    gkrate, (5-1)/ilayers
kenv5     tablei    kspeed5, iAmpWindow, 1
          if kupdate == 1 then

          endif
kratio5   =         octave((kspeed5*ilayers)-(ilayers*.5))
aptr5     phasor    kratio5*kSpeedRatio
asig5     tablei    aptr5*ilen, ifn
aout      =         aout + (asig5*kenv5*gk5)
          if gklayers==5 goto FINISH
kspeed6   phasor    gkrate, (6-1)/ilayers
kenv6     tablei    kspeed6, iAmpWindow, 1
          if kupdate == 1 then

          endif
kratio6   =         octave((kspeed6*ilayers)-(ilayers*.5))
aptr6     phasor    kratio6*kSpeedRatio
asig6     tablei    aptr6*ilen, ifn
aout      =         aout + (asig6*kenv6*gk6)
          if gklayers==6 goto FINISH
kspeed7   phasor    gkrate, (7-1)/ilayers
kenv7     tablei    kspeed7, iAmpWindow, 1
          if kupdate == 1 then

          endif
kratio7   =         octave((kspeed7*ilayers)-(ilayers*.5))
aptr7     phasor    kratio7*kSpeedRatio
asig7     tablei    aptr7*ilen, ifn
aout      =         aout + (asig7*kenv7*gk7)
          if gklayers==7 goto FINISH
kspeed8   phasor    gkrate, (8-1)/ilayers
kenv8     tablei    kspeed8, iAmpWindow, 1
          if kupdate == 1 then

          endif
kratio8   =         octave((kspeed8*ilayers)-(ilayers*.5))
aptr8     phasor    kratio8*kSpeedRatio
asig8     tablei    aptr8*ilen, ifn
aout      =         aout + (asig8*kenv8*gk8)
          if gklayers==8 goto FINISH

FINISH:                                             ; 'FINISH' LABEL
          outs      (aout*gkOutGain)*4.2, (aout*gkOutGain)*4.2 ; SEND AUDIO TO OUTPUTS
          clear     aout                            ; CLEAR ACCUMULATING AUDIO VARIABLE
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 36  ; GUI
i 3 0 12
</CsScore>
</CsoundSynthesizer>
