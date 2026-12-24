<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gated-freeverb.csd: Gated Reverb
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; NOTE: compress OPCODE EXPECTS AMPLITUDE VALUES IN THE RANGE -32768 TO 32767 SO DON'T USE 0dbfs=1
; FLTK INTERFACE CODE
; LABEL          | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                     ; On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN |  MAX | EXP | TYPE | DISP         | WIDTH | HEIGHT | X | Y
gkRoomSize init      .9                                   ; Room Size, 0 to 1
gkHFDamp  init      .2                                    ; High Frequency Damping, 0 to 1
gkmix     init      0.75                                  ; Dry/Wet Mix, 0 to 1
gkgatethresh init      50                                 ; Gate Threshold, 0 to 90
gkgaterelease init      0.001                             ; Gate Release Time, 0.001 to 0.5
gkingain  init      0                                     ; Live Input Gain, 0 to 1
gkamp     init      0.5                                   ; Amplitude, 0 to 1
; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                                     ; PLAYS FILE AND OUTPUTS GLOBAL VARIABLES
          if gkOnOff=0 then
          turnoff                                         ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
          if gkinput==0 then                              ; IF INPUT 'Drum Loop' IS SELECTED...
gaSigL, gaSigR diskin2   "808loop.wav", 1, 0, 1           ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                                            ; OTHERWISE
aSigL     diskin2   "fox.wav", 1, 0, 1                    ; the live input
aSigR     =         aSigL
gaSigL    =         aSigL * gkingain                      ; SCALE USING 'Input Gain' SLIDER
gaSigR    =         aSigR * gkingain                      ; SCALE USING 'Input Gain' SLIDER
          endif                                           ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                                     ; REVERB - ALWAYS ON
; REVERB
          denorm    gaSigL, gaSigR                        ; DENORMALIZE BOTH CHANNELS OF AUDIO SIGNAL
arvbL, arvbR freeverb  gaSigL, gaSigR, gkRoomSize, gkHFDamp
          rireturn                                        ; RETURN TO PERFORMANCE TIME PASSES
; COMPRESSOR  aasig, acsig, kthresh, kloknee, khiknee, kratio, katt, krel, ilook
acompL    compress  arvbL, arvbL, 0, 40, 60, 10, 0.1, 0.5, 0.02 ; COMPRESS REVERB SIGNAL
acompR    compress  arvbR, arvbR, 0, 40, 60, 10, 0.1, 0.5, 0.02 ; COMPRESS REVERB SIGNAL
acompL    =         acompL * 8                            ; COMPENSATE FOR GAIN LOSS AS A RESULT OF COMPRESSION
acompR    =         acompR * 8                            ; COMPENSATE FOR GAIN LOSS AS A RESULT OF COMPRESSION
; NOISE GATE
aMix      sum       gaSigL*0.5, gaSigR*0.5                ; CREATE A MIX OF BOTH CHANNELS OF THE INPUT SIGNAL
acomp     compress  aMix, aMix, 0, 40, 60, 100, 0.01, 0.1, 0.02 ; COMPRESS DRY SIGNAL
acomp     =         acomp * 20                            ; GAIN COMPENSATION
krms      rms       acomp                                 ; SCAN THE RMS *ROOT MEAN SQUARE) VALUE OF THE AUDIO
kdb       =         dbamp(krms)                           ; CONVERT RMS TO A DECIBEL VALUE
kgate     =         (kdb>gkgatethresh?1 : 0)                ; DEFINE GATE AS 'OPEN' (1) OR 'CLOSED' (2) ACCORDING TO DECIBEL LEVEL IN REFERENECE TO GATE THRESHOLD DEFINE BY ON SCREEN SLIDER
agate     interp    kgate                                 ; COVERT GATE SIGNAL TO A-RATE WITH INTERPOLATION
agate     follow2   agate, 0.001, gkgaterelease           ; SMOOTH GATE OPENING AND CLOSING USING follow2. NOTE THAT WE CAN DEFINE SEPARATE OPEN AND CLOSE TIMES
agatedL   =         acompL * agate                        ; APPLY GATE DYNAMIC CONTROL TO REVERB SOUND (LEFT CHANNEL)
agatedR   =         acompR * agate                        ; APPLY GATE DYNAMIC CONTROL TO REVERB SOUND (RIGHT CHANNEL)
; WET/DRY MIXER
amixL     ntrpol    gaSigL, agatedL, gkmix                ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
amixR     ntrpol    gaSigR, agatedR, gkmix                ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
          outs      (amixL*gkamp)*6.8, (amixR*gkamp)*6.8  ; SEND AUDIO TO OUTPUTS. SCALE AMPLITUDE WITH AMPLITUDE SLIDER
          clear     gaSigL, gaSigR                        ; CLEAR GLOBAL AUDIO VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 2 0 36  ; INSTRUMENT 2 (GATED REVERB INSTRUMENT) PLAYS A HELD NOTE AND KEEPS REALTIME PERFORMANCE GOING FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
