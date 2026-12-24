<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-stairwell.csd: The Sound of a Stairwell
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL          | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                      ; On/Off

; VALUE DISPLAY BOXES   WIDTH | HEIGHT | X |  Y

; MIN  | MAX | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X | Y
gkGain    init      0.7                    ; Gain, 0 to 1
gkMix     init      0.17                   ; Dry/Wet Mix, 0 to 1
; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; LABELS MADE INVISIBLE

; BUTTON BANKS         TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      0
gkfile    init      0
; LABELS MADE VISIBLE AGAIN

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1                      ; GENERATE INPUT AUDIO INDEPENDENTLY OF REVERBERATING INSTRUMENT
          if gkOnOff=0 then                ; IF ON/OFF SWITCH IS OFF...
          turnoff                          ; TURN THIS INSTRUMENT OFF
          endif                            ; END OF CONDITIONAL BRANCHING
          if gkinput=0 then                ; IF 'Sound File' IS SELECTED...
gaL, gaR  diskin2   "808loop.wav", 1, 0, 1 ; READ AUDIO FROM SOUND FILE ON HARD DISC
          elseif gkinput=1 then            ; IF 'Live Input' IS SELECTED
gaL       diskin2   "fox.wav", 1, 0, 1     ; the live input
gaR       =         gaL                    ; MONO INPUT THEREFORE ASSIGN RIGHT CHANNEL TO LEFT CHANNEL ALSO
          endif
          endin

          instr     2                      ; CONVOLUTION REVERB INSTRUMENT
kSwitch   changed   gkfile                 ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                ; IF I-RATE VARIABLE IS CHANGED...
          reinit    UPDATE                 ; BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
          endif                            ; END OF CONDITIONAL BRANCHING
UPDATE:                                    ; LABEL
          if gkfile=0 then                 ; IF 'STAIRWELL' IS CHOSEN AS CONVOLUTION FILE...
ar1       pconvolve gaL, "StairwellL.wav"  ; PERFORM CONVOLUTION BETWEEN AUDIO INPUT FROM INSTR 1 AND SOUNDFILE STORED ON DISK (LEFT CHANNEL)
ar2       pconvolve gaR, "StairwellR.wav"  ; PERFORM CONVOLUTION BETWEEN AUDIO INPUT FROM INSTR 1 AND SOUNDFILE STORED ON DISK (RIGHT CHANNEL)
          elseif gkfile=1 then             ; IF 'DISH' IS CHOSEN AS CONVOLUTION FILE...
ar1       pconvolve gaL, "dishL.wav"       ; PERFORM CONVOLUTION BETWEEN AUDIO INPUT FROM INSTR 1 AND SOUNDFILE STORED ON DISK (LEFT CHANNEL)
ar2       pconvolve gaR, "dishR.wav"       ; PERFORM CONVOLUTION BETWEEN AUDIO INPUT FROM INSTR 1 AND SOUNDFILE STORED ON DISK (RIGHT CHANNEL)
          endif                            ; END OF CONDITIONAL BRANCHING
aL        ntrpol    gaL, ar1*0.1, gkMix    ; CREATE DRY/WET MIX (LEFT CHANNEL)
aR        ntrpol    gaR, ar2*0.1, gkMix    ; CREATE DRY/WET MIX (RIGHT CHANNEL)
          outs      aL*gkGain, aR*gkGain   ; SEND AUDIO TO OUTPUTS
gaL       =         0                      ; CLEAR GLOBAL AUDIO SIGNAL FROM INSTR 1 (LEFT CHANNEL)
gaR       =         0                      ; CLEAR GLOBAL AUDIO SIGNAL FROM INSTR 1 (RIGHT CHANNEL)
          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; INSTRUMENT 2 (CONVOLUTION INSTRUMENT) RUNS FOR 1 HOUR (AND KEEPS REAL-TIME PERFORMANCE GOING)
i 1 0 14
</CsScore>
</CsoundSynthesizer>
