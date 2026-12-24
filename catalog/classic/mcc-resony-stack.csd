<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-resony-stack.csd: resony: A Stack of Resonators
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL    | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                           ; On (FLTK) / Off (MIDI)

; VALUE DISPLAY BOXES   LABEL     | WIDTH | HEIGHT | X | Y

; COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT |  X  | Y | OPCODE | INS | STARTTIM | IDUR
gkscl     init      1                           ; Scaling Mode, 0 to 2
gkskip    init      0                           ; Initialisation 0-On 1-Off, 0 to 1
gknum     init      10                          ; Number of Filters, 1 to 80
gksep2    init      12                          ; Semitones, -48 to 48
; SLIDERS                    MIN | MAX | EXP | TYPE |  DISP | WIDTH | HEIGHT | X   | Y
gkbf      init      1000                        ; Base Frequency, 20 to 20000
gkbw      init      30                          ; Bandwidth, .01 to 10000
gkgain    init      1                           ; Output Gain, 0.0001 to 5
gksep     init      1                           ; Separation (ignored in 'hertz' mode), -11 to 11
; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gksepmode init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; TEXT BOXES                ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
; A UDO IS CREATED WHICH ENCAPSULATES THE MODIFICATIONS TO THE resony OPCODE DISCUSSED IN THIS EXAMPLE
          opcode    resony2, a, akkikiii
ain, kbf, kbw, inum, ksep, isepmode, iscl, iskip xin
; IF 'Octaves (Total)' MODE SELECTED...
          if isepmode==0 then
irescale  divz      inum, inum-1, 1             ; PREVENT ERROR IS NUMBER OF FILTERS = ZERO
ksep      =         ksep * irescale             ; RESCALE SEPARATION
; IF 'Hertz' MODE SELECTED...
          elseif isepmode==1 then
inum      =         inum + 1
ksep      =         inum
; IF 'Octaves (Adjacent)' MODE SELECTED...
          elseif isepmode==2 then
irescale  divz      inum, inum-1, 1             ; PREVENT ERROR IS NUMBER OF FILTERS = ZERO
ksep      =         ksep * irescale             ; RESCALE SEPARATION
ksep      =         ksep * (inum-1)             ; RESCALE SEPARATION INTERVAL ACCORDING TO THE NUMBER OF FILTERS CHOSEN
isepmode  =         0
          endif
aout      resony    ain, kbf, kbw, inum, ksep, isepmode, iscl, iskip
          xout      aout
          endop

          instr     1
kporttime linseg    0, 0.001, 0.005, 1, 0.005   ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
iMIDIActiveValue =         1                    ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)            ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220) ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
kMIDIflag init      iMIDIflag
          if gkOnOff=0&&kMIDIflag=0 then        ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                               ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                 ; END OF THIS CONDITIONAL BRANCH
          if kMIDIflag=1 then                   ; IF THIS IS A MIDI ACTIVATED NOTE...
kbf       =         icps                        ; MAP MIDI NOTE VALUE TO BASE FREQUENCY
          else                                  ; OTHERWISE...
kbf       portk     gkbf, kporttime             ; SMOOTH MOVEMENT OF SLIDER VARIABLE TO CREATE BASE FREQUENCY
          endif                                 ; END OF THIS CONDITIONAL BRANCH
ksep      portk     gksep, kporttime            ; SMOOTH MOVEMENT OF SLIDER VARIABLE
; OUTPUTS OPCODE FILE           | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
asigL, asigR diskin2   "Seashore.wav", 1, 0, 1  ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
kSwitch   changed   gkscl, gkskip, gknum, gksepmode ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                     ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                       ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
isepmode  init      i(gksepmode)
inum      init      i(gknum)
iscl      init      i(gkscl)
iskip     init      i(gkskip)
; CALL resony2 UDO
aresL     resony2   asigL, kbf, gkbw, inum, ksep, isepmode, iscl, iskip
aresR     resony2   asigR, kbf, gkbw, inum, ksep, isepmode, iscl, iskip
          rireturn                              ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      aresL * gkgain, aresR * gkgain ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkgain
          endin

          instr     UpdateWidgets
ktrig1    changed   gksep
ktrig2    changed   gksep2
          endin
</CsInstruments>
<CsScore>
i "UpdateWidgets" 0 36  ; UPDATE SEPARATION DISPLAY BOX
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
