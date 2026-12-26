<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gendy-three.csd: Three Kinds of GENDYN
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                 | WIDTH | HEIGHT | X | Y

; BUTTONS     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                 ; On/Off(MIDI)

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                MIN |  MAX | EXP | TYPE |  DISP    | WIDTH | HEIGHT | X   | Y
gkamp     init      0.3               ; Amplitude, 0 to 1
gkadpar   init      0.0001            ; Amplitude distortion parameter, 0.0001 to 1
gkddpar   init      0.0001            ; Duration distortion parameter, 0.0001 to 1
gkminfreq init      230               ; Minimum frequency, 20 to 20000
gkmaxfreq init      330               ; Maximum frequency, 20 to 20000
gkampscl  init      0.3               ; Amplitude scaling, 0 to 1
gkdurscl  init      0.4               ; Duration scaling, 0 to 1
; COUNTERS             MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkinitcps init      12                ; Initial CPS, 1 to 2000
gknum     init      12                ; Number of Points, 1 to 2000
gkcurveup init      0                 ; Curve Up (gendyx), 0 to 2
gkcurvedown init      0               ; Curve Down (gendyx), 0 to 2
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkopcode  init      0
gkampdist init      0
gkdurdist init      0
gkMnoSt   init      1
; GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
          instr     1
iMIDIActiveValue =         1          ; IF MIDI ACTIVATED
iMIDIflag =         0                 ; IF FLTK ACTIVATED
iMIDIflag =         iMIDIActiveValue  ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
          if iMIDIflag==1 then
icps      =         cpsmidinn(p4)
kminfreq  =         icps
kmaxfreq  =         icps*gkmaxfreq/gkminfreq
          else
kminfreq  =         gkminfreq
kmaxfreq  =         gkmaxfreq
          endif
kEnv      linsegr   0, 0.05, 1, 0.1, 0
kamp      =         gkamp*kEnv
          if gkOnOff==0&&iMIDIflag==0 goto SKIP ; IF ON/OFF IS OFF GO TO SKIP LABEL
kchanged  changed   gkinitcps         ; IF INITIAL CPS IS CHANGED GENERATE A TRIGGER...
          if kchanged==1 then         ; IF A TRIGGER IS DETECTED...
          reinit    UPDATE            ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:                               ; LABEL - REINITIALISATION BEGINS FROM HERE
          if gkopcode==0 then         ; IF gendy IS CHOSEN...
ares      gendy     kamp, gkampdist, gkdurdist, gkadpar, gkddpar, kminfreq, kmaxfreq, gkampscl, gkdurscl, i(gkinitcps), gknum
          if gkMnoSt==1 then
aR        gendy     kamp, gkampdist, gkdurdist, gkadpar, gkddpar, kminfreq, kmaxfreq, gkampscl, gkdurscl, i(gkinitcps), gknum
          endif
          elseif gkopcode==1 then     ; IF gendyc IS CHOSEN...
ares      gendyc    kamp, gkampdist, gkdurdist, gkadpar, gkddpar, kminfreq, kmaxfreq, gkampscl, gkdurscl, i(gkinitcps), gknum
          if gkMnoSt==1 then
aR        gendyc    kamp, gkampdist, gkdurdist, gkadpar, gkddpar, kminfreq, kmaxfreq, gkampscl, gkdurscl, i(gkinitcps), gknum
          endif
          else                        ; OTHERWISE gendyx IS CHOSEN
ares      gendyx    kamp, gkampdist, gkdurdist, gkadpar, gkddpar, kminfreq, kmaxfreq, gkampscl, gkdurscl, gkcurveup, \
                      gkcurvedown, i(gkinitcps), gknum
          if gkMnoSt==1 then
aR        gendyx    kamp, gkampdist, gkdurdist, gkadpar, gkddpar, kminfreq, kmaxfreq, gkampscl, gkdurscl, gkcurveup, \
                      gkcurvedown, i(gkinitcps), gknum
          endif
          endif
          if gkMnoSt==1 then
          outs      ares*2.5, aR*2.5  ; SEND AUDIO TO OUTPUT
          else
          outs      ares*2.5, ares*2.5 ; SEND AUDIO TO OUTPUT
          endif
SKIP:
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
