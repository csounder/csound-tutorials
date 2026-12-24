<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-two-suns.csd: A Planet with Two Suns
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0                               ; RANDOM NUMBER GENERATORS SEEDED FORM SYSTEM CLOCK. ENSURES A DIFFERENT PLANET AND A DIFFERENT GALAXY EACH TIME THE EXAMPLE IS RUN.
giPlanetSize init      100                          ; BASIC SIZE FOR PLANET
giPanelWidth init      500                          ; WIDTH OF PANEL FOR PLANET VISUALISATION
giPanelHeight init      500                         ; HEIGHT OF PANEL FOR PLANET VISUALISATION
; FLTK INTERFACE CODE
; LABEL                        |     WIDTH     |    HEIGHT     | X | Y

; CREATE A STAR BACKGROUND (DISABLE OR LIMIT THE NUMBER OF STARS ON LOW POWERED MACHINES)
icount    =         1                               ; COUNTER USED IN THE STAR CREATION PROCESS
instars   =         100                             ; NUMBER OF STARS
loop:                                               ; LOOP BACK TO HERE EACH TIME A NEW STAR IS BORN
ix        random    0, giPanelWidth-2               ; RANDOM X POSITION
iy        random    0, giPanelWidth-2               ; RANDOM Y POSITION
; TYPE | FONT |   SIZE       | WIDTH | HEIGHT |  X  |  Y

          loop_le   icount, 1, instars, loop        ; LOOPING PROCESS TO CREATE MANY RANDOMLY PLACED AND SIZED STARS FROM A FEW LINES OF CODE
; CREATE THE PLANET
; TYPE | FONT | SIZE |     WIDTH     |     HEIGHT       | X  | Y
ired      random    0, 255.999                      ; RANDOM COLOURS FOR PLANET...
igreen    random    0, 255.999                      ; ...
iblue     random    0, 255.999                      ; ...

; LABEL      | WIDTH | HEIGHT | X | Y
; SWITCHES                                            ON | OFF | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE | INS | STARTTIM | IDUR
gkreset   init      0                               ; Reset Orbit
; VALUE DISPLAY BOXES   WIDTH | HEIGHT | X |  Y

; VALUE INPUT BOXES   MIN | MAX | STEP   | TYPE | WIDTH | HEIGHT | X  | Y

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; BUTTON BANKS      TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkSonificationMode init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SLIDERS         MIN  |   MAX | EXP | TYPE |  DISP        | WIDTH | HEIGHT | X | Y
gkmass1   init      0.1                             ; Mass 1 (k-rate), 0.001 to 10
gkmass2   init      0.7                             ; Mass 2 (k-rate), 0.001 to 10
gksep     init      0.5                             ; Separation (k-rate), 0.001 to 10
gkdelta   init      0.2                             ; Delta (i-rate), 0 to 1
gkx       init      -0.5                            ; Init. Coord. X (i-rate), -1 to 1
gky       init      0.3                             ; Init. Coord. Y (i-rate), -1 to 1
gkz       init      -0.1                            ; Init. Coord. Z (i-rate), -1 to 1
gkvx      init      -0.69                           ; Init. Vector X (i-rate), -1 to 1
gkvy      init      0.5                             ; Init. Vector Y (i-rate), -1 to 1
gkvz      init      0.22                            ; Init. Vector Z (i-rate), -1 to 1
gkfric    init      0                               ; Friction (i-rate), 0 to 4
gkScalDisp init      5                              ; Scale Display/Data Sonification, 1 to 100
gkamp     init      0.1                             ; Sonification Amplitude, 0 to 1
gkUpdateRate init      40                           ; Display Update Rate, 2 to 100

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

gisine    ftgen     0, 0, 4097, 10, 1               ; A SINE WAVE
          instr     1
