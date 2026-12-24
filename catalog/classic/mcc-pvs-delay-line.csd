<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-delay-line.csd: A Delay Line for Spectra
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giMaxDelay =         4                                         ; MAXIMUM DELAY TIME

; FLTK INTERFACE CODE

; LABEL        | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                          ; Input On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN   |       MAX      | EXP | TYPE |       DISP    | WIDTH | HEIGHT | X | Y
gkdlt     init      .5                                         ; Delay Time (sec), 0.001 to giMaxDelay-0.01
gkmix     init      0.5                                        ; Dry/Wet Mix, 0 to 1
gkfeedamt init      0.7                                        ; Feedback Ratio, 0 to 1
gkamp     init      0.7                                        ; Output Amplitude Rescaling, 0 to 1
gkingain  init      0                                          ; Live Input Gain, 0 to 1

; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          opcode    pvsdelay, a, akkiiiii
ain, kDlyTim, kFBamt, iMaxDelay, iFFTsize, ioverlap, iwinsize, iwintype xin
f_FB      pvsinit   iFFTsize, ioverlap, iwinsize, iwintype, 0  ; INITIALISE FEEDBACK FSIG
f_Dry     pvsanal   ain, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1. OUTPUT AN F-SIGNAL.
f_Mix     pvsmix    f_Dry, f_FB                                ; MIX AUDIO INPUT WITH FEEDBACK SIGNAL
ibuffer, ktime pvsbuffer f_Mix, iMaxDelay                      ; BUFFER FSIG
khandle   init      ibuffer                                    ; INITIALISE HANDLE TO BUFFER
kread     =         ktime-kDlyTim                              ; READ POINTER LAGS BEHIND WRITE POINTER BY gkdlt SECONDS
f_Delay   pvsbufread kread, khandle                            ; READ BUFFER
f_FB      pvsgain   f_Delay, kFBamt                            ; CREATE FEEDBACK F-SIGNAL FOR NEXT PASS
aresyn    pvsynth   f_Delay                                    ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          xout      aresyn                                     ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1                                          ; PLAYS FILE
          if gkOnOff=0 then                                    ; SENSE FLTK ON/OFF SWITCH
          turnoff                                              ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
          if gkinput==0 then                                   ; IF INPUT '808loop.wav' IS SELECTED...
gasigL, gasigR diskin2   "808loop.wav", 1, 0, 1                ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                                                 ; OTHERWISE
asigL     diskin2   "fox.wav", 1, 0, 1                         ; the live input
asigR     =         asigL
gasigL    =         asigL * gkingain                           ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * gkingain                           ; SCALE USING 'Input Gain' SLIDER
          endif                                                ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                                          ; DELAY INSTRUMENT
; fft attributes
iFFTsize  =         512
ioverlap  =         256
iwinsize  =         1024
iwintype  =         1
; send input audio to pvs_delay udo
aDlyL     pvsdelay  gasigL, gkdlt, gkfeedamt, giMaxDelay, iFFTsize, ioverlap, iwinsize, iwintype ;
aDlyR     pvsdelay  gasigR, gkdlt, gkfeedamt, giMaxDelay, iFFTsize, ioverlap, iwinsize, iwintype
; create a wet/dry mix
amixL     ntrpol    gasigL, aDlyL, gkmix
amixR     ntrpol    gasigR, aDlyR, gkmix
          outs      (amixL*gkamp)*2.2, (amixR*gkamp)*2.2

          clear     gasigL, gasigR                             ; CLEAR THE GLOBAL AUDIO SEND VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 2 0 -1  ; INSTRUMENT 2 (DELAY INSTRUMENT) PLAYS A HELD NOTE

i 1 0 14
</CsScore>
</CsoundSynthesizer>
