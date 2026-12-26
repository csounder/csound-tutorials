<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-nreverb-room.csd: nreverb
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL    | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                               ; On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN | MAX | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X | Y
gkmix     init      .5                              ; Dry/wet mix, 0 to 1
gkrvbtime init      .5                              ; Reverb time, .001 to 20
gkHFDiff  init      .5                              ; High frequency diffusion, 0 to 1
gkingain  init      0                               ; Live Input Gain, 0 to 1
; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                               ; PLAYS FILE AND OUTPUTS GLOBAL VARIABLES
          if gkOnOff=0 then
          turnoff                                   ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
          if gkinput==0 then                        ; IF INPUT 'Drum Loop' IS SELECTED...
gaSigL, gaSigR diskin2   "808loop.wav", 1, 0, 1     ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          else                                      ; OTHERWISE
aSigL     diskin2   "fox.wav", 1, 0, 1              ; the live input
aSigR     =         aSigL
gaSigL    =         aSigL * gkingain                ; SCALE USING 'Input Gain' SLIDER
gaSigR    =         aSigR * gkingain                ; SCALE USING 'Input Gain' SLIDER
          endif                                     ; END OF CONDITIONAL BRANCHING
          endin

          instr     2                               ; REVERB - ALWAYS ON
aRvbL     nreverb   gaSigL*.3, gkrvbtime, gkHFDiff  ; CREATE LEFT CHANNEL REVERB
aRvbR     nreverb   gaSigR*.3, gkrvbtime, gkHFDiff  ; CREATE RIGHT CHANNEL REVERB
          outs      (aRvbL * gkmix * .5) + (gaSigL * (1 - gkmix)), (aRvbR * gkmix * .5) + (gaSigR * (1 - gkmix)) ; MIX SOURCE SIGNAL AND REVERB SIGNAL AT THE OUTPUT AND IMPLEMENT WET/DRY CONTROL USING THE FLTK SLIDER VARIABLE gkmix
          clear     gaSigL, gaSigR                  ; CLEAR GLOBAL AUDIO VARIABLES
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 2 0 36  ; INSTRUMENT 2 PLAYS A HELD NOTE AND KEEPS REALTIME PERFORMANCE GOING FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
