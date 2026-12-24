<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-octave-divider.csd: Octave Divider
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL             | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                ; On/Off
; COUNTERS      MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkdivider init      2                ; Divider, 1 to 400
; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS            MIN   |  MAX | EXP | TYPE |  DISP     | WIDTH | HEIGHT | X | Y
gkToneFilt init      1000            ; Tone Filter, 20 to 20000
gkInputFilt init      300            ; Input High-cut, 20 to 20000
gkdry     init      0.1              ; Dry, 0 to 1
gkwet     init      0.7              ; Wet, 0 to 1
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkinput   init      0
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

          opcode    OctaveDivider, a, akkk
ain, kdivider, kInputFilt, kToneFilt xin
          setksmps  1
krms      rms       ain
kcount    init      0                ; COUNTER USED TO COUNT ZERO CROSSINGS
kout      init      -1               ; INITIAL DISPOSITION OF OUTPUT SIGNAL
ain       butlp     ain, kInputFilt  ; LOWPASS FILTER THE INPUT SIGNAL (TO REMOVE SOME HF OVERTONE MATERIAL)
ain       butlp     ain, kInputFilt  ; LOWPASS FILTER THE INPUT SIGNAL (TO REMOVE SOME HF OVERTONE MATERIAL)
ain       butlp     ain, kInputFilt  ; LOWPASS FILTER THE INPUT SIGNAL (TO REMOVE SOME HF OVERTONE MATERIAL)
ksig      downsamp  ain              ; CREATE A K-RATE VERSION OF THE INPUT AUDIO SIGNAL
ktrig     trigger   ksig, 0, 2       ; IF THE INPUT AUDIO SIGNAL (K-RATE VERSION) CROSSES ZERO IN EITHER DIRECTION, GENERATE A TRIGGER
          if ktrig==1 then           ; IF A TRIGGER HAS BEEN GENERATED...
kcount    wrap      kcount+1, 0, kdivider ; INCREMENT COUNTER BUT WRAPAROUND ACCORDING TO THE NUMBER OF FREQUENCY DIVISIONS REQUIRED
          if kcount=0 then           ; IF WE HAVE COMPLETED A DIVISION BLOCK (I.E. COUNTER HAS JUST WRAPPED AROUND)...
kout      =         (kout=-1?1 : -1)   ; FLIP THE OUTPUT SIGNAL BETWEEN -1 AND 1 (THIS WILL CREATE A SQUARE WAVE)
          endif
          endif
aout      upsamp    kout             ; CREATE A-RATE SIGNAL FROM K-RATE SIGNAL
aout      butlp     aout, kToneFilt  ; FILTER THE OUTPUT TONE
          xout      aout*krms        ; SEND AUDIO BACK TO CALLER INSTRUMENT, SCALE ACCORDING TO THE ENVELOPE FOLLOW OF THE INPUT SIGNAL
          endop
          instr     1
          if gkOnOff==0 then
          turnoff
          endif
          if gkinput==0 then
ain       diskin2   "AndItsAll.wav", 1, 0, 1
; koct rspline  6,9,0.1,0.2   ; simple sine tone
; ain poscil  0.2,cpsoct(koct)  ; simple sine tone
          else
ain       diskin2   "fox.wav", 1, 0, 1 ; the live input
          endif
aout      OctaveDivider ain, gkdivider, gkInputFilt, gkToneFilt
          outall    (aout*gkwet)+(ain*gkdry)
          endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
