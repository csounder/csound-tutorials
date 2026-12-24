<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-follow-the-drums.csd: The Drums Move the Filter
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL    | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                             ; On/Off

; WIDTH | HEIGHT | X | Y

; MIN   |  MAX   | EXP | TYPE |  DISP       | WIDTH | HEIGHT | X |  Y
gkatt     init      0.001                         ; Envelope Follow Attack, 0.001 to 0.5
gkrel     init      0.2                           ; Envelope Follow Release, 0.001 to 0.5
gksensitivity init      10000                     ; Envelope Follow Sensitivity (Hz.), 1 to 20000
gkoffset  init      100                           ; Filter Cutoff Offset (Hz.), 20 to 15000
gkres     init      0.5                           ; Filter Resonance, 0 to 1
gkspeed   init      0.5                           ; File Playback Speed, 0.125 to 2
gkmix     init      1                             ; Filter Dry/Wet Mix, 0 to 1
gkamp     init      1                             ; Output Gain, 0 to 2
gkingain  init      0                             ; Live Input Gain, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
          if gkOnOff=0 then
          turnoff                                 ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif
          if gkinput=0 then                       ; IF INPUT SWITCH IS SET TO 'LIVE INPUT' THEN...
aL        diskin2   "fox.wav", 1, 0, 1            ; the live input
aR        =         aL
aL        =         aL * gkingain                 ; SCALE LIVE INPUT WITH FLTK SLIDER
aR        =         aR * gkingain                 ; SCALE LIVE INPUT WITH FLTK SLIDER
          elseif gkinput=1 then                   ; OR ELSE IF INPUT SWITCH IS SET TO 'SOUND FILE' THEN...
; OUTPUT  OPCODE  FILE_PATH |  SPEED  | INSKIP | LOOPING_0=OFF/1=ON
aL        diskin2   "loop.wav", gkspeed, 0, 1     ; CREATE AN AUDIO SIGNAL
aR        =         aL                            ; ASSIGN RIGHT CHANNEL TO BE THE SAME AS THE LEFT CHANNEL SIGNAL
          endif                                   ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.02                ; FUNCTION THAT RAMPS UP QUICKLY FROM ZERO AND LEVELS OFF AT 0.02
koffset   portk     gkoffset, kporttime           ; APPLY PORTAMENTO SMOOTHING TO FLTK SLIDER VARIABLE koffset
; LEFT CHANNEL
afollowL  follow2   aL, gkatt, gkrel              ; CREATE AN ENVELOPE FOLLOWING SIGNAL FROM THE AUDIO SIGNAL
acfL      limit     (afollowL*gksensitivity)+koffset, 20, sr/2 ; LIMIT FILTER CUTOFF FREQUENCY VARIABLE TO PREVENT VALUES BEYOND THE NYQUIST FREQUENCY BEING ATTEMPTED
afiltL    moogvcf2  aL, acfL, gkres               ; FILTER THE AUDIO SIGNAL USING THE moogvcf2 RESONANT LOWPASS FILTER
amixL     ntrpol    aL, afiltL, gkmix             ; CREATE A DRY/WET MIX BETWEEN THE ORIGINAL SIGNAL AND THE FILTERED SIGNAL
; RIGHT CHANNEL
afollowR  follow2   aR, gkatt, gkrel              ; CREATE AN ENVELOPE FOLLOWING SIGNAL FROM THE AUDIO SIGNAL
acfR      limit     (afollowR*gksensitivity)+koffset, 20, sr/2 ; LIMIT FILTER CUTOFF FREQUENCY VARIABLE TO PREVENT VALUES BEYOND THE NYQUIST FREQUENCY BEING ATTEMPTED
afiltR    moogvcf2  aR, acfR, gkres               ; FILTER THE AUDIO SIGNAL USING THE moogvcf2 RESONANT LOWPASS FILTER
amixR     ntrpol    aR, afiltR, gkmix             ; CREATE A DRY/WET MIX BETWEEN THE ORIGINAL SIGNAL AND THE FILTERED SIGNAL
          outs      amixL * gkamp, amixR * gkamp  ; SEND DRY/WET MIX TO THE SPEAKERS - RESCALE WITH GAIN CONTROL
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
