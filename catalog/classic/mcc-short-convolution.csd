<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-short-convolution.csd: The Sound Inside a Wooden Mug
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL         | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                       ; On/Off

; VALUE DISPLAY BOXES   WIDTH | HEIGHT | X  |  Y

; SLIDERS                 MIN  |   MAX | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X | Y
gkGain    init      0.3                     ; Gain, 0 to 1
gkMix     init      1                       ; Dry/Wet Mix, 0 to 1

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

; IMPULSE (SOUND) FILES
gifile1L  ftgen     0, 0, 4096, 1, "Wood.wav", 0, 0, 1
gifile1R  ftgen     0, 0, 4096, 1, "Wood.wav", 0, 0, 2
gifile2L  ftgen     0, 0, 4096, 1, "Mug.wav", 0, 0, 1
gifile2R  ftgen     0, 0, 4096, 1, "Mug.wav", 0, 0, 2

          instr     1                       ; GENERATE INPUT AUDIO INDEPENDENTLY OF REVERBERATING INSTRUMENT
          if gkOnOff=0 then                 ; IF ON/OFF SWITCH IS OFF...
          turnoff                           ; TURN THIS INSTRUMENT OFF
          endif                             ; END OF CONDITIONAL BRANCHING
          if gkinput=0 then                 ; IF 'Sound File' IS SELECTED...
gaL, gaR  diskin2   "808loop.wav", 1, 0, 1  ; READ AUDIO FROM SOUND FILE ON HARD DISC
          elseif gkinput=1 then             ; IF 'Live Input' IS SELECTED
gaL       diskin2   "fox.wav", 1, 0, 1      ; the live input
gaR       =         gaL                     ; MONO INPUT THEREFORE ASSIGN RIGHT CHANNEL TO LEFT CHANNEL ALSO
          endif
          endin

          instr     2                       ; CONVOLUTION REVERB INSTRUMENT (ALWAYS ON)
          if gkfile=0 then                  ; IF 'STAIRWELL' IS CHOSEN AS CONVOLUTION FILE...
ifnL      =         gifile1L
ifnR      =         gifile1R
iftlen    =         ftlen(ifnL)
isize     =         iftlen
ar1       dconv     gaL, isize, ifnL
ar2       dconv     gaR, isize, ifnR
          elseif gkfile=1 then              ; IF 'DISH' IS CHOSEN AS CONVOLUTION FILE...
ifnL      =         gifile2L
ifnR      =         gifile2R
iftlen    =         ftlen(ifnL)
isize     =         iftlen
ar1       dconv     gaL, isize, ifnL
ar2       dconv     gaR, isize, ifnR
          endif

aL        ntrpol    gaL, ar1*0.3, gkMix     ; CREATE DRY/WET MIX (LEFT CHANNEL)
aR        ntrpol    gaR, ar2*0.3, gkMix     ; CREATE DRY/WET MIX (RIGHT CHANNEL)
          outs      (aL*gkGain)*.65, (aR*gkGain)*.65 ; SEND AUDIO TO OUTPUTS
gaL       =         0                       ; CLEAR GLOBAL AUDIO SIGNAL FROM INSTR 1 (LEFT CHANNEL)
gaR       =         0                       ; CLEAR GLOBAL AUDIO SIGNAL FROM INSTR 1 (RIGHT CHANNEL)
          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; INSTRUMENT 2 (CONVOLUTION INSTRUMENT) RUNS FOR 1 HOUR (AND KEEPS REAL-TIME PERFORMANCE GOING)
i 1 0 14
</CsScore>
</CsoundSynthesizer>
