<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-arp.csd: Pick One Bin
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL    | WIDTH | HEIGHT | X | Y

; SWITCHES                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                             ; On/Off

; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN   | MAX | EXP | TYPE |    DISP   | WIDTH | HEIGHT | X  | Y
gkdepth   init      .95                           ; Depth, 0 to 1
gkgain    init      1                             ; Gain, 0 to 20
gkLFOdepth init      .1                           ; LFO Depth, 0 to .5
gkLFOoffset init      0.11                        ; LFO Offset, 0 to 1
gkLFOspeed init      0.17                         ; LFO Speed, .001 to 2000
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkLFOfn   init      1
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     1, 0, 65536, 10, 1            ; SINE WAVE
gitri     ftgen     2, 0, 65536, 7, 0, 16384, 1, 32768, -1, 16384, 0 ; TRIANGLE WAVE
girampdn  ftgen     3, 0, 65536, 7, 1, 65536, -1  ; RAMP DOWN
girampup  ftgen     4, 0, 65536, 7, -1, 65536, 1  ; RAMP UP
gisquare  ftgen     5, 0, 65536, 7, 1, 32768, 1, 0, -1, 32768, -1 ; SQUARE
          instr     1                             ; (ALWAYS ON - SEE SCORE) PLAYS FILE AND SENSES FADER MOVEMENT AND RESTARTS INSTR 2 FOR I-RATE CONTROLLERS
          if gkOnOff=0 then                       ; IF On/Off SWITCH IS SET TO 'Off'
          turnoff                                 ; TURN THIS INSTRUMENT
          endif                                   ; END OF CONDITIONAL BRANCHING
          if gkinput=0 then                       ; IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
aL        diskin2   "AndItsAll.wav", 1, 0, 1      ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
aR        =         aL
          elseif gkinput=1 then                   ; IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
aL        diskin2   "loop.wav", 1, 0, 1           ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
aR        =         aL                            ; MONO INPUT FILE SO DUPLICATE AUDIO IN RIGHT CHANNEL
          else                                    ; IF 'INPUT' SWITCH IS NOT SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
aL, aR    diskin2   "Songpan.wav", 1, 0, 1        ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          endif                                   ; END OF 'IF'...'THEN' BRANCHING
fsig1L    pvsanal   aL, 1024, 256, 1024, 1        ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1
fsig1R    pvsanal   aR, 1024, 256, 1024, 1        ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1
kSwitch   changed   gkLFOfn                       ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                       ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                         ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                                   ; END OF CONDITIONAL BRANCHING
START:                                            ; LABEL
          if gkLFOfn<=4 then
kbin      oscili    gkLFOdepth, gkLFOspeed, i(gkLFOfn)+1
          elseif gkLFOfn=5 then
kbin      randomh   -gkLFOdepth, gkLFOdepth, gkLFOspeed
          endif
kbin      =         kbin + gkLFOoffset
kbin      limit     kbin, 0, 1
          rireturn                                ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
fsig2L    pvsarp    fsig1L, kbin, gkdepth, gkgain
fsig2R    pvsarp    fsig1R, kbin, gkdepth, gkgain
aresynL   pvsynth   fsig2L                        ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
aresynR   pvsynth   fsig2R                        ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          outs      aresynL*2.3, aresynR*2.3      ; SEND THE RESCALED, RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTRUMENT 1 PLAYS FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