ktrig     changed   gkdelta, gkvx, gkvy, gkvz, gkfric, gkx, gky, gkz, gkreset ; SENSE CHANGES IN SLIDERS THAT CONTROL I-TIME INPUT ARGUMENTS
          if ktrig==1 then                          ; IF A 'CHANGED' TRIGGER HAS BEEN SENSED
          reinit    UPDATE_PLANET                   ; BEGIN A REINITIALISATION PASS
          endif                                     ; END OF CONDITIONAL BRANCH
UPDATE_PLANET:                                      ; LABEL CALLED 'UPDATE_PLANET'. REINITIALISATION BEGINS FROM HERE
gkreset   init      0
idelta    =         (i(gkdelta)^6)*(1-0.00001) + 0.00001 ; CREATE idelta VALUE FROM 0 - 1 INPUT VALUE (THIS IS DONE IN THIS WAY DUE TO PROBLEMS WITH EXPONENTIALLY SCALED FLTK VALUATORS WITH VERY LOW MINIMUM VALUES)
ax, ay, az planet    gkmass1, gkmass2, gksep, i(gkx), i(gky), i(gkz), i(gkvx), i(gkvy), i(gkvz), idelta, i(gkfric) ; ] [, iskip]
          rireturn                                  ; RETURN FROM REINITIALISATION
kx        downsamp  ax                              ; CREATE K-RATE VERSION OF OUTPUT X COORD
ky        downsamp  ay                              ; CREATE K-RATE VERSION OF OUTPUT Y COORD
kz        downsamp  az                              ; CREATE K-RATE VERSION OF OUTPUT Z COORD
; MOVE AND RESIZE THE FLTK 'PLANET'
kmetro    metro     gkUpdateRate                    ; METRONOME THAT TRIGGERS UPDATING OF THE FLTK 'PLANET'
kx        =         (kx+(gkScalDisp/2))/gkScalDisp  ; RESCALE X - COORD
ky        =         (ky+(gkScalDisp/2))/gkScalDisp  ; RESCALE Y - COORD
kz        =         (kz+(gkScalDisp/2))/gkScalDisp  ; RESCALE Z - COORD
          if kmetro=1 then                          ; IF A METRONOME IMPULSE IS RECEIVED...
          reinit    UPDATE                          ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif                                     ; END OF CONDITIONAL BRANCH
UPDATE:                                             ; A LABEL. REINITIALISATION TO RESET THE WIDGET POSITION BEGINS FROM HERE.
iPlanetSize =         i(kz)*giPlanetSize            ; PLANET SIZE RESCALED ACCORDING TO DISTANCE (z-plane) VALUE

itextsize limit     iPlanetSize, 0.0001, 800

          rireturn                                  ; RETURN FROM REINITIALISATION PASS

          if gkSonificationMode==0 then
; DATA-SONIFICATION
kdelx     delayk    kx, 0.2                         ;
kdely     delayk    ky, 0.2                         ;
kdelz     delayk    kz, 0.2                         ;
kchngx    =         abs(kx-kdelx)                   ;
kchngy    =         abs(ky-kdely)                   ;
kchngz    =         abs(kz-kdelz)                   ;
kamp      limit     kchngx+kchngy+kchngz, gkamp/10, gkamp ;
kporttime linseg    0, 0.001, 0.1                   ;
kamp      portk     kamp, kporttime                 ;
aamp      interp    kamp                            ;
kcps      =         cpsoct( ((kx-0.5) * 2) + 8)     ;
kcar      =         1                               ;
kmod      =         1+(ky*6)                        ;
kndx      =         (kz^3)*6                        ;
ifn       =         gisine                          ;
asig      foscili   aamp, kcps, kcar, kmod, kndx, ifn ; [, iphs] ;
          outall    asig*8.5                        ;
          else
; DIRECT SONIFICATION
asig      clip      (ax*ay*az)*gkamp, 0, 0dbfs      ; CLIP OUT OF RANGE AUDIO TO PROTECT BLOWN SPEAKERS AND EARS
          outall    asig*8.5                        ;
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
