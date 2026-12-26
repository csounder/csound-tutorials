<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-envelope-releases.csd: linsegr and expsegr
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; DISPLAY FLTK VALUES   WIDTH | HEIGHT | X  | Y

; KNOBS       MIN | MAX | EXP|  TYPE |  DISP    | WIDTH | X | Y
gkIniLev  init      0                                           ; Ini level, 0 to 1
gkAttTim  init      0.3                                         ; Attack time, 0.001 to 8
gkAttLev  init      1                                           ; Attack level, 0 to 1
gkDecTim  init      0.3                                         ; Decay time, 0.001 to 8
gkSusLev  init      0.5                                         ; Sustain level, 0 to 1
gkRelTim  init      2                                           ; Release time, 0.001 to 8
gkRelLev  init      0                                           ; Release level, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X   | Y  | OPCODE | INS | STARTTIM | DUR
gkEnvType init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; INITIALISE VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                   WIDTH | HEIGHT | X | Y

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giwave    ftgen     0, 0, 4096, 10, 1, 1/4, 1/9, 1/16, 1/25, 1/36, 1/49, 1/64, 1/81 ; A RICH WAVEFORM
          instr     1                                           ; SIMPLE INSTRUMENT ACTIVATED VIA A CONNECTED MIDI KEYBOARD
icps      =         cpsmidinn(p4)                               ; READ IN MIDI NOTE NUMBER AND CONVERT TO CYCLES PER SECOND VALUE
iamp      =         0.2*p5/127                                  ; READ IN MIDI VELOCITY. RESCALE TO THE RANGE 0 - 0.2
aLinEnv   linsegr   i(gkIniLev), i(gkAttTim), i(gkAttLev), i(gkDecTim), i(gkSusLev), i(gkRelTim), i(gkRelLev)
aExpEnv   expsegr   i(gkIniLev)+0.001, i(gkAttTim), i(gkAttLev)+0.001, i(gkDecTim), i(gkSusLev)+0.001, i(gkRelTim), i(gkRelLev)+0.001 ; BREAK POINT VALUES OF ZERO ARE NOT PERMITTED WITH expsegr SO AN OFFSET IS ADDED TO EACH VALUE IN CASE ITS CORRESPONDING FLTK KNOB IS SET TO ZERO
          if gkEnvType=0 then                                   ; IF linsegr TYPE IS CHOSEN FROM THE FLTK BUTTON BANK...
aenv      =         aLinEnv                                     ; ...aenv ADOPTS THE SHAPE OF ENVELOPE aLinEnv
          else                                                  ; OTHERWISE (I.E. expsegr TYPE HAS BEEN CHOSEN)
aenv      =         aExpEnv                                     ; ...aenv ADOPTS THE SHAPE OF ENVELOPE aExpEnv
          endif                                                 ; END OF CONDITIONAL BRANCH
; OUTPUT OPCODE AMPLITUDE | FREQUENCY | FUNCTION_TABLE
asig      poscil    iamp*aenv, icps, giwave
          outall    asig*3                                      ; SEND AUDIO OUTPUT OF OSCILLATOR TO THE OUTPUT
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
