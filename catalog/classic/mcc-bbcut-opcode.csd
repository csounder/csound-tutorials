<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bbcut-opcode.csd: bbcut
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL   | WIDTH | HEIGHT | X | Y

; SWITCHES                                      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                           ; On/Off

; COUNTERS      MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gksubdiv  init      8                           ; Sub-division, 1 to 512
gkbarlen  init      2                           ; Bar length, 1 to 16
gkphrase  init      8                           ; Phrase, .1 to 512
gkrepeats init      2                           ; Repeats, 1 to 32
gkstutspd init      4                           ; Stutter speed, 1 to 32
gkstutchnc init      1                          ; Stutter chance, 0 to 1
gkBPM     init      110                         ; BPM, 20 to 500
gkfltdiv  init      1                           ; Filter division, 1 to 16
; SLIDERS                  MIN | MAX | EXP | TYPE | DISP  | WIDTH | HEIGHT | X   | Y
gkDry     init      0.5                         ; Dry signal gain, 0 to 1
gkWet     init      0.5                         ; BB cut signal gain, 0 to 1
gkFltMix  init      0.9                         ; Filter mix, 0 to 1
gkbw      init      0.3                         ; Bandwidth, 0.01 to 10
gkcfmin   init      400                         ; , 50 to 10000
gkcfmax   init      5000                        ; Cutoff frequency, 50 to 10000
gki_h     init      1                           ; Interpolate<=>S&H, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
          if gkOnOff=0 then                     ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                               ; TURN THIS INSTRUMENT OFF
          endif                                 ; END OF CONDITIONAL BRANCHING
inumbar   =         2                           ; NUMBER OF BARS IN THE INPUT SOUND FILE
kBarPS    =         gkBPM/240                   ; DERIVE BARS PER SECOND
kSwitch   changed   gkBPM, gkrepeats, gkphrase, gkstutspd, gkstutchnc, gkbarlen, gksubdiv, gkinput, gkfltdiv ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                     ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                      ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
          if gkinput==1 then                    ; IF 'INPUT' SWITCH IS SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
ifn       =         1                           ; FUNCTION TABLE
aptr      phasor    kBarPS/inumbar              ; CREATE A MOVING PHASE VALUE
ain       tablei    aptr*nsamp(ifn), ifn        ; READ AUDIO FROM TABLE
          else                                  ; IF 'INPUT' SWITCH IS NOT SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
ain       diskin2   "fox.wav", 1, 0, 1          ; the live input
aignore   =         ain
          endif                                 ; END OF 'IF'...'THEN' BRANCHING
; OUTPUT  OPCODE INPUT |   BPM      | SUBDIVISION | BAR_LENGTH | PHRASE_LENGTH | NUM.OF_REPEATS | STUTTER_SPEED | STUTTER_CHANCE
abbcutL   bbcutm    ain, i(gkBPM)/60, i(gksubdiv), i(gkbarlen), i(gkphrase), i(gkrepeats), i(gkstutspd), i(gkstutchnc)
abbcutR   bbcutm    ain, i(gkBPM)/60, i(gksubdiv), i(gkbarlen), i(gkphrase), i(gkrepeats), i(gkstutspd), i(gkstutchnc)
; bbcutm IS THE MONO VERSION OF THE BREAK BEAT CUTTER
; FILTER
kfreq     =         (kBarPS*gkfltdiv)/inumbar   ; FREQUENCY WITH WHICH NEW FILTER CUTOFF VALUES ARE GENERATED ;LEFT CHANNEL
          rireturn                              ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
kcf1h     randomh   gkcfmin, gkcfmax, kfreq     ; SAMPLE AND HOLD RANDOM FREQUENCY VALUES ;LEFT CHANNEL
kcf1i     lineto    kcf1h, 1/kfreq              ; INTERPOLATE VALUES ;LEFT CHANNEL
kcf1      ntrpol    kcf1i, kcf1h, gki_h         ; CROSSFADE BETWEEN INTERPOLATING AND SAMPLE AND HOLD TYPE RANDOM VALUES ;LEFT CHANNEL
abbFltL   reson     abbcutL, kcf1, kcf1*gkbw, 2 ; BAND-PASS FILTER ;LEFT CHANNEL
abbMixL   ntrpol    abbcutL, abbFltL, gkFltMix  ; CROSSFADE BETWEEN UNFILTERED AND FILTER AUDIO SIGNAL ;LEFT CHANNEL
kcf2h     randomh   gkcfmin, gkcfmax, kfreq     ; SAMPLE AND HOLD RANDOM FREQUENCY VALUES ;RIGHT CHANNEL
kcf2i     lineto    kcf2h, 1/kfreq              ; INTERPOLATE VALUES ;RIGHT CHANNEL
kcf2      ntrpol    kcf2i, kcf2h, gki_h         ; CROSSFADE BETWEEN INTERPOLATING AND SAMPLE AND HOLD TYPE RANDOM VALUES ;RIGHT CHANNEL
abbFltR   reson     abbcutR, kcf2, kcf2*gkbw, 2 ; BAND-PASS FILTER ;RIGHT CHANNEL
abbMixR   ntrpol    abbcutR, abbFltR, gkFltMix  ; CROSSFADE BETWEEN UNFILTERED AND FILTER AUDIO SIGNAL ;RIGHT CHANNEL
amixL     sum       ain*gkDry, abbMixL*gkWet    ; SUM AND MIX DRY SIGNAL AND BBCUT SIGNAL (LEFT CHANNEL)
amixR     sum       ain*gkDry, abbMixR*gkWet    ; SUM AND MIX DRY SIGNAL AND BBCUT SIGNAL (RIGHT CHANNEL)
          outs      amixL*.44, amixR*.44        ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; Function_table_number | init_time | table_size | gen_routine | file_path | inskip | format | channel
f 1 0 524289 -1 "loop.wav" 0 4 1

i 1 0 14
</CsScore>
</CsoundSynthesizer>
