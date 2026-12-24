<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-shift-in-the-loop.csd: A Pitch Shifter in the Loop
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL                                         | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                         ; Input On/Off

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X  |  Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
gkPSmethod init      0

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE_DISPLAY_BOXES     WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN |  MAX | EXP | TYPE |      DISP    | WIDTH | HEIGHT | X | Y
gkdlt     init      0.31                      ; Delay Time (sec), 0.001 to 5
gkmix     init      0.7                       ; Dry/Wet Mix, 0 to 1
gkfeedamt init      0.8                       ; Feedback Amount, 0 to 0.99
gkamp     init      0.7                       ; Output Amplitude Rescaling, 0 to 1
gkporttime init      0.3                      ; Portamento Time, 0 to 2
gkPS      init      2                         ; Pitch Shift (semitones), -12 to 12
gkingain  init      0                         ; Live Input Gain, 0 to 1

; SET_INITIAL_VALUES  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          instr     1                         ; PLAYS FILE
          if gkOnOff=0 then                   ; IF ON/OFF SWITCH IS OFF...
          turnoff                             ; ...TURN THIS INSTRUMENT OFF
          endif                               ; END OF CONDITIONAL BRANCH
          if gkinput==0 then                  ; IF INPUT 'Sample' IS SELECTED...
gasig     diskin2   "AndItsAll.wav", 1, 0, 1  ; GENERATE 1 AUDIO SIGNAL FROM A MONO SOUND FILE (NOTE THE USE OF A GLOBAL VARIABLE)
          else                                ; OTHERWISE
asig      diskin2   "fox.wav", 1, 0, 1        ; the live input
gasig     =         asig * gkingain           ; SCALE AMPLITUDE USING 'Input Gain' SLIDER
          endif                               ; END OF CONDITIONAL BRANCH
          endin

          instr     2                         ; DELAY INSTRUMENT
kporttime linseg    0, 0.001, 1               ; USE OF AN ENVELOPE VALUE THAT QUICKLY RAMPS UP FROM ZERO TO 1. THIS PREVENTS VARIABLES GLIDING TO THEIR REQUIRED VALUES EACH TIME THE INSTRUMENT IS STARTED.
kporttime =         kporttime*gkporttime      ; SCALE PORTAMENTO FUNCTION WITH FLTK SLIDER VALUE
kdlt      portk     gkdlt, kporttime          ; PORTAMENTO IS APPLIED TO THE VARIABLE 'gkdlt'. A NEW VARIABLE 'kdlt' IS CREATED.
adlt      interp    kdlt                      ; A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'
abuffer   delayr    5                         ; CREATE A DELAY BUFFER OF 5 SECONDS DURATION (EQUIVALENT TO THE MAXIMUM DELAY TIME POSSIBLE USING THIS EXAMPLE)
adelsig   deltap3   adlt                      ; TAP THE DELAY LINE AT gkdlt SECONDS

          if gkPSmethod==0 then
fsig1     pvsanal   adelsig, 2048, 512, 2048, 1 ; CONVERT DELAY TAP TO FSIG
fsig2     pvscale   fsig1, semitone(gkPS)     ; PITCH SHIFT FSIG
adelsig   pvsynth   fsig2                     ; CONVERT FSIG BACK INTO AN AUDIO SIGNAL
          elseif gkPSmethod==1 then
ihalfsine ftgenonce 0, 0, 1025, 9, 0.5, 1, 0  ; HALF SINE WINDOW FUNCTION USED FOR AMPLITUDE ENVELOPING
aphase1   phasor    -(semitone(gkPS)-1)/0.05
aphase2   phasor    -(semitone(gkPS)-1)/0.05, 0.5
agate1    tablei    aphase1, ihalfsine, 1, 0, 1
agate2    tablei    aphase2, ihalfsine, 1, 0, 1
adelsig1  vdelay    adelsig, aphase1*0.05*1000, 0.05*1000
aGatedSig1 =         adelsig1 * agate1
adelsig2  vdelay    adelsig, aphase2*0.05*1000, 0.05*1000
aGatedSig2 =         adelsig2 * agate2
adelsig   =         (aGatedSig1+aGatedSig2)/2
          else
fsig1     pvsanal   adelsig, 2048, 512, 2048, 1 ; CONVERT DELAY TAP TO FSIG
fsig2     pvscale   fsig1, semitone(gkPS), 1  ; PITCH SHIFT FSIG
adelsig   pvsynth   fsig2                     ; CONVERT FSIG BACK INTO AN AUDIO SIGNAL
          endif

          delayw    gasig + (adelsig * gkfeedamt) ; WRITE AUDIO SOURCE AND FEEDBACK SIGNAL INTO THE BEGINNING OF THE BUFFER
aMix      ntrpol    gasig, adelsig, gkmix     ; CREATE WET/DRY MIX FOR LEFT CHANNEL
          outall    aMix*gkamp                ; CREATE A MIX BETWEEN THE WET AND THE DRY SIGNALS AT THE OUTPUT
          clear     gasig                     ; CLEAR THE GLOBAL AUDIO SEND VARIABLES
          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; INSTRUMENT 2 PLAYS FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
